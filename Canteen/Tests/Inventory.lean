import Canteen.ITA.S10.Inventory

/-!
# Tests: valuing inventory (section 10)

Constructed examples.
-/

namespace Canteen.Tests.Inventory

open Canteen Canteen.ITA Canteen.ITA.Inventory

def widgets : Item := { description := "widgets", cost := 1000000, value := 700000 }
def gadgets : Item := { description := "gadgets", cost := 500000, value := 900000 }
def boxes : Item := { description := "packaging", kind := .supplies, cost := 100000, value := 50000, replacementCost := 80000 }
def hedge : Item := { description := "a currency forward", kind := .derivative, cost := 0, value := 300000 }

-- 10(1): item by item, the lower of cost and value: $7,000 and $5,000; the packaging at replacement cost, $800; the
-- forward is not inventory.
example : closing .business [widgets, gadgets, boxes, hedge] = 1280000 := by decide
-- 10(1.01): a one-time land flip (an adventure) stays at cost: $15,000 for the widgets and gadgets.
example : closing .adventure [widgets, gadgets] = 1500000 := by decide
-- 10(10): before a loss restriction event the adventure is written down, and the lower value is its cost afterwards.
example : closing .adventureBeforeLre [widgets] = 700000 ∧ widgets.costAfter .adventureBeforeLre = 700000 := by decide
-- 10(6): a painter elects nil.
example : closing .artistElected [widgets, gadgets] = 0 := by decide
-- 10(4)(a): a lawyer's unbilled work: expected to bring in $40,000, cost $25,000: valued at $25,000.
example : ({ description := "unbilled work", kind := .professionalWip, cost := 2500000, value := 0, expectedReceivable := 4000000 } : Item).valuation .business = 2500000 := by
  decide

-- 10(2): opening inventory $20,000, purchases $100,000, closing $12,800: cost of sales $107,200.
example : costOfSales 2000000 10000000 1280000 = 10720000 := by decide

end Canteen.Tests.Inventory
