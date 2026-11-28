import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Subsections 111(4) to (5.5): losses after a loss restriction event

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-111-4-5.5.txt`):

**111(4)** If a taxpayer is subject to a loss restriction event (251.2, `LossRestrictionEvent`), subject to
(5.5): (a) net capital losses of years ended before cannot be deducted in years ending after, and (b)
the reverse; (c) the adjusted cost base of each capital property other than depreciable property is
reduced by its excess over fair market value immediately before, and (d) that reduction is a capital
loss for the year ended immediately before; (e) a designated capital property (not one with such an
accrued loss, nor depreciable property to which (5.1) would apply) is deemed disposed of for the lesser
of (A) its fair market value and (B) the greater of its adjusted cost base and the amount designated,
and reacquired at that cost, (iii) depreciable property keeping its capital cost, the difference deemed
already allowed; (f) for the capital dividend account, those losses and gains are deemed to arise
immediately before the deemed dispositions.

**111(5)** (a) A non-capital loss (or restricted interest and financing expense, or farm loss) of a year
ended before cannot be deducted in a year ending after, except the part reasonably regarded as a loss
from carrying on a business (and the 110(1)(k) part), and then (i) only if that business is carried on
for profit or with a reasonable expectation of profit throughout the later year, and (ii) only up to
the income for that year from that business and from any other business substantially all of whose
income is from similar properties or services; (b) the same for carrying back a later loss.

**111(5.1)** The excess of the undepreciated capital cost of a class over the total of the class's fair
market value and the capital cost allowance claimed for the year ended immediately before is deducted
in that year as capital cost allowance. **(5.3)** (a) No 20(1)(l) reserve for doubtful debts is deducted for
that year; (b) the greatest reserve that could have been deducted for each debt is instead a separate
debt deducted as a bad debt under 20(1)(p). **(5.4)** (historical, 88(1.1) of the 1952 Act) is not encoded.

**111(5.5)** (a) (4)(c) to (f) and (5.1) to (5.3) do not apply where the taxpayer becomes or ceases to be
exempt from tax at that time; (b) where the main reason for the event is to cause (4)(d) or one of (5.1)
to (5.3) to apply, that provision and (4)(e) do not apply (nor (4)(c), if it is (4)(d)).

Which part of a loss is from which business, and its income from the business and similar businesses in
the later year, are given; whether the business is carried on for profit throughout the year, and the
(5.5)(b) main reason, are facts or judgment calls. The greatest 20(1)(l) reserve for each debt is given.
The restricted interest and financing expense, the farm loss and 110(1)(k) are not separated: give them
as losses from the business they relate to. Losses are applied business by business, and each business's
losses together up to its income.
-/

namespace Canteen.ITA.LossRestriction

structure CapitalProperty where
  description : String
  /-- Depreciable property of a prescribed class. -/
  depreciable : Bool := false
  /-- The adjusted cost base (for depreciable property, the capital cost) immediately before. -/
  acb : Cents
  /-- The fair market value immediately before. -/
  value : Cents
  /-- (e): designated, with the amount designated. -/
  designation : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- (4)(c): the reduction in the adjusted cost base of a non-depreciable capital property with an accrued loss. -/
def CapitalProperty.writeDown (p : CapitalProperty) : Cents := if p.depreciable then 0 else p.acb - p.value

/-- (4)(e): designable (not with a (c) reduction). -/
def CapitalProperty.designable (p : CapitalProperty) : Bool := p.writeDown = 0

/-- (4)(e)(i): the deemed proceeds of a designated property. -/
def CapitalProperty.deemedProceeds (p : CapitalProperty) : Option Cents :=
  match p.designation with
  | some d => if p.designable then some (min p.value (max p.acb d)) else none
  | none => none

/-- (4)(e): the gain (or, for depreciable property, the recapture or gain) on the deemed disposition. -/
def CapitalProperty.designatedGain (p : CapitalProperty) : Cents := match p.deemedProceeds with
  | some x => x - p.acb
  | none => 0

/-- (4)(e)(iii): for depreciable property, the capital cost stays, the difference deemed allowed. -/
def CapitalProperty.deemedAllowed (p : CapitalProperty) (capitalCost : Cents) : Cents := match p.deemedProceeds with
  | some x => if p.depreciable then capitalCost - x else 0
  | none => 0

/-- (5.1): a class of depreciable property. -/
structure DepreciableClass where
  name : String
  /-- Undepreciated capital cost immediately before (read without 13(24)). -/
  ucc : Cents
  value : Cents
  /-- Capital cost allowance otherwise claimed (or deductible under 20(16)) for the year ended immediately before. -/
  claimed : Cents := 0
  /-- The (4)(e) designation reaches property of this class, so (5.1) does not apply to it. -/
  designated : Bool := false
  deriving Repr, DecidableEq, Inhabited

def DepreciableClass.writeDown (c : DepreciableClass) : Cents := if c.designated then 0 else c.ucc - (c.value + c.claimed)

/-- (5.3): a debt owing to the taxpayer. -/
structure Debt where
  description : String
  /-- The greatest 20(1)(l) reserve that would have been deductible for it. -/
  greatestReserve : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (5): a non-capital loss of a year before (or after) the event. -/
structure Loss where
  /-- The business it is from, or none for a loss from property or otherwise. -/
  business : Option String
  amount : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (5)(a)(i), (ii): a business in the year the loss is to be deducted in. -/
structure BusinessYear where
  name : String
  /-- (i): carried on for profit or with a reasonable expectation of profit throughout the year. -/
  forProfit : Answer := .fact true
  /-- (ii): income from it, and from businesses selling or rendering similar properties or services. -/
  income : Cents
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- 251.2: the taxpayer is subject to a loss restriction event. -/
  event : Bool := true
  /-- (4)(a), (b): net capital losses on the other side of the event. -/
  netCapitalLosses : Cents := 0
  properties : List CapitalProperty := []
  classes : List DepreciableClass := []
  debts : List Debt := []
  /-- (5)(a): non-capital losses of years before the event. -/
  losses : List Loss := []
  /-- The year after the event in which they are to be deducted. -/
  businesses : List BusinessYear := []
  /-- (5.5)(a): at that time the taxpayer becomes or ceases to be exempt from tax. -/
  exemptChange : Bool := false
  /-- (5.5)(b): the main reason for the event is to cause (4)(d), (5.1) or (5.3) to apply. -/
  toCause4d : Answer := .fact false
  toCause5_1 : Answer := .fact false
  toCause5_3 : Answer := .fact false
  deriving Repr, Inhabited

def p4c (f : Facts) : Bool := f.event && !f.exemptChange && !f.toCause4d.value
def p4e (f : Facts) : Bool := f.event && !f.exemptChange && !f.toCause4d.value && !f.toCause5_1.value && !f.toCause5_3.value
def p5_1 (f : Facts) : Bool := f.event && !f.exemptChange && !f.toCause5_1.value
def p5_3 (f : Facts) : Bool := f.event && !f.exemptChange && !f.toCause5_3.value

/-- (4)(a), (b): net capital losses that can no longer be carried across the event. -/
def netCapitalLossesLost (f : Facts) : Cents := if f.event then f.netCapitalLosses else 0

/-- (4)(c), (d): the reductions, and the capital loss for the year ended immediately before. -/
def capitalLossDeemed (f : Facts) : Cents := if p4c f then (f.properties.map (·.writeDown)).sum else 0

/-- (4)(e): the gains elected for the year ended immediately before. -/
def designatedGains (f : Facts) : Cents := if p4e f then (f.properties.map (·.designatedGain)).sum else 0

/-- (5.1): the capital cost allowance deducted for the year ended immediately before. -/
def uccWriteDown (f : Facts) : Cents := if p5_1 f then (f.classes.map (·.writeDown)).sum else 0

/-- (5.3)(b): the bad debts deducted for the year ended immediately before (and no 20(1)(l) reserve). -/
def badDebts (f : Facts) : Cents := if p5_3 f then (f.debts.map (·.greatestReserve)).sum else 0

/-- (5)(a): the losses from a business, together. -/
def businessLosses (f : Facts) (name : String) : Cents := ((f.losses.filter (·.business == some name)).map (·.amount)).sum

/-- (5)(a): the deduction for one business in the later year. -/
def BusinessYear.deduction (b : BusinessYear) (f : Facts) : Cents :=
  if b.forProfit.value then min (businessLosses f b.name) b.income else 0

/-- (5)(a): the pre-event non-capital losses deductible in the later year. -/
def nonCapitalDeductible (f : Facts) : Cents :=
  if f.event then (f.businesses.map (·.deduction f)).sum else (f.losses.map (·.amount)).sum

def judgments (f : Facts) : List String :=
  [f.toCause4d, f.toCause5_1, f.toCause5_3].foldl (fun ids a => mergeIds ids a.judgments)
    (f.businesses.foldl (fun ids b => mergeIds ids b.forProfit.judgments) [])

def explain (f : Facts) : Finding :=
  let c := formatCents
  if !f.event then ⟨false, [⟨"No loss restriction event: the losses carry as usual.", "ITA 111(4), (5)"⟩], []⟩
  else
    ⟨true, [
      ⟨s!"Net capital losses of {c (netCapitalLossesLost f)} cannot be carried across the event.", "ITA 111(4)(a), (b)"⟩,
      ⟨s!"Accrued losses on capital property: {c (capitalLossDeemed f)} off the adjusted cost bases, a capital loss for the year ended " ++
        "immediately before." ++ (if p4c f then "" else " (Not applied: 111(5.5).)"), "ITA 111(4)(c), (d); 111(5.5)"⟩,
      ⟨s!"Gains elected on designated properties: {c (designatedGains f)}.", "ITA 111(4)(e)"⟩,
      ⟨s!"Undepreciated capital cost over value: {c (uccWriteDown f)} deducted as capital cost allowance.", "ITA 111(5.1)"⟩,
      ⟨s!"Doubtful debts: no reserve; {c (badDebts f)} deducted as bad debts.", "ITA 111(5.3)"⟩,
      ⟨s!"Of the non-capital losses from before, {c (nonCapitalDeductible f)} is deductible, against income from the same and similar businesses.",
        "ITA 111(5)(a)"⟩], judgments f⟩

/-! ## Truths -/

/-- (4)(e)(i): the deemed proceeds never exceed the value, and (with value at least the cost) never fall below
the adjusted cost base: no loss is elected. -/
theorem deemed_proceeds_bounds (p : CapitalProperty) (x : Cents) (h : p.deemedProceeds = some x) :
    x ≤ p.value ∧ (p.acb ≤ p.value → p.acb ≤ x) := by
  unfold CapitalProperty.deemedProceeds at h
  split at h
  · split at h
    · cases h
      exact ⟨Nat.min_le_left _ _, fun hv => Nat.le_min.mpr ⟨hv, Nat.le_max_left _ _⟩⟩
    · cases h
  · cases h

/-- (5)(a): never more than the business's income in the later year. -/
theorem deduction_le_income (b : BusinessYear) (f : Facts) : b.deduction f ≤ b.income := by
  unfold BusinessYear.deduction; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- (5)(a)(i): a business not carried on for profit throughout the year takes none of its losses. -/
theorem not_for_profit (b : BusinessYear) (f : Facts) (h : b.forProfit.value = false) : b.deduction f = 0 := by
  simp [BusinessYear.deduction, h]

/-- (5)(a): a loss from property survives no event. -/
theorem property_loss_lost (f : Facts) (b : BusinessYear) (h : ∀ l ∈ f.losses, l.business = none) : b.deduction f = 0 := by
  have : businessLosses f b.name = 0 := by
    unfold businessLosses
    rw [List.filter_eq_nil_iff.mpr (fun l hl => by simp [h l hl])]
    rfl
  simp [BusinessYear.deduction, this]

/-- (5.5)(a): becoming or ceasing to be exempt: no write-downs. -/
theorem exempt_change (f : Facts) (h : f.exemptChange = true) :
    capitalLossDeemed f = 0 ∧ uccWriteDown f = 0 ∧ badDebts f = 0 ∧ designatedGains f = 0 := by
  simp [capitalLossDeemed, uccWriteDown, badDebts, designatedGains, p4c, p4e, p5_1, p5_3, h]

/-- (4)(c): depreciable property is not written down under (4)(c) (it is (5.1)'s). -/
theorem depreciable_no_writeDown (p : CapitalProperty) (h : p.depreciable = true) : p.writeDown = 0 := by
  simp [CapitalProperty.writeDown, h]

end Canteen.ITA.LossRestriction
