import Canteen.ITA.S146_02.LifelongLearning

/-!
# Tests: the Lifelong Learning Plan (146.02)

Constructed examples.
-/

namespace Canteen.Tests.LifelongLearning

open Canteen Canteen.ITA Canteen.ITA.LifelongLearning

-- Nadia withdraws $10,000 in 2024 and another $10,000 in 2025 for her nursing degree; a third $1,000 would break the
-- $20,000 limit.
example : withinLimits 0 0 1000000 = true ∧ withinLimits 0 1000000 1000000 = true := by decide
example : withinLimits 0 2000000 100000 = false := by decide
-- $11,000 in one year breaks the $10,000 yearly limit.
example : withinLimits 1000000 1000000 100000 = false := by decide

-- She studies full time in the second and third years and graduates before the fourth: repayment starts in year 5 (she
-- was not a student in years 4 and 5).
example : repaymentStart (fun y => y == 2 || y == 3) = 5 := by decide
-- Not a student in years 2 and 3: repayment starts in year 3.
example : repaymentStart (fun _ => false) = 3 := by decide

-- Repaying $2,000 a year on $20,000: nothing is included.
example : schedule 2000000 0 [200000, 200000, 200000] = [0, 0, 0] := by decide
-- Repaying nothing in the first year: $2,000 is income, and the balance falls to $18,000, so next year $2,000 again.
example : schedule 2000000 0 [0, 0] = [200000, 200000] := by decide
-- Repaying $500 against a $2,000 requirement: $1,500 is income.
example : inclusion 2000000 0 50000 = 150000 := by decide

-- Emigrating with $14,000 left, $4,000 repaid within 60 days: $10,000 is income. On death, $14,000, unless her husband
-- takes it over.
example : onEmigration 1400000 400000 = 1000000 := by decide
example : onDeath 1400000 0 false = 1400000 ∧ onDeath 1400000 0 true = 0 := by decide

#guard (explain 2000000 0 200000).conclusion

end Canteen.Tests.LifelongLearning
