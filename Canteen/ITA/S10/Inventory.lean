import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 10: valuing inventory

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-10.txt`):

**10(1)** For a business that is not an adventure or concern in the nature of trade, inventory is valued at the end of
the year at the lower of its cost and its fair market value then (or in a prescribed manner). **(1.01)** For an
adventure in the nature of trade, at cost. **(1.1)** The cost of land in inventory includes the interest and property
taxes (18(2)(a), (b)) not deductible to the taxpayer or to certain related persons, and not added to another cost.
**(2)** The inventory at the start of a year is valued at its value at the end of the year before. **(2.1)** The method
continues unless the Minister agrees to a change. **(4)** For (1), the fair market value of a profession's work in
progress is what can reasonably be expected to become receivable for it, and of advertising and packaging material,
parts and supplies (not obsolete, damaged or held for sale) its replacement cost. **(5)** Such material, parts,
supplies and a profession's work in progress are inventory; 20(1)(mm) property has a nil cost. **(6), (7), (8)** An
individual whose business is creating works of art may elect to value the inventory at nil, until the election is
revoked with the Minister's concurrence. **(9)** For an adventure valued under (1) at less than cost before (1.01), that
value is its cost. **(10)** At the end of the year before a loss restriction event, an adventure's inventory is valued at
the lower of cost and value, which becomes its cost. **(12), (13)** A non-resident removing property from (or adding it
to) its Canadian business inventory is treated as disposing of (or acquiring) it at its value. **(15)** Derivatives
(swaps, forwards, futures, options and the like) are not inventory.

Each item's cost, value, replacement cost or expected receivable, and kind are given; items are valued one by one. The
prescribed manner (Regulations 1801 and 1802) is `PrescribedInventory`.
-/

namespace Canteen.ITA.Inventory

/-- 10(4), (5), (15): what an item is. -/
inductive Kind where
  /-- Property held for sale or lease, or to be made into it (and obsolete, damaged or defective property). -/
  | stock
  /-- (4)(a), (5)(a): work in progress of a business that is a profession. -/
  | professionalWip
  /-- (4)(b), (5)(a): advertising or packaging material, parts or supplies. -/
  | supplies
  /-- (15): a swap, forward, future, option or similar agreement: not inventory. -/
  | derivative
  deriving Repr, DecidableEq, Inhabited

structure Item where
  description : String
  kind : Kind := .stock
  /-- The cost at which it was acquired (for land, with the (1.1) interest and taxes added). -/
  cost : Cents
  /-- Its fair market value at the end of the year. -/
  value : Cents
  /-- (4)(a): what can reasonably be expected to become receivable (profession's work in progress). -/
  expectedReceivable : Cents := 0
  /-- (4)(b): replacement cost (supplies). -/
  replacementCost : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 10(4): the fair market value for 10(1). -/
def Item.fairMarketValue (i : Item) : Cents :=
  match i.kind with
  | .professionalWip => i.expectedReceivable
  | .supplies => i.replacementCost
  | _ => i.value

/-- How the business values its inventory. -/
inductive Basis where
  /-- 10(1): a business (not an adventure): the lower of cost and value. -/
  | business
  /-- 10(1.01): an adventure or concern in the nature of trade: cost. -/
  | adventure
  /-- 10(10): an adventure at the end of the year before a loss restriction event: the lower of cost and value. -/
  | adventureBeforeLre
  /-- 10(6), (7): an individual's artistic endeavour, on the election: nil. -/
  | artistElected
  deriving Repr, DecidableEq, Inhabited

/-- The value of an item at the end of the year (derivatives are not inventory). -/
def Item.valuation (b : Basis) (i : Item) : Cents :=
  if i.kind == .derivative then 0
  else match b with
    | .business | .adventureBeforeLre => min i.cost i.fairMarketValue
    | .adventure => i.cost
    | .artistElected => 0

/-- The closing inventory. -/
def closing (b : Basis) (items : List Item) : Cents := (items.map (Item.valuation b)).sum

/-- 10(9), (10): the item's cost afterwards (the lower value for (10)). -/
def Item.costAfter (b : Basis) (i : Item) : Cents := if b == .adventureBeforeLre then min i.cost i.fairMarketValue else i.cost

/-- 10(2): the cost of goods sold, the opening inventory being last year's closing value. -/
def costOfSales (opening purchases closing : Cents) : Cents := opening + purchases - closing

def explain (b : Basis) (items : List Item) : Finding :=
  let c := formatCents
  ⟨closing b items > 0, [⟨s!"Inventory valued at {c (closing b items)}" ++
      (match b with
       | .business => " (the lower of cost and fair market value, item by item)."
       | .adventure => " (at cost, an adventure in the nature of trade)."
       | .adventureBeforeLre => " (the lower of cost and value, before a loss restriction event)."
       | .artistElected => " (nil, on the artist's election)."),
      match b with
       | .business => "ITA 10(1), (4)"
       | .adventure => "ITA 10(1.01)"
       | .adventureBeforeLre => "ITA 10(10)"
       | .artistElected => "ITA 10(6)"⟩], []⟩

/-! ## Truths -/

/-- Never more than cost. -/
theorem valuation_le_cost (b : Basis) (i : Item) : i.valuation b ≤ i.cost := by
  unfold Item.valuation; split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_left _ _
    · exact Nat.min_le_left _ _
    · exact Nat.le_refl _
    · exact Nat.zero_le _

/-- 10(1): a business never values an item above its value. -/
theorem business_le_value (i : Item) : i.valuation .business ≤ i.fairMarketValue := by
  unfold Item.valuation; split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

/-- 10(1.01): an adventure's inventory is at cost, never written down. -/
theorem adventure_at_cost (i : Item) (h : i.kind ≠ .derivative) : i.valuation .adventure = i.cost := by
  simp [Item.valuation, h]

/-- 10(15): derivatives are not valued as inventory. -/
theorem derivative_nil (b : Basis) (i : Item) (h : i.kind = .derivative) : i.valuation b = 0 := by
  simp [Item.valuation, h]

/-- A lower closing inventory means a higher cost of sales (a write-down is deducted). -/
theorem writedown_deducted (o p c₁ c₂ : Cents) (h : c₂ ≤ c₁) : costOfSales o p c₁ ≤ costOfSales o p c₂ :=
  Nat.sub_le_sub_left h _

end Canteen.ITA.Inventory
