import Canteen.ITA.S88.WindingUp

/-!
# Subsections 87(2), (2.1), (2.11) and (11): what an amalgamated corporation inherits

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-2-2.1-2.11-11.txt`):

**87(2)(b)** Inventory of a predecessor at the end of its last taxation year is acquired by the new
corporation at the beginning of its first year at its section 10 value for the predecessor's last
year; where the predecessor computed its farming income by the cash method, that business's inventory is acquired
instead at the 28(1)(b) and (c) amounts included for that year, and a new corporation also on the cash method is deemed
to have paid and purchased for that total in its first year. **(d)** For depreciable property of a prescribed class,
(i) the capital cost is the predecessor's, and (ii) in the undepreciated capital cost, (A) the
predecessors' cost amounts are added and (B) the capital cost of the property acquired on the
amalgamation subtracted: the class continues at its undepreciated capital cost. **(e)** Capital
property (other than depreciable property and partnership interests) costs its adjusted cost base to
the predecessor. **(g)** Reserves the predecessors deducted for their last years are deemed deducted by
the new corporation in a year before its first (so come back into its income, under 12(1)).
**(z.1)** For the capital dividend account, the new corporation continues each predecessor, other than
one to which 83(2.1) would apply on a full capital dividend paid immediately before. **(aa)** If the new
corporation is a private corporation immediately after, each predecessor's eligible and non-eligible
refundable dividend tax on hand at the end of its last year, less its dividend refund from each for that
year, is added to the new corporation's; (ii) nothing is added for a predecessor that was not a private corporation at
the end of its last year, or one whose dividend paid immediately before would have been denied a refund by 129(1.2).

**87(2.1)** For determining and restricting its non-capital, net capital, farm, restricted farm and limited
partnership losses, the new corporation continues each predecessor (111(3) to (5.4) applying as to it);
its income, and the predecessors' taxable income, are unaffected. **(2.11)** On a vertical amalgamation of a
parent with its subsidiary wholly-owned corporations, for 111 (and 126, 127(5) to (26), Part IV and the
rest), the new corporation continues the parent, so it may carry its losses back to the parent's years.

**87(11)** On an amalgamation of a parent with subsidiary wholly-owned corporations, (a) the parent
disposes of the subsidiary's shares for the 88(1)(b) proceeds, and (b) the new corporation's cost of each
capital property of the subsidiary is what 88(1) would give the parent on a winding-up (with the bump):
`WindingUp`.

Classes are matched by name. Whether a predecessor is one 83(2.1) would reach is a fact.
-/

namespace Canteen.ITA.AmalgamationContinuity

open Canteen.ITA

structure DepreciableClass where
  name : String
  capitalCost : Cents
  /-- The cost amount (the class's undepreciated capital cost) immediately before. -/
  ucc : Cents
  deriving Repr, DecidableEq, Inhabited

structure Predecessor where
  name : String
  /-- (b): the section 10 value of its inventory for its last taxation year. -/
  inventory : Cents := 0
  /-- (b): for inventory of a farming business computed by the cash method, the 28(1)(b) and (c) amounts included for
  its last year (that inventory is not in `inventory`). -/
  cashFarmAmounts : Cents := 0
  classes : List DepreciableClass := []
  /-- (e): the adjusted cost bases of its non-depreciable capital property. -/
  capitalPropertyACB : Cents := 0
  /-- (g): reserves deducted for its last taxation year. -/
  reserves : Cents := 0
  /-- (z.1): its capital dividend account immediately before. -/
  cda : Cents := 0
  /-- (z.1): 83(2.1) would deem part of a full capital dividend paid immediately before to be taxable. -/
  cdaTainted : Bool := false
  /-- (aa): its refundable dividend tax on hand at the end of its last year, and the refund from each. -/
  eligibleRDTOH : Cents := 0
  eligibleRefund : Cents := 0
  nonEligibleRDTOH : Cents := 0
  nonEligibleRefund : Cents := 0
  /-- (aa)(ii)(A): a private corporation at the end of its last year. -/
  privateAtEnd : Bool := true
  /-- (aa)(ii)(B): 129(1.2) would have applied to a dividend paid immediately before the amalgamation. -/
  section129_1_2 : Bool := false
  /-- (2.1): its unused non-capital and net capital losses. -/
  nonCapitalLosses : Cents := 0
  netCapitalLosses : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  predecessors : List Predecessor
  /-- (aa): the new corporation is a private corporation immediately after. -/
  privateAfter : Bool := true
  /-- (b): the new corporation computes its farming income by the cash method. -/
  cashMethodAfter : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (b). -/
def inventoryCost (f : Facts) : Cents := (f.predecessors.map fun p => p.inventory + p.cashFarmAmounts).sum

/-- (b)(i), (ii): for a cash-method new corporation, the amount deemed paid (and the purchase price) in its first year,
for section 28. -/
def cashFarmPurchase (f : Facts) : Cents :=
  if f.cashMethodAfter then (f.predecessors.map (·.cashFarmAmounts)).sum else 0

/-- (aa)(ii): the predecessors whose refundable dividend tax on hand carries over. -/
def rdtohPredecessors (f : Facts) : List Predecessor :=
  f.predecessors.filter fun p => p.privateAtEnd && !p.section129_1_2

def allClasses (f : Facts) : List DepreciableClass := f.predecessors.flatMap (·.classes)

/-- (d)(i): the class's capital cost to the new corporation. -/
def capitalCost (f : Facts) (name : String) : Cents := (((allClasses f).filter (·.name == name)).map (·.capitalCost)).sum

/-- (d)(ii)(A): the cost amounts added. -/
def costAmounts (f : Facts) (name : String) : Cents := (((allClasses f).filter (·.name == name)).map (·.ucc)).sum

/-- (d)(ii): the undepreciated capital cost of the class: capital cost, plus (A), less (B). -/
def ucc (f : Facts) (name : String) : Cents := capitalCost f name + costAmounts f name - capitalCost f name

/-- (e). -/
def capitalPropertyCost (f : Facts) : Cents := (f.predecessors.map (·.capitalPropertyACB)).sum

/-- (g), with 12(1): the reserves brought back into the new corporation's first year. -/
def reservesIncluded (f : Facts) : Cents := (f.predecessors.map (·.reserves)).sum

/-- (z.1). -/
def cda (f : Facts) : Cents := ((f.predecessors.filter (!·.cdaTainted)).map (·.cda)).sum

/-- (aa)(i)(A), (B). -/
def eligibleRDTOH (f : Facts) : Cents :=
  if f.privateAfter then ((rdtohPredecessors f).map fun p => p.eligibleRDTOH - p.eligibleRefund).sum else 0
def nonEligibleRDTOH (f : Facts) : Cents :=
  if f.privateAfter then ((rdtohPredecessors f).map fun p => p.nonEligibleRDTOH - p.nonEligibleRefund).sum else 0

/-- (2.1): the losses the new corporation continues. -/
def nonCapitalLosses (f : Facts) : Cents := (f.predecessors.map (·.nonCapitalLosses)).sum
def netCapitalLosses (f : Facts) : Cents := (f.predecessors.map (·.netCapitalLosses)).sum

/-- (2.11): on a vertical amalgamation, the new corporation's losses may go back to the parent's years. -/
def carryBackTo (vertical : Bool) (parent : String) : Option String := if vertical then some parent else none

/-- 87(11)(a): the parent's proceeds for the subsidiary's shares, as under 88(1)(b). -/
def verticalShareProceeds (w : WindingUp.Facts) : Cents := WindingUp.shareProceeds w

/-- 87(11)(b): the new corporation's cost of the subsidiary's properties, as 88(1) would give the parent. -/
def verticalCosts (w : WindingUp.Facts) : List Cents := WindingUp.parentCosts w

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨true, [
    ⟨s!"Inventory acquired at {c (inventoryCost f)}; non-depreciable capital property at its adjusted cost base, {c (capitalPropertyCost f)}.",
      "ITA 87(2)(b), (e)"⟩,
    ⟨s!"Reserves of {c (reservesIncluded f)} deducted by the predecessors come back into income.", "ITA 87(2)(g); 12(1)"⟩,
    ⟨s!"Capital dividend account: {c (cda f)}.", "ITA 87(2)(z.1)"⟩,
    ⟨if f.privateAfter then s!"Refundable dividend tax on hand: eligible {c (eligibleRDTOH f)}, non-eligible {c (nonEligibleRDTOH f)}."
      else "Not a private corporation immediately after: no refundable dividend tax on hand carries over.", "ITA 87(2)(aa)"⟩,
    ⟨s!"Losses continued: non-capital {c (nonCapitalLosses f)}, net capital {c (netCapitalLosses f)}.", "ITA 87(2.1)"⟩], []⟩

/-! ## Truths -/

private theorem add_sub_cancel (a b : Nat) : a + b - a = b := by omega

/-- (d)(ii): each class continues at the predecessors' undepreciated capital cost: no recapture or loss on the
amalgamation. -/
theorem ucc_continues (f : Facts) (name : String) : ucc f name = costAmounts f name := add_sub_cancel _ _

/-- (z.1): a predecessor 83(2.1) would reach brings nothing to the capital dividend account. -/
theorem tainted_excluded (f : Facts) (p : Predecessor) (h : p.cdaTainted = true) :
    cda { f with predecessors := p :: f.predecessors } = cda f := by
  simp [cda, h]

/-- (aa): a public new corporation inherits no refundable dividend tax on hand. -/
theorem public_no_rdtoh (f : Facts) (h : f.privateAfter = false) : eligibleRDTOH f = 0 ∧ nonEligibleRDTOH f = 0 := by
  simp [eligibleRDTOH, nonEligibleRDTOH, h]

/-- (aa)(ii)(A): a predecessor that was public at the end of its last year brings no refundable dividend tax on hand. -/
theorem public_predecessor_excluded (f : Facts) (p : Predecessor) (h : p.privateAtEnd = false) :
    eligibleRDTOH { f with predecessors := p :: f.predecessors } = eligibleRDTOH f := by
  simp [eligibleRDTOH, rdtohPredecessors, h]

/-- 87(11): the parent's proceeds for the subsidiary's shares are never below its adjusted cost base: no loss. -/
theorem vertical_no_loss (w : WindingUp.Facts) : w.adjustedCostBase ≤ verticalShareProceeds w := Nat.le_max_right _ _

end Canteen.ITA.AmalgamationContinuity
