import Canteen.ITA.S66.ForeignExplorationDeduction

/-!
# Tests: the 66(4) deduction for pre-2001 foreign exploration and development expenses

Constructed examples.
-/

namespace Canteen.Tests.ForeignExplorationDeduction

open Canteen Canteen.ITA Canteen.ITA.ForeignExplorationDeduction

-- A mining company has $2,000,000 of pre-2001 foreign exploration expenses, $1,200,000 already deducted. With $300,000
-- of income from its Chilean mine, it deducts $300,000.
def miner : Facts := { expenses := 2000000_00, deductedBefore := 1200000_00, productionIncome := 300000_00 }
example : balance miner = 800000_00 ∧ deduction miner = 300000_00 := by decide
-- With no foreign income, at most 10% of the balance: $80,000 of a $100,000 claim.
example : deduction { miner with productionIncome := 0, claim := 100000_00 } = 80000_00 := by decide
-- Selling the Chilean property: $700,000 included under 59(1), $100,000 of the 66.7(2) deduction not used against
-- production income: the base rises to $900,000, and the whole $800,000 balance goes.
example : deduction { miner with dispositions := [{ included := 700000_00, successorPart := 100000_00 }] } =
    800000_00 := by decide
-- An 80(8) debt forgiveness reduction of $500,000 shrinks the balance to $300,000.
example : balance { miner with reductions80_8 := 500000_00 } = 300000_00 := by decide
-- Not resident throughout the year: nothing.
example : deduction { miner with residentThroughout := false } = 0 := by decide

example : (explain miner).conclusion = true := by decide

end Canteen.Tests.ForeignExplorationDeduction
