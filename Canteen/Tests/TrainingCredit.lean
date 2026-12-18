import Canteen.ITA.S122_91.TrainingCredit

/-!
# Tests: the Canada training credit (122.91, 118.5(1.2))

Constructed examples.
-/

namespace Canteen.Tests.TrainingCredit

open Canteen Canteen.ITA Canteen.ITA.TrainingCredit

-- Jo, 30, earned $45,000 in each of 2020 to 2023 (well within the third bracket), so $250 accrues for each of 2021 to
-- 2024. In 2024 she pays $3,000 for a college course: she can claim the $1,000 accumulated (half the fees would be
-- $1,500).
def worked (yr age : Nat) : Year :=
  { year := yr, age := age, priorEarnings := 4500000, priorIncome := 4500000, priorThirdBracket := 11000000 }
def jo : List Year :=
  [{ worked 2020 30 with priorEarnings := 0 }, worked 2021 31, worked 2022 32, worked 2023 33,
    { worked 2024 34 with tuition := 300000 }]
example : credits {} jo = [0, 0, 0, 0, 100000] := by decide
-- After the claim her limit restarts: 2025 brings $250.
example : limit (jo.foldl step {}) (worked 2025 35) = 25000 := by decide

-- Her tuition credit for 2024 is 15% of $3,000 less 15% of the $1,000 training credit: $300.
example : tuitionCredit 300000 100000 = 30000 := by decide

-- If she had earned only $8,000 a year, nothing would accrue.
example : credits {} (jo.map fun y => { y with priorEarnings := 800000 }) = [0, 0, 0, 0, 0] := by decide

-- A 70-year-old taking a course gets nothing.
example : credit { limit := 100000 } { worked 2025 70 with tuition := 500000 } = 0 := by decide

#guard (explain (jo.take 4 |>.foldl step {}) { worked 2024 34 with tuition := 300000 }).conclusion

end Canteen.Tests.TrainingCredit
