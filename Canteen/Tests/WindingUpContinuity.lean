import Canteen.ITA.S88.WindingUpContinuity

/-!
# Tests: what a parent inherits on a winding-up, 88(1)(e.1) to (f)

Constructed examples.
-/

namespace Canteen.Tests.WindingUpContinuity

open Canteen Canteen.ITA Canteen.ITA.WindingUpContinuity

-- 88(1)(f): equipment that cost the subsidiary $100,000, passed up at its $40,000 share of undepreciated capital cost.
def equipment : Depreciable := { subsidiaryCapitalCost := 10000000, proceeds := 4000000 }
example : equipment.parentCapitalCost = 10000000 ∧ equipment.deemedAllowance = 6000000 ∧ equipment.parentUcc = 4000000 := by decide
-- Passed up at more than its capital cost: no deemed allowance.
example : ({ subsidiaryCapitalCost := 10000000, proceeds := 12000000 } : Depreciable).deemedAllowance = 0 := by decide

-- (e.3), (e.6), (e.7): the subsidiary's 2023 credits join the parent's.
example : merge [(2024, 500000)] [(2023, 300000)] = [(2024, 500000), (2023, 300000)] := by decide
-- (e.3)(ii)(C): after an acquisition of control, $300,000 of credits against $120,000 of tax on the same business.
example : usableCredits 30000000 12000000 true = 12000000 ∧ usableCredits 30000000 12000000 false = 30000000 := by decide
-- (e.9): the parent's prior-year taxable income for the qualifying corporation test includes the subsidiary's.
example : combined 40000000 25000000 = 65000000 ∧ subsidiaryAfter 25000000 true = 0 := by decide

end Canteen.Tests.WindingUpContinuity
