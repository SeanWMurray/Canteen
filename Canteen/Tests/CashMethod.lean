import Canteen.ITA.S28.CashMethod

/-!
# Tests: the cash method, section 28

A cattle farmer receives $80,000, pays $110,000 and claims $5,000 of capital cost allowance: a $35,000 loss before the
inventory adjustments. At year end it owns feeder cattle that cost $20,000 (worth $25,000), a registered heifer bought
this year for $10,000, and inventory worth $60,000 in all. Constructed examples.
-/

namespace Canteen.Tests.CashMethod

open Canteen Canteen.ITA Canteen.ITA.CashMethod

def feeders : Item := .ordinary 2000000 2500000
def heifer : Item := .animal 1000000 true 0 0 500000

-- (1.2): the feeders at cost; the heifer at no less than 70% of its cost, despite the $5,000 designated.
example : feeders.value 365 = 2000000 ∧ heifer.value 365 = 700000 := by decide
example : purchasedValue 365 [feeders, heifer] = 2700000 := by decide
-- A designation over cost is brought down to it.
example : (Item.animal 1000000 true 0 0 1200000).value 365 = 1000000 := by decide
-- (1.3): a 146-day first year: 100 − 30 × 146 ÷ 365 = 88%.
example : heifer.value 146 = 880000 := by decide
-- (1.2)(b): the next year, 70% of last year's $7,000.
example : (Item.animal 1000000 false 700000 0 400000).value 365 = 490000 := by decide

def year : Year := { received := 8000000, paid := 11000000, deductions := 500000, inventoryValue := 6000000, purchasedInventory := 2700000, specified := 1000000 }

example : year.base = -3500000 ∧ year.loss = 3500000 := by decide
-- (c): $27,000 mandatory (the lesser of the loss and purchased inventory); (b): $10,000 optional.
example : year.mandatory = 2700000 ∧ year.optional = 1000000 ∧ year.income = 200000 := by decide
-- Next year, (f) deducts both.
example : year.adjustments = 3700000 := by decide
-- With purchased inventory covering the loss, the loss is wiped out.
example : ({ year with purchasedInventory := 4000000, specified := 0 }).income = 0 := by decide
-- (b) is capped by the inventory's value less (c).
example : ({ year with specified := 5000000 }).optional = 3300000 := by decide
-- The year of death, and a fishing business: no adjustments.
example : ({ year with dies := true }).income = -3500000 := by decide
example : ({ year with farming := false }).adjustments = 0 := by decide

-- 28(2): a joint business only if every person elects.
example : jointMayUse [true, true] = true ∧ jointMayUse [true, false] = false := by decide

end Canteen.Tests.CashMethod
