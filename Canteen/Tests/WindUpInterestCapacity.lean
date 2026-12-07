import Canteen.ITA.S88.WindUpInterestCapacity

/-!
# Tests: 88(1.11), (1.12)

Constructed examples.
-/

namespace Canteen.Tests.WindUpInterestCapacity

open Canteen Canteen.ITA Canteen.ITA.WindUpInterestCapacity

-- 88(1.11): a parent with $200,000 of excess capacity in year 3 (its 2024) winds up a subsidiary whose 2023 and 2024 years
-- (ending in parent years 2 and 3) had $500,000 and $300,000 of excess capacity, $100,000 of it absorbed: for parent
-- year 4 the cumulative capacity is $900,000; by year 7 the old years have lapsed.
def parent : List Capacity := [⟨3, 200000_00, 0, 0⟩]
def sub : List Capacity := [⟨2, 500000_00, 100000_00, 0⟩, ⟨3, 300000_00, 0, 0⟩]
example : cumulative (combined parent sub) 4 = 900000_00 ∧ cumulative parent 4 = 200000_00 := by decide
example : cumulative (combined parent sub) 6 = 500000_00 ∧ cumulative (combined parent sub) 7 = 0 := by decide

-- 88(1.12): the parent deducts $400,000 of the subsidiary's $1,000,000 non-capital loss, the subsidiary's W being
-- $700,000 of interest and capital cost allowance and X $100,000: (h) adds $400,000 × $600,000 ÷ $1,000,000 = $240,000.
example : parentAdditionH 400000_00 1000000_00 700000_00 100000_00 0 = 240000_00 := by decide
-- A loss bigger than W − X: J is W − X; smaller: the loss.
example : additionH 100000_00 100000_00 700000_00 100000_00 0 = 100000_00 := by decide

example : (explain parent sub 4).conclusion = true := by decide

end Canteen.Tests.WindUpInterestCapacity
