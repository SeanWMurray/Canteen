import Canteen.ITA.S66.SuccessorPools

/-!
# Tests: successor resource pools, 66.7(3) to (5), (10)

A corporation buys oil and gas properties whose seller had pools left; the properties earn $2 million this year.
Constructed examples.
-/

namespace Canteen.Tests.SuccessorPools

open Canteen Canteen.ITA Canteen.ITA.SuccessorPools

-- (3): $5 million of exploration expense left: deductible up to the $2 million the properties earn.
example : ({ pool := .exploration, remaining := 500000000, attributableIncome := 200000000 } : Successor).deduction = 200000000 := by decide
-- (4): $10 million of development expense: 30% is $3 million, but only $1 million of the income is left after (3).
example : ({ pool := .development, remaining := 1000000000, attributableIncome := 200000000, otherDeductions := 100000000 } : Successor).deduction = 100000000 := by
  decide
-- (5): $10 million of oil and gas property expense: 10%, $1 million, within $5 million of income.
example : ({ pool := .oilAndGas, remaining := 1000000000, attributableIncome := 500000000 } : Successor).deduction = 100000000 := by decide

-- (10): after an acquisition of control, the corporation's own $4 million exploration pool shelters only the income
-- from the properties it held then: none, or $1.5 million.
example : afterControl .exploration 400000000 0 0 = 0 ∧ afterControl .exploration 400000000 150000000 0 = 150000000 := by decide

end Canteen.Tests.SuccessorPools
