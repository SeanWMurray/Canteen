import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The rest of section 12: interest accrual, investment contracts, impaired debts, strip bonds, inducements through
partnerships, NISA Fund No. 2, and flipped property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-12-2-4.1-9.1-10.3-10.4-12-14.txt`):

**12(2)** 12(1)(a) and (b) are for greater certainty. **(2.01)** 12(1)(g) does not defer an amount section 9 would include.
**(2.02)** An amount included by 12(1)(l.1) or (l.2) for an amount a partnership deducts from a source or place is from
that source or place. **(2.1)** For 12(1)(x), an inducement or assistance a trust beneficiary or partnership member
receives for the trust's or partnership's activities, property or expenses is deemed received by the trust or
partnership.

**12(3)** Subject to (4.1), a corporation, partnership, unit trust or trust with a corporate or partnership beneficiary
includes interest on a debt obligation (other than an income bond, income debenture, net income stabilization account
or indexed debt obligation) that accrues to it to the end of the year, or becomes receivable or is received before
then, to the extent not included before. **(4)** Subject to (4.1), any other taxpayer holding an interest in an investment
contract on an anniversary day of it includes the interest accrued to the end of that day, to the extent not included
before. **(11)** The anniversary days are the day one year after the day before issue, each year after, and the day of
disposition; an investment contract is any debt obligation other than (a) to (d.2) deferred compensation and registered
plans, (e) income bonds, (f) income debentures, (i) obligations on which the taxpayer included the accrued income at
least annually throughout, (j) NISA obligations, (k) indexed debt obligations and (l) prescribed contracts. **(4.1)** 12(1)(c),
(3) and (4) do not apply to the part of a year throughout which the obligation is impaired, where 20(1)(l)(ii) allows a
deduction for it.

**12(9.1)** On a disposition of an interest in a debt obligation whose share of principal differs from its share of
interest, the part of the proceeds that is reasonably a recovery of cost is not income. **(10.3)** An amount credited or
added to NISA Fund No. 2 is not income for that reason alone; **(10.4)** on an acquisition of control of a corporation, the
balance of its NISA Fund No. 2 is deemed paid out to it immediately before, for 12(10.2).

**12(12)** A taxpayer who would, without (12) and 40(2)(b), have a gain from disposing of a flipped property is deemed,
throughout its ownership, to carry on an adventure in the nature of trade with it, as inventory and not capital property.
**(13)** A flipped property is a housing unit in Canada, or a right to acquire one (not otherwise inventory), owned or held
for less than 365 consecutive days, unless the disposition is reasonably due to death, a household change, marriage
breakdown (after 90 days apart), a threat to safety, serious illness or disability, an eligible relocation, involuntary
termination of employment, insolvency, or destruction or expropriation. **(14)** A business loss from a flipped property
is nil.

Accrued, receivable and received interest, the investment contract exclusions, impairment, the cost recovery
portion, the life events and the NISA balance are given. Days are counted from a fixed origin, with 365-day years for
anniversary days. (2), (2.01), (2.02) and 12(10.1) (pre-1986 home ownership savings plans) are recorded in the doc only.

The interest deemed to accrue on prescribed debt obligations (12(9), Regulation 7000) is in `PrescribedDebtAccrual`.
-/

namespace Canteen.ITA.AccrualRules

/-- Who holds the debt obligation. -/
inductive Holder where
  /-- (3): a corporation, partnership, unit trust, or trust with a corporate or partnership beneficiary. -/
  | annual
  /-- (4): any other taxpayer. -/
  | other
  deriving Repr, DecidableEq

/-- Obligations (3) excludes, and the (11) investment contract exclusions. -/
inductive Kind where
  | ordinary
  | incomeBond
  | incomeDebenture
  | nisa
  | indexed
  /-- (11)(a)-(d.2): deferred compensation arrangements and registered plans. -/
  | deferredOrRegistered
  | prescribedContract
  deriving Repr, DecidableEq

/-- (3): whether the obligation is excluded. -/
def excludedFrom3 : Kind → Bool
  | .incomeBond | .incomeDebenture | .nisa | .indexed => true
  | _ => false

/-- (11): whether a debt obligation is an investment contract (given whether the taxpayer has included its accrued
income at least annually throughout, (i)). -/
def investmentContract (k : Kind) (includedAnnually : Bool) : Bool :=
  k == .ordinary && !includedAnnually

/-- (11): the anniversary days of a contract issued on day `issue`, falling in the year [yearStart, yearEnd], with the
disposition day if any. -/
def anniversaries (issue yearStart yearEnd : Nat) (disposedOn : Option Nat) : List Nat :=
  let first := issue - 1 + 365
  let last := match disposedOn with | some d => min d yearEnd | none => yearEnd
  let regular := (List.range (last / 365 + 2)).map (fun k => first + 365 * k)
  let regular := regular.filter (fun d => yearStart ≤ d && d ≤ last)
  match disposedOn with
  | some d => if yearStart ≤ d && d ≤ yearEnd then regular ++ [d] else regular
  | none => regular

/-- The facts for an obligation in a year. -/
structure Obligation where
  holder : Holder
  kind : Kind := .ordinary
  includedAnnually : Bool := false
  /-- Interest accrued to the end of the year (cumulative). -/
  accruedToYearEnd : Cents
  /-- Interest received or receivable by the end of the year (cumulative). -/
  receivedOrReceivable : Cents
  /-- Interest accrued to the last anniversary day in the year (cumulative), for (4). -/
  accruedToAnniversary : Cents := 0
  /-- An anniversary day falls in the year. -/
  anniversaryInYear : Bool := false
  /-- Included in income in earlier years. -/
  includedBefore : Cents
  /-- (4.1): impaired throughout the year, with a 20(1)(l)(ii) deduction. -/
  impairedThroughout : Bool := false
  deriving Repr, DecidableEq

/-- (3), (4), (4.1): the interest to include in the year on accrual (received interest is otherwise income under
12(1)(c) when received, which (4.1) also turns off for impaired obligations). -/
def Obligation.inclusion (o : Obligation) : Cents :=
  if o.impairedThroughout then 0 else
  match o.holder with
  | .annual => if excludedFrom3 o.kind then 0 else max o.accruedToYearEnd o.receivedOrReceivable - o.includedBefore
  | .other =>
    if investmentContract o.kind o.includedAnnually && o.anniversaryInYear then
      o.accruedToAnniversary - o.includedBefore else 0

/-- (9.1): the income part of the proceeds of an interest in a stripped obligation. -/
def stripIncome (proceeds costRecovery : Cents) : Cents := proceeds - costRecovery

/-- (2.1): who is deemed to receive an inducement paid to a member or beneficiary for the entity's activities. -/
def inducementRecipient (member entity : String) (forEntityActivities : Bool) : String :=
  if forEntityActivities then entity else member

/-- (10.4): the NISA Fund No. 2 balance deemed paid out on an acquisition of control. -/
def nisaPaidOut (balance : Cents) (acquisitionOfControl : Bool) : Cents :=
  if acquisitionOfControl then balance else 0

/-- (13): the life events that take a disposition out of the rule. -/
inductive LifeEvent where
  | death | household | breakdown | safety | illness | relocation | termination | insolvency | destruction
  deriving Repr, DecidableEq

/-- (13): a property disposed of. -/
structure Flip where
  /-- A housing unit in Canada, or a right to acquire one. -/
  housingInCanada : Bool
  /-- Inventory anyway, without (12). -/
  inventoryAnyway : Bool := false
  daysHeld : Nat
  /-- (13)(b)(iii): days living separate and apart, for a breakdown. -/
  daysApart : Nat := 0
  /-- The event the disposition is reasonably due to, if any. -/
  event : Option LifeEvent := none
  deriving Repr, DecidableEq

/-- (13): whether the disposition is excused by a life event. -/
def Flip.excused (f : Flip) : Bool :=
  match f.event with
  | some .breakdown => 90 ≤ f.daysApart
  | some _ => true
  | none => false

/-- (13): a flipped property. -/
def Flip.flipped (f : Flip) : Bool :=
  f.housingInCanada && !f.inventoryAnyway && f.daysHeld < 365 && !f.excused

/-- (12), (14): the business income from the disposition (a gain, fully) or the loss allowed (nil); `none` where the
property is not a flipped property and the ordinary rules apply. -/
def Flip.businessResult (f : Flip) (proceeds cost : Cents) : Option (Cents × Cents) :=
  if f.flipped then some (proceeds - cost, 0) else none

/-- (4.1): an impaired obligation accrues nothing. -/
theorem impaired_nil (o : Obligation) (h : o.impairedThroughout = true) : o.inclusion = 0 := by
  simp [Obligation.inclusion, h]

/-- (3): a corporation includes at least all received interest not included before. -/
theorem received_included (o : Obligation) (h1 : o.holder = .annual) (h2 : excludedFrom3 o.kind = false)
    (h3 : o.impairedThroughout = false) : o.receivedOrReceivable - o.includedBefore ≤ o.inclusion := by
  simp only [Obligation.inclusion, h1, h2, h3]
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.sub_le_sub_right (Nat.le_max_right _ _) _

/-- (3): an income bond is never accrued. -/
theorem income_bond (o : Obligation) (h : o.kind = .incomeBond) (h1 : o.holder = .annual) : o.inclusion = 0 := by
  simp [Obligation.inclusion, h, h1, excludedFrom3]

/-- (13): a year's holding is never a flip. -/
theorem year_not_flip (f : Flip) (h : 365 ≤ f.daysHeld) : f.flipped = false := by
  have : ¬ f.daysHeld < 365 := by omega
  simp [Flip.flipped, this]

/-- (14): a flipped property's loss is nil. -/
theorem flip_loss_nil (f : Flip) (p c : Cents) (r : Cents × Cents) (h : f.businessResult p c = some r) : r.2 = 0 := by
  unfold Flip.businessResult at h; split at h
  · cases h; rfl
  · cases h

def explain (f : Flip) (proceeds cost : Cents) : Finding :=
  ⟨f.flipped,
    [⟨s!"Housing unit in Canada (or a right to one), not otherwise inventory: {f.housingInCanada && !f.inventoryAnyway}.",
      "ITA 12(13)(a)"⟩,
     ⟨s!"Held {f.daysHeld} days, less than 365: {decide (f.daysHeld < 365)}.", "ITA 12(13)(b)"⟩,
     ⟨s!"Disposition due to a listed life event: {f.excused}.", "ITA 12(13)(b)(i)-(ix)"⟩,
     ⟨s!"Business income: {match f.businessResult proceeds cost with | some r => r.1 | none => 0}; any loss is nil.",
      "ITA 12(12), (14)"⟩], []⟩

end Canteen.ITA.AccrualRules
