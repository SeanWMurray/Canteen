import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.ITA.S38.CapitalGains

/-!
# Subsections 85(1), (1.1) and (2.1): transfer of property to a corporation

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-85-1-1.1-2.1.txt` and
`statute/ITA-85-1-e.1-e.4-i-1.11-1.12-2.1-b.txt`, and `statute/ITA-85-1-c.2-e.5-1.2.txt`):

> (1) Where a taxpayer has, in a taxation year, disposed of any of the taxpayer's property that
> was eligible property to a taxable Canadian corporation for consideration that includes shares
> of the capital stock of the corporation, if the taxpayer and the corporation have jointly
> elected in prescribed form and in accordance with subsection 85(6), the following rules apply:
> (a) the amount that the taxpayer and the corporation have agreed on in their election … shall
> be deemed to be the taxpayer's proceeds of disposition of the property and the corporation's
> cost of the property; (b) subject to paragraph 85(1)(c), where the amount … agreed on … is less
> than the fair market value … of the consideration therefor (other than any shares of the
> capital stock of the corporation …), the amount so agreed on shall … be deemed to be an amount
> equal to that fair market value; (c) where the amount … agreed on … is greater than the fair
> market value … of the property so disposed of, [it] shall … be deemed to be an amount equal to
> that fair market value; (c.1) where the property was inventory, capital property (other than
> depreciable property of a prescribed class) … and the amount … agreed on … is less than the
> lesser of (i) the fair market value of the property …, and (ii) the cost amount to the taxpayer
> of the property …, [it] shall … be deemed to be [that lesser amount]; … (e) where the property
> was depreciable property of a prescribed class … [and the proceeds would be] less than the least
> of (i) the undepreciated capital cost … of all property of that class immediately before the
> disposition, (ii) the cost to the taxpayer of the property, and (iii) the fair market value of
> the property …, [the agreed amount] shall … be deemed to be the least of [them]; … (e.2) where
> the fair market value of the property immediately before the disposition exceeds the greater of
> (i) the fair market value, immediately after the disposition, of the consideration received …,
> and (ii) the amount … agreed on …, determined without reference to this paragraph, and it is
> reasonable to regard any part of the excess as a benefit that the taxpayer desired to have
> conferred on a person related to the taxpayer (other than a corporation that was a wholly owned
> corporation of the taxpayer immediately after the disposition), the amount … agreed on … shall …
> be deemed (except for the purposes of paragraphs 85(1)(g) and 85(1)(h)) to be … the total of the
> amount referred to in subparagraph 85(1)(e.2)(ii) and that part of the excess; (e.3) where,
> under any of paragraphs (c.1) and (e), the [elected amount] would be deemed to be an amount that
> is greater or less than the amount that would be deemed, subject to paragraph (c), to be the
> elected amount under paragraph (b), the elected amount is deemed to be the greater of [the two];
> … (f) the cost to the taxpayer of any particular property (other than shares …) received … as
> consideration … [is] the lesser of (i) [its] fair market value …, and (ii) that proportion of
> the fair market value … of the property disposed of … that (A) the amount determined under
> subparagraph 85(1)(f)(i) is of (B) the fair market value … of all properties (other than shares
> …) received …; (g) the cost to the taxpayer of any preferred shares of any class … [is] the
> lesser of the fair market value of those shares immediately after the disposition and that
> proportion of the amount, if any, by which the proceeds of the disposition exceed the fair
> market value of the consideration (other than shares …) …, that (i) the fair market value … of
> those preferred shares of that class, is of (ii) the fair market value … of all preferred
> shares … receivable …; (h) the cost to the taxpayer of any common shares of any class … [is]
> that proportion of the amount, if any, by which the proceeds of the disposition exceed the total
> of the fair market value … of the consideration (other than shares …) … and the cost to the
> taxpayer of all preferred shares …, that (i) the fair market value … of those common shares of
> that class, is of (ii) the fair market value … of all common shares … receivable …
>
> (2.1) … (a) in computing the paid-up capital in respect of any particular class of shares …
> there shall be deducted an amount determined by the formula (A − B) × C / A where A is the
> increase, if any, … in the paid-up capital in respect of all the shares … as a result of the
> acquisition by the corporation of the property, B is the amount, if any, by which the
> corporation's cost of the property … determined under subsection 85(1) … exceeds the fair
> market value … of any consideration (other than shares …) received by the taxpayer …, and C is
> the increase, if any, … in the paid-up capital in respect of the particular class of shares …

Read together, (b), (c), (c.1), (e) and (e.3) put the elected amount at the agreed amount, but at
least the non-share consideration (the "boot") and the floor in (c.1) or (e), and at most the
property's fair market value. Eligible property (85(1.1)), a taxable Canadian corporation, and a
joint election filed in time (85(6)) are facts; (e.2)'s benefit is a fact or a judgment call.
Proportions are rounded down to the cent.

(e.1)'s ordering of several depreciable properties of a class is the caller's (one disposition at a time); (e.4)'s
prescribed amount is a fact (`passengerVehicleOverLimit`).

**(c.2)** For purchased inventory of a farming business on the cash method, the agreed amount is deemed to be (A × B/C)
+ D: A the 28(1)(c) inventory inclusion had the year ended just before, B the value (28(1.2)) of the purchased inventory
elected on, C of all purchased inventory, D what the parties designate; still raised to the boot by (b) and capped at
value by (c), but without (c.1)'s floor. (ii), (iii) The taxpayer is treated as selling in the course of the business,
and the corporation, if also on the cash method, as having paid and purchased for that cost. **(e.5)** A zero-emission
passenger vehicle under 13(7)(i) transferred to a corporation not at arm's length goes at its cost amount to the
taxpayer, and for 6(2) its cost to the corporation is its value (as for (e.4)).

**85(1.1)(h)** Real property in Canada of a non-resident (not an insurer), used in a business carried on in Canada, is
eligible property, but by **85(1.2)** only if (a) immediately after, the corporation is controlled by the taxpayer and
persons related to it (not by 251(5)(b)), (b) all or substantially all the property used in the business goes to the
corporation in the series, and (c) the series does not result in a later acquisition of control. Where section 84.1 applies (`SurplusStripping`), it displaces 85(2.1): use its
paid-up capital reduction instead of `pucReduction`.
-/

namespace Canteen.ITA.TransferToCorporation

/-- The kind of eligible property, for (c.1) and (e). -/
inductive PropertyKind where
  /-- Capital property other than depreciable property of a prescribed class: (c.1). -/
  | capital
  /-- Inventory: (c.1). The gain is income from the business, not a capital gain. -/
  | inventory
  /-- Depreciable property of a prescribed class, with the undepreciated capital cost of the whole
  class immediately before the disposition: (e). -/
  | depreciable (undepreciatedCapitalCost : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- Non-share consideration (the "boot"), e.g. cash or a promissory note. -/
structure Boot where
  description : String
  fairMarketValue : Cents
  deriving Repr, DecidableEq, Inhabited

/-- One class of shares of the corporation receivable as consideration. -/
structure ShareClass where
  name : String
  /-- Fair market value immediately after the disposition. -/
  fairMarketValue : Cents
  /-- 85(2.1)(a) C: the increase in the class's paid-up capital as a result of the acquisition,
  determined without reference to 85(2.1) (usually the stated capital added under corporate law). -/
  paidUpCapitalIncrease : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The property, e.g. `"shares of Opco"`. -/
  description : String
  kind : PropertyKind := .capital
  /-- 85(1.1): the property is eligible property. -/
  eligible : Bool := true
  /-- The corporation is a taxable Canadian corporation. -/
  taxableCanadianCorporation : Bool := true
  /-- The taxpayer and the corporation jointly elected in prescribed form, in time (85(6)). -/
  jointElection : Bool := true
  /-- Fair market value of the property at the time of the disposition. -/
  fairMarketValue : Cents
  /-- (c.1)(ii) the cost amount to the taxpayer (for capital property, its adjusted cost base); for
  depreciable property, (e)(ii) its cost. -/
  costAmount : Cents
  /-- The amount agreed on in the election. -/
  agreed : Cents
  boot : List Boot := []
  preferred : List ShareClass := []
  common : List ShareClass := []
  /-- (e.2): it is reasonable to regard part of any excess of value over the consideration as a
  benefit the taxpayer desired to confer on a related person (other than a corporation wholly
  owned by the taxpayer immediately after). Often a judgment call. -/
  benefit : Answer := .fact false
  /-- (e.2): the part of the excess so regarded, if not all of it. -/
  benefitPart : Option Cents := none
  /-- (e.4): a passenger vehicle costing more than the prescribed amount, to a corporation not at arm's length. -/
  passengerVehicleOverLimit : Bool := false
  nonArmsLength : Bool := false
  /-- 85(1.11): foreign resource property (or a partnership interest deriving value from it), not at arm's length, one
  purpose being to increase a section 126 deduction; 85(1.12): an eligible derivative under 10.1(6). -/
  foreignResourceCredit : Bool := false
  eligibleDerivative : Bool := false
  /-- (c.2): purchased inventory of a cash-method farming business: A, B, C and D. -/
  cashFarm : Option (Cents × Cents × Cents × Cents) := none
  /-- (e.5): a zero-emission passenger vehicle to which 13(7)(i) applies, and its cost amount to the taxpayer (default:
  the class's undepreciated capital cost). -/
  zeroEmissionVehicle : Bool := false
  vehicleCostAmount : Option Cents := none
  /-- 85(1.1)(h): real property of a non-resident used in its Canadian business; and 85(1.2)'s conditions: (a)
  controlled after by the taxpayer and related persons, (b) all or substantially all the business's property
  transferred (often a judgment call), (c) no later acquisition of control in the series. -/
  nonResidentRealProperty : Bool := false
  relatedControlAfter : Bool := true
  allBusinessProperty : Answer := .fact true
  laterControlAcquired : Bool := false
  deriving Repr, Inhabited

/-- 85(1.2): the conditions for property in 85(1.1)(h). -/
def Facts.realPropertyConditions (f : Facts) : Bool :=
  !f.nonResidentRealProperty || (f.relatedControlAfter && f.allBusinessProperty.value && !f.laterControlAcquired)

/-- 85(1.1), (1.11), (1.12): eligible property. -/
def Facts.eligibleProperty (f : Facts) : Bool :=
  f.eligible && !f.foreignResourceCredit && !f.eligibleDerivative && f.realPropertyConditions

/-- Subsection 85(1). -/
statute rollover (f : Facts) named "subsection 85(1)" cites "ITA 85(1)"
  applies where
    | "eligible property" f.eligibleProperty
        => "The property is eligible property (85(1.1))."
        else "The property is not eligible property (85(1.1))."
    | "taxable Canadian corporation" f.taxableCanadianCorporation
        => "It was disposed of to a taxable Canadian corporation."
        else "It was not disposed of to a taxable Canadian corporation."
    | "shares" (!(f.preferred.isEmpty && f.common.isEmpty))
        => "The consideration includes shares of the capital stock of the corporation."
        else "The consideration does not include shares of the capital stock of the corporation."
    | "election" f.jointElection
        => "The taxpayer and the corporation jointly elected in prescribed form and in time (85(6))."
        else "The taxpayer and the corporation did not jointly elect in prescribed form and in time."

/-! ## The elected amount -/

def bootTotal (f : Facts) : Cents := (f.boot.map (·.fairMarketValue)).sum
def preferredTotal (f : Facts) : Cents := (f.preferred.map (·.fairMarketValue)).sum
def commonTotal (f : Facts) : Cents := (f.common.map (·.fairMarketValue)).sum

/-- The fair market value of all the consideration, immediately after. -/
def considerationTotal (f : Facts) : Cents := bootTotal f + preferredTotal f + commonTotal f

/-- (c.2)(i): (A × B/C) + D. -/
def cashFarmAmount : Cents × Cents × Cents × Cents → Cents
  | (a, b, c, d) => (if c = 0 then 0 else a * b / c) + d

/-- The amount agreed on, or deemed agreed on by (c.2). -/
def agreedAmount (f : Facts) : Cents :=
  match f.kind, f.cashFarm with
  | .inventory, some x => cashFarmAmount x
  | _, _ => f.agreed

/-- The floor in (c.1) or (e) (none for (c.2) inventory). -/
def floor (f : Facts) : Cents :=
  match f.kind with
  | .capital => min f.fairMarketValue f.costAmount
  | .inventory => if f.cashFarm.isSome then 0 else min f.fairMarketValue f.costAmount
  | .depreciable ucc => min (min ucc f.costAmount) f.fairMarketValue

/-- (b), (c), (c.1), (e), (e.3): the agreed amount, raised to the boot and the floor, and capped at
fair market value. This is the amount "determined without reference to" (e.2). -/
def electedBeforeBenefit (f : Facts) : Cents :=
  min f.fairMarketValue (max (agreedAmount f) (max (bootTotal f) (floor f)))

/-- (e.2): the excess of the property's value over the greater of the consideration and the
elected amount. -/
def excess (f : Facts) : Cents := f.fairMarketValue - max (considerationTotal f) (electedBeforeBenefit f)

/-- (e.2): the part of the excess added to the elected amount. -/
def benefitAddition (f : Facts) : Cents :=
  if f.benefit.value && 0 < excess f then min (excess f) (f.benefitPart.getD (excess f)) else 0

/-- (e.4): a passenger vehicle over the limit to a non-arm's length corporation. -/
def vehicleRule (f : Facts) : Bool :=
  f.passengerVehicleOverLimit && f.nonArmsLength && match f.kind with | .depreciable _ => true | _ => false

/-- (e.5): a zero-emission passenger vehicle under 13(7)(i) to a corporation not at arm's length. -/
def zevRule (f : Facts) : Bool :=
  !f.passengerVehicleOverLimit && f.zeroEmissionVehicle && f.nonArmsLength && match f.kind with | .depreciable _ => true | _ => false

/-- (e.4): the class's undepreciated capital cost. -/
def classUcc (f : Facts) : Cents := match f.kind with | .depreciable u => u | _ => 0

/-- (a), (e.4), (e.5): the taxpayer's proceeds and the corporation's cost (for 6(2), a vehicle's cost is its value). -/
def electedAmount (f : Facts) : Cents :=
  if vehicleRule f then classUcc f else if zevRule f then f.vehicleCostAmount.getD (classUcc f)
  else electedBeforeBenefit f + benefitAddition f

/-- (e.5)(ii), (e.4): the vehicle's cost to the corporation for 6(2) (standby charges): its value. -/
def costFor6_2 (f : Facts) : Option Cents := if vehicleRule f || zevRule f then some f.fairMarketValue else none

/-- The judgment calls the elected amount rests on: (e.2)'s, where there is an excess. -/
def judgments (f : Facts) : List String :=
  mergeIds (if 0 < excess f then f.benefit.judgments else [])
    (if f.nonResidentRealProperty then f.allBusinessProperty.judgments else [])

/-! ## The cost of the consideration -/

/-- (f): a boot item's cost, the lesser of its value and its share of the property's value. -/
def bootCost (f : Facts) (b : Boot) : Cents :=
  if bootTotal f = 0 then 0 else min b.fairMarketValue (f.fairMarketValue * b.fairMarketValue / bootTotal f)

/-- (g): a preferred class's cost, the lesser of its value and its share of the proceeds over the boot. -/
def preferredCost (f : Facts) (s : ShareClass) : Cents :=
  if preferredTotal f = 0 then 0
  else min s.fairMarketValue ((electedBeforeBenefit f - bootTotal f) * s.fairMarketValue / preferredTotal f)

def preferredCostTotal (f : Facts) : Cents := (f.preferred.map (preferredCost f)).sum

/-- (h): a common class's cost, its share of what is left after the boot and the preferred shares. -/
def commonCost (f : Facts) (s : ShareClass) : Cents :=
  if commonTotal f = 0 then 0
  else (electedBeforeBenefit f - bootTotal f - preferredCostTotal f) * s.fairMarketValue / commonTotal f

/-! ## Paid-up capital: 85(2.1)(a) -/

/-- A: the increase in paid-up capital of all the shares. -/
def pucIncrease (f : Facts) : Cents :=
  ((f.preferred ++ f.common).map (·.paidUpCapitalIncrease)).sum

/-- B: the corporation's cost less the boot. -/
def pucB (f : Facts) : Cents := electedAmount f - bootTotal f

/-- (A − B) × C / A, the reduction for one class. -/
def pucReduction (f : Facts) (s : ShareClass) : Cents :=
  if pucIncrease f = 0 then 0 else (pucIncrease f - pucB f) * s.paidUpCapitalIncrease / pucIncrease f

/-- The class's paid-up capital increase after the reduction. -/
def paidUpCapital (f : Facts) (s : ShareClass) : Cents := s.paidUpCapitalIncrease - pucReduction f s

/-- 85(2.1)(b): the lesser of the dividends deemed by 84(3), (4) and (4.1) on the class beyond those that would have been
deemed without (a), and the (a) reduction, is added back. -/
def pucAddBack (f : Facts) (s : ShareClass) (deemed deemedWithoutReduction : Cents) : Cents :=
  min (deemed - deemedWithoutReduction) (pucReduction f s)

def paidUpCapitalAfter (f : Facts) (s : ShareClass) (deemed deemedWithoutReduction : Cents) : Cents :=
  paidUpCapital f s + pucAddBack f s deemed deemedWithoutReduction

/-- 85(1)(i): where the property was taxable Canadian property, the shares received are too, `months` whole months
after (fewer than 60). -/
def sharesTCP (f : Facts) (propertyWasTCP : Bool) (months : Nat) : Bool :=
  rollover.holds f && propertyWasTCP && decide (months < 60)

/-! ## Consequences -/

/-- The taxpayer's disposition, for the capital gains computation: at the elected amount where
85(1) applies; otherwise at fair market value (the price agreed, if 69(1) does not reach it, is
for the caller). -/
def disposition (f : Facts) : CapitalGains.Disposition :=
  { description := s!"{f.description} (to the corporation)",
    proceeds := if rollover.holds f then electedAmount f else f.fairMarketValue,
    adjustedCostBase := f.costAmount,
    capitalAccount := .fact (f.kind != .inventory),
    propertyClass := match f.kind with | .depreciable _ => .depreciable | _ => .ordinary }

def explain (f : Facts) : Finding :=
  let e := rollover.explain f
  if !rollover.holds f then e else
  let raised :=
    if electedBeforeBenefit f == f.agreed then s!"the amount agreed on, {formatCents f.agreed}"
    else if electedBeforeBenefit f == f.fairMarketValue && f.agreed > f.fairMarketValue then
      s!"{formatCents f.fairMarketValue}, the property's fair market value (85(1)(c)), not the {formatCents f.agreed} agreed on"
    else s!"{formatCents (electedBeforeBenefit f)}, not the {formatCents f.agreed} agreed on: at least the boot of " ++
      s!"{formatCents (bootTotal f)} (85(1)(b)) and the floor of {formatCents (floor f)} (85(1)(c.1), (e), (e.3))"
  let benefitSteps : List Step :=
    if benefitAddition f > 0 then
      [⟨s!"The property's value exceeds the consideration by {formatCents (excess f)}, and {formatCents (benefitAddition f)} of " ++
        "that is reasonably regarded as a benefit the taxpayer desired to confer on a related person, so it is added to the " ++
        "elected amount (but not to the cost of the shares).", "ITA 85(1)(e.2)"⟩]
    else []
  let costs : List Step :=
    (f.boot.map fun b => ⟨s!"The taxpayer's cost of {b.description} is {formatCents (bootCost f b)}.", "ITA 85(1)(f)"⟩) ++
    (f.preferred.map fun s => ⟨s!"The taxpayer's cost of the {s.name} is {formatCents (preferredCost f s)}.", "ITA 85(1)(g)"⟩) ++
    (f.common.map fun s => ⟨s!"The taxpayer's cost of the {s.name} is {formatCents (commonCost f s)}.", "ITA 85(1)(h)"⟩)
  ⟨true, e.steps ++ [⟨s!"The elected amount is {raised}.", "ITA 85(1)(b), (c), (c.1), (e), (e.3)"⟩] ++ benefitSteps ++
    [⟨s!"So the taxpayer's proceeds, and the corporation's cost, are {formatCents (electedAmount f)}.", "ITA 85(1)(a)"⟩] ++ costs,
    mergeIds e.reliesOn (judgments f)⟩

/-- Subsection 85(1), as a rule, with its consequences. -/
def rule : Rule Facts where
  name := "subsection 85(1)"
  citation := "ITA 85(1)"
  holds := rollover.holds
  explain := explain
  sound := fun f => by unfold explain; split <;> simp_all

/-! ## Truths about the rollover -/

/-- (c): the elected amount (before (e.2)) never exceeds the property's fair market value. -/
theorem elected_le_fairMarketValue (f : Facts) : electedBeforeBenefit f ≤ f.fairMarketValue :=
  Nat.min_le_left _ _

/-- (b): the elected amount is at least the boot (up to the property's value): taking back cash or
a note over the cost realizes a gain. -/
theorem boot_le_elected (f : Facts) (h : bootTotal f ≤ f.fairMarketValue) (hv : vehicleRule f = false)
    (hz : zevRule f = false) :
    bootTotal f ≤ electedAmount f := by
  have : bootTotal f ≤ electedBeforeBenefit f := by
    unfold electedBeforeBenefit
    exact Nat.le_min.mpr ⟨h, Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)⟩
  simp only [electedAmount, hv, hz, Bool.false_eq_true, ite_false]
  exact Nat.le_trans this (Nat.le_add_right _ _)

/-- **The rollover.** Electing at cost, with boot no more than the cost, on capital property worth
at least its cost and with no (e.2) benefit, defers the whole gain. -/
theorem at_cost_no_gain (f : Facts) (hk : f.kind = .capital) (ha : f.agreed = f.costAmount)
    (hb : bootTotal f ≤ f.costAmount) (hv : f.costAmount ≤ f.fairMarketValue) (hn : f.benefit.value = false)
    (hr : rollover.holds f = true) : (disposition f).gain = 0 := by
  have hf : floor f = f.costAmount := by simp [floor, hk, Nat.min_eq_right hv]
  have he : electedBeforeBenefit f = f.costAmount := by
    simp only [electedBeforeBenefit, agreedAmount, hk, hf, ha, Nat.max_eq_right hb, Nat.max_self, Nat.min_eq_right hv]
  have hz : benefitAddition f = 0 := by simp [benefitAddition, hn]
  have hv : vehicleRule f = false := by simp [vehicleRule, hk]
  have hz' : zevRule f = false := by simp [zevRule, hk]
  simp [disposition, hr, electedAmount, hv, hz', he, hz, CapitalGains.Disposition.gain, CapitalGains.Disposition.excess,
    CapitalGains.Disposition.reserveLimit]

/-- (e.2) raises the proceeds, but not the cost of the shares: the benefit is taxed and lost. -/
theorem benefit_not_in_share_cost (f : Facts) (s : ShareClass) (b : Answer) :
    commonCost { f with benefit := b } s = commonCost f s ∧ preferredCost { f with benefit := b } s = preferredCost f s :=
  ⟨rfl, rfl⟩

/-- (h): a single class of common shares takes what is left of the proceeds. -/
theorem single_common_takes_rest (f : Facts) (s : ShareClass) (h : f.common = [s]) (hs : 0 < s.fairMarketValue) :
    commonCost f s = electedBeforeBenefit f - bootTotal f - preferredCostTotal f := by
  have ht : commonTotal f = s.fairMarketValue := by simp [commonTotal, h]
  simp [commonCost, ht, Nat.pos_iff_ne_zero.mp hs, Nat.mul_div_cancel _ hs]

/-- **85(2.1).** Where one class of shares is issued, its paid-up capital is ground down to the
corporation's cost less the boot (B), when the increase would otherwise exceed it. -/
theorem puc_single_class (f : Facts) (s : ShareClass) (h : f.preferred ++ f.common = [s])
    (hb : pucB f ≤ s.paidUpCapitalIncrease) (hp : 0 < s.paidUpCapitalIncrease) :
    paidUpCapital f s = pucB f := by
  have ha : pucIncrease f = s.paidUpCapitalIncrease := by simp [pucIncrease, h]
  simp only [paidUpCapital, pucReduction, ha, Nat.pos_iff_ne_zero.mp hp, ite_false, Nat.mul_div_cancel _ hp]
  exact Nat.sub_sub_self hb

/-- (e.4): a vehicle over the limit to a related corporation goes at the class's UCC. -/
theorem vehicle_at_ucc (f : Facts) (h : vehicleRule f = true) : electedAmount f = classUcc f := by
  simp [electedAmount, h]

private theorem sub_add_min_le (i r x : Nat) (h : r ≤ i) : i - r + min x r ≤ i := by omega

/-- 85(2.1)(b): never more paid-up capital than the increase. -/
theorem paidUpCapitalAfter_le (f : Facts) (s : ShareClass) (d w : Cents) :
    paidUpCapitalAfter f s d w ≤ s.paidUpCapitalIncrease := by
  have hr : pucReduction f s ≤ s.paidUpCapitalIncrease := by
    unfold pucReduction; split
    · exact Nat.zero_le _
    · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right _ (Nat.sub_le _ _))
  exact sub_add_min_le _ _ _ hr

/-- 85(1.12): an eligible derivative is not eligible property. -/
theorem derivative_ineligible (f : Facts) (h : f.eligibleDerivative = true) : rollover.holds f = false := by
  simp [rollover, Facts.eligibleProperty, h]

/-- (e.5): a zero-emission vehicle goes at its cost amount. -/
theorem zev_at_cost_amount (f : Facts) (hv : vehicleRule f = false) (h : zevRule f = true) (c : Cents)
    (hc : f.vehicleCostAmount = some c) : electedAmount f = c := by
  simp [electedAmount, hv, h, hc]

/-- (c.2): the deemed agreed amount has no (c.1) floor: with no boot, cash-method farm inventory goes at the formula
amount, up to its value. -/
theorem cash_farm (f : Facts) (x : Cents × Cents × Cents × Cents) (hk : f.kind = .inventory) (hc : f.cashFarm = some x)
    (hb : bootTotal f = 0) : electedBeforeBenefit f = min f.fairMarketValue (cashFarmAmount x) := by
  simp [electedBeforeBenefit, agreedAmount, floor, hk, hc, hb]

/-- 85(1.2): non-resident real property not followed by the related group's control is not eligible. -/
theorem real_property_control (f : Facts) (h : f.nonResidentRealProperty = true) (hc : f.relatedControlAfter = false) :
    rollover.holds f = false := by
  simp [rollover, Facts.eligibleProperty, Facts.realPropertyConditions, h, hc]

end Canteen.ITA.TransferToCorporation
