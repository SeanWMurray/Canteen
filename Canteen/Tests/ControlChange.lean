import Canteen.ITA.S127.ControlChange

/-!
# Tests: SR&ED pools and credits after an acquisition of control, 37(6.1), 127(9.1)

A tech company with a $4 million SR&ED pool and $600,000 of unused investment tax credits is acquired. Constructed
examples.
-/

namespace Canteen.Tests.ControlChange

open Canteen Canteen.ITA Canteen.ITA.ControlChange

def pool : Pool := { beforeEvent := 500000000, reductions := 100000000, sameBusinessIncome := 150000000 }

-- 37(6.1): $1.5 million of income from the same business shelters $1.5 million of the $4 million pool; $2.5 million ground.
example : pool.preEvent = 400000000 ∧ pool.usable = 150000000 ∧ pool.reduction = 250000000 := by decide
-- The business discontinued: none of it survives.
example : ({ pool with carriedOn := false }).usable = 0 := by decide
-- $1 million used in an earlier year after the event as well.
example : ({ pool with earlierUse := 100000000 }).usable = 250000000 := by decide

-- 127(9.1): $300,000 of tax, $800,000 of $1.2 million of taxable income from the same business: $200,000 of credits usable.
def credits : Credits := { restricted := 60000000, tax := 30000000, sameBusinessIncome := 80000000, taxableIncome := 120000000 }
example : credits.sameBusinessTax = 20000000 ∧ credits.denied = 40000000 ∧ credits.usable = 20000000 := by decide
-- $50,000 of refundable Part VII tax on hand as well.
example : ({ credits with partVII := 5000000 }).denied = 35000000 := by decide
-- No income from the same business: all denied.
example : ({ credits with sameBusinessIncome := 0 }).denied = 60000000 := by decide

end Canteen.Tests.ControlChange
