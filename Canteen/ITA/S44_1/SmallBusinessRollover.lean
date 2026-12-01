import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Date

/-!
# Section 44.1: the small business investment rollover

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-44.1-1-2.txt` and `statute/ITA-44.1-3-12.txt`):

* **44.1(1) "qualifying disposition"** of an individual (not a trust): a disposition of shares each of
  which was (a) an eligible small business corporation share of the individual (a common share issued to
  the individual by an eligible small business corporation, its group's assets carried at no more than
  $100 million before and after), (b) throughout the individual's ownership, a share of an active business
  corporation, and (c) owned throughout the 185 days before the disposition.
* **"replacement share"** an eligible small business corporation share acquired in the year or the next
  calendar year, and designated in the return.
* **"permitted deferral"** (G/H) × I: G the lesser of the proceeds and the cost of the replacement shares,
  H the proceeds, I the capital gain. **"ACB reduction"** D × E/F: the permitted deferral, times the cost
  of a replacement share over the cost of all of them.
* **44.1(2)** (a) the capital gain is reduced by the permitted deferral; (b) the adjusted cost base of
  each replacement share is reduced by its ACB reduction; (c) if the share disposed of was taxable Canadian property,
  the replacement shares are for 60 months after the disposition.
* **44.1(3)** an investment manager's transactions under an eligible pooling arrangement are the individual's.
* **44.1(4), (5)** a share acquired on the death of a spouse or common-law partner (70(6) applying) or parent (70(9.2)),
  or from a former spouse or partner in settlement of rights (73(1) applying), that was an eligible small business
  share of that person, is taken as acquired when that person acquired it and owned throughout that person's ownership.
* **44.1(6)** new eligible small business corporation shares received as the sole consideration for such shares, under
  51, 85(1)(h), 85.1(1), 86 or 87(4), for proceeds equal to their adjusted cost base, are owned throughout the old
  shares' ownership; **(7)** where the old shares' disposition was a qualifying disposition, the new shares are also
  eligible small business corporation shares and active business corporation shares throughout that period.
* **44.1(8)** property acquired in the past 36 months with money raised by issuing debt or shares, selling active
  business property, or accumulating active business income, to use in the active business, is used in it.
* **44.1(9)** a disposition is not qualifying unless the active business was carried on primarily in Canada throughout
  the ownership, if it was under 730 days, or otherwise for at least 730 days of it.
* **44.1(10)** professional corporations, specified financial institutions, corporations principally in real
  property, and those over half of whose property (net of acquisition debt) is real property are excluded.
* **44.1(11)** the eligibility of a share is determined without section 48.1.
* **44.1(12)** the permitted deferral is nil where new shares were issued in a series in which old shares were
  disposed of (or their paid-up capital or cost reduced), by the same, a non-arm's length, or the acquiring corporation,
  and one of the main reasons was to multiply the deferrals.

Whether the shares were eligible small business corporation shares when issued, and the designation, are
facts; whether the corporation was an active business corporation throughout is often a judgment call.
Amounts are rounded down to the cent. (3), (8) and (11) bear on facts given here (whose transaction it was, whether
property is used in an active business, whether a share is eligible). Whether (10) excludes the corporation is a
fact; whether (12) applies is often a judgment call. For (9) the days on which the business was carried on primarily
in Canada are given (none given: all of them). For (2)(c), "within 60 months" is read as fewer than 60 whole months.
-/

namespace Canteen.ITA.SmallBusinessRollover

structure Replacement where
  description : String
  cost : Cents
  /-- The calendar year it was acquired. -/
  acquiredIn : Nat
  /-- Designated in the return as a replacement share for this disposition. -/
  designated : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 44.1(4) to (7): how a share came to the individual, carrying over an earlier holding. -/
inductive Route where
  /-- (4)(a): on the death of a spouse or common-law partner, 70(6) applying. -/
  | spouseDeath
  /-- (4)(b): on the death of a parent, 70(9.2) applying. -/
  | parentDeath
  /-- (5): from a former spouse or partner in settlement of rights, 73(1) applying. -/
  | breakdown
  /-- (6): for eligible small business corporation shares under 51, 85(1)(h), 85.1(1), 86 or 87(4), at cost. -/
  | exchange
  /-- (7): for any shares, likewise, the old shares' disposition being a qualifying disposition. -/
  | activeExchange
  deriving Repr, DecidableEq, Inhabited

/-- The earlier holding a share is taken to continue. -/
structure Predecessor where
  route : Route
  /-- When the person (or, for an exchange, the individual) acquired the earlier share. -/
  acquired : Date
  /-- The route's conditions: the earlier share was an eligible small business (corporation) share and the named
  provision applied, the new shares were the sole consideration, at proceeds equal to cost, and (for (7)) the
  disposition was qualifying. -/
  conditions : Bool := true
  deriving Repr, Inhabited

structure Facts where
  /-- (a): an eligible small business corporation share of the individual. -/
  eligibleShare : Bool := true
  /-- (b): throughout the individual's ownership, a share of an active business corporation. -/
  activeThroughout : Answer := .fact true
  /-- (c): when acquired and disposed of. -/
  acquired : Date
  disposed : Date
  /-- The individual is not a trust. -/
  notTrust : Bool := true
  proceeds : Cents
  /-- I: the capital gain, before 44.1(2). -/
  capitalGain : Cents
  replacements : List Replacement := []
  /-- 44.1(4) to (7): an earlier holding the share continues. -/
  predecessor : Option Predecessor := none
  /-- 44.1(9): the days of the ownership the active business was carried on primarily in Canada (none: all of them). -/
  daysPrimarilyInCanada : Option Nat := none
  /-- 44.1(10): a professional corporation, specified financial institution, or real property corporation. -/
  excludedCorporation : Bool := false
  /-- 44.1(12): the series anti-avoidance rule applies. Often a judgment call. -/
  antiAvoidance : Answer := .fact false
  deriving Repr, Inhabited

/-- 44.1(4) to (7): the predecessor counts. -/
def Facts.carried (f : Facts) : Option Predecessor := f.predecessor.filter (·.conditions)

/-- 44.1(4) to (7): when the individual is taken to have acquired the share. -/
def acquiredAt (f : Facts) : Date := match f.carried with | some p => p.acquired | none => f.acquired

/-- 44.1(7): the new shares are deemed eligible small business corporation and active business corporation shares. -/
def deemedActive (f : Facts) : Bool := match f.carried with | some p => p.route == .activeExchange | none => false

/-- (c): owned throughout the 185 days before the disposition. -/
def held185 (f : Facts) : Bool := (acquiredAt f).toDays + 185 ≤ f.disposed.toDays

/-- The days of the individual's ownership. -/
def ownedDays (f : Facts) : Nat := f.disposed.toDays - (acquiredAt f).toDays

/-- 44.1(9): the business was carried on primarily in Canada throughout, if under 730 days; otherwise for 730 days. -/
def primarilyInCanada (f : Facts) : Bool :=
  match f.daysPrimarilyInCanada with
  | none => true
  | some d => if ownedDays f < 730 then decide (ownedDays f ≤ d) else decide (730 ≤ d)

/-- 44.1(1) "qualifying disposition". -/
statute qualifying (f : Facts) named "\"qualifying disposition\" (44.1(1))" cites "ITA 44.1(1)"
  applies where
    | "individual" f.notTrust
        => "The individual is not a trust."
        else "The taxpayer is a trust."
    | (a) ((f.eligibleShare || deemedActive f) && !f.excludedCorporation)
        => "Each share was an eligible small business corporation share of the individual."
        else "A share was not an eligible small business corporation share of the individual (or the corporation is excluded by 44.1(10))."
    | (b) judgments (if deemedActive f then [] else f.activeThroughout.judgments) (deemedActive f || f.activeThroughout.value)
        => "Throughout the individual's ownership, it was a share of an active business corporation."
        else "At some time while the individual owned it, it was not a share of an active business corporation."
    | (c) (held185 f)
        => "The individual owned it throughout the 185 days before the disposition."
        else "The individual did not own it throughout the 185 days before the disposition."
    | "(9)" (primarilyInCanada f)
        => "The active business was carried on primarily in Canada for long enough (44.1(9))."
        else "The active business was not carried on primarily in Canada for long enough (44.1(9))."

/-- The replacement shares: acquired in the year of the disposition or the next, and designated. -/
def replacementShares (f : Facts) : List Replacement :=
  f.replacements.filter fun r => r.designated && f.disposed.year ≤ r.acquiredIn && r.acquiredIn ≤ f.disposed.year + 1

def replacementCost (f : Facts) : Cents := ((replacementShares f).map (·.cost)).sum

/-- "permitted deferral": (G/H) × I. -/
def permittedDeferral (f : Facts) : Cents :=
  if qualifying.holds f && f.proceeds > 0 && !f.antiAvoidance.value then min f.proceeds (replacementCost f) * f.capitalGain / f.proceeds
  else 0

/-- 44.1(2)(c): a replacement share is taxable Canadian property, `months` whole months after the disposition. -/
def replacementTCP (f : Facts) (disposedWasTCP : Bool) (months : Nat) : Bool :=
  qualifying.holds f && disposedWasTCP && decide (months < 60)

/-- 44.1(2)(a): the capital gain after the deferral. -/
def capitalGainAfter (f : Facts) : Cents := f.capitalGain - permittedDeferral f

/-- "ACB reduction": D × E/F, for a replacement share. -/
def acbReduction (f : Facts) (r : Replacement) : Cents :=
  if replacementCost f = 0 then 0 else permittedDeferral f * r.cost / replacementCost f

def explain (f : Facts) : Finding :=
  let e := qualifying.explain f
  let c := formatCents
  ⟨e.conclusion, e.steps ++
    (if qualifying.holds f && f.antiAvoidance.value then
      [⟨"The series was undertaken in part to multiply the deferrals: the permitted deferral is nil.", "ITA 44.1(12)"⟩]
     else if qualifying.holds f then
      [⟨s!"Of {c f.proceeds} of proceeds, {c (min f.proceeds (replacementCost f))} was reinvested in replacement shares: " ++
        s!"{c (permittedDeferral f)} of the {c f.capitalGain} gain is deferred, {c (capitalGainAfter f)} is taxed now.", "ITA 44.1(1), (2)"⟩]
     else []), mergeIds e.reliesOn (if qualifying.holds f then f.antiAvoidance.judgments else [])⟩

/-! ## Truths -/

/-- The deferral never exceeds the gain. -/
theorem deferral_le (f : Facts) : permittedDeferral f ≤ f.capitalGain := by
  unfold permittedDeferral; split
  · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ (Nat.min_le_left _ _))
  · exact Nat.zero_le _

/-- Reinvesting all the proceeds defers all the gain. -/
theorem full_reinvestment (f : Facts) (h : qualifying.holds f = true) (hp : 0 < f.proceeds)
    (hr : f.proceeds ≤ replacementCost f) (ha : f.antiAvoidance.value = false) : permittedDeferral f = f.capitalGain := by
  simp [permittedDeferral, h, hp, ha, Nat.min_eq_left hr, Nat.mul_div_cancel_left _ hp]

/-- 44.1(12): the anti-avoidance rule leaves nothing deferred. -/
theorem anti_avoidance (f : Facts) (h : f.antiAvoidance.value = true) : permittedDeferral f = 0 := by
  simp [permittedDeferral, h]

/-- 44.1(10): an excluded corporation's shares are never a qualifying disposition. -/
theorem excluded_corp (f : Facts) (h : f.excludedCorporation = true) : qualifying.holds f = false := by
  simp [qualifying, h]

/-- 44.1(2)(c): never taxable Canadian property by deeming after 60 months. -/
theorem tcp_expires (f : Facts) (b : Bool) (m : Nat) (h : 60 ≤ m) : replacementTCP f b m = false := by
  simp [replacementTCP, Nat.not_lt.mpr h]

end Canteen.ITA.SmallBusinessRollover
