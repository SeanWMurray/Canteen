import Canteen.ITA.S13.HalfYearTransfers

/-!
# Tests: straddle-year factors, amounts left out of the accelerated additions, and transfers that skip the half-year
# rule, ITR 1100(2.01) to (2.4)

Constructed examples.
-/

namespace Canteen.Tests.HalfYearTransfers

open Canteen Canteen.ITA Canteen.ITA.HalfYearTransfers
open Canteen.ITA.ReacceleratedIncentive (Property Facts)

/-! ## 1100(2.01), (2.011) -/

-- Equipment (Class 8) bought in March 2023, accelerated investment incentive property.
def drill : Property := { cost := 4000000, acquired := ⟨2023, 3, 1⟩ }
-- A June year end: July 1, 2023 to June 30, 2024. $100,000 became available for use in 2023 and $300,000 in 2024.
def june24 : Year := ⟨⟨2023, 7, 1⟩, ⟨2024, 6, 30⟩⟩
-- A is (1/2 × 100,000 + 0 × 300,000) / 400,000 = 1/8.
example : aFor "8" june24 drill 10000000 30000000 = (10000000, 80000000) := by decide
-- A calendar 2024 year does not straddle: nil.
def cal24 : Year := ⟨⟨2024, 1, 1⟩, ⟨2024, 12, 31⟩⟩
example : aFor "8" cal24 drill 10000000 30000000 = (0, 1) := by decide
-- Class 43.1 over 2025 and 2026, equal amounts: (3/2 + 5/6) / 2 = 7/6.
def june26 : Year := ⟨⟨2025, 7, 1⟩, ⟨2026, 6, 30⟩⟩
def panel : Property := { cost := 100, acquired := ⟨2024, 2, 1⟩ }
example : aFor "43.1" june26 panel 100 100 = (2800, 2400) := by decide
-- Nothing in either part: the second year's factor.
example : aFor "43.1" june26 panel 0 0 = (5, 6) := by decide

-- A.1: Class 44 (a patent) over 2026 and 2027, equal amounts: (3 + 0) / 2.
def patent : Property := { cost := 100, acquired := ⟨2025, 9, 1⟩ }
def june27 : Year := ⟨⟨2026, 7, 1⟩, ⟨2027, 6, 30⟩⟩
example : a1For "44" june27 patent 50 50 = (150, 100) := by decide
-- Class 8 over 2026 and 2027 is not blended: still 1/2.
example : a1For "8" june27 patent 50 50 = (1, 2) := by decide
-- Class 8 over 2029 and 2030 is: (1/2 × 50 + 0 × 50) / 100 = 1/4.
def june30 : Year := ⟨⟨2029, 7, 1⟩, ⟨2030, 6, 30⟩⟩
example : a1For "8" june30 patent 50 50 = (50, 200) := by decide
-- Class 44 over 2029 and 2030 is not blended: nil.
example : a1For "44" june30 patent 50 50 = (0, 1) := by decide

/-! ## 1100(2.02), (2.021) -/

-- A building under construction: $40,000 spent in June 2018 and $60,000 in March 2019.
def early : Incurred := { amount := 4000000, incurred := ⟨2018, 6, 1⟩ }
def late : Incurred := { amount := 6000000, incurred := ⟨2019, 3, 1⟩ }
-- Accelerated only because no one claimed CCA on it: the 2018 amount leaves D and goes to F.
example : inD .accelerated true [early, late] = 6000000 := by decide
example : toF .accelerated true false [early, late] = 4000000 := by decide
-- Unless it would have had nothing in F anyway.
example : toF .accelerated true true [early, late] = 0 := by decide
-- Bought after the cutoff from an arm's-length dealer's inventory: all of it stays.
example : inD .accelerated true [{ early with inventoryPurchase := true }, late] = 10000000 := by decide
-- Accelerated under the second condition: nothing leaves.
example : inD .accelerated false [early, late] = 10000000 := by decide
-- Reaccelerated: a 2024 amount leaves, and so does a 2025 amount deemed deducted under 20(16).
def y24 : Incurred := { amount := 100000, incurred := ⟨2024, 11, 1⟩ }
def y25 : Incurred := { amount := 200000, incurred := ⟨2025, 2, 1⟩, deemedDeducted := true }
def y25b : Incurred := { amount := 300000, incurred := ⟨2025, 3, 1⟩ }
example : inD .reaccelerated true [y24, y25, y25b] = 300000 := by decide
-- Under the November 2018 cutoff all three are later, and only the deemed deduction leaves.
example : inD .accelerated true [y24, y25, y25b] = 400000 := by decide

/-! ## 1100(2.2) to (2.4) -/

-- A parent sells a truck it has owned since January 2022 to its subsidiary, whose year ends December 31, 2024.
def truck : Transfer :=
  { nonArmsLength := true, ownedFrom := ⟨2022, 1, 15⟩, yearEnd := ⟨2024, 12, 31⟩, availableOwn := ⟨2024, 9, 1⟩,
    availableEarlier := some ⟨2022, 2, 1⟩ }
example : truck.applies = true := by decide
example : truck.availableForUse = ⟨2022, 2, 1⟩ := by decide
-- 364 days before December 31, 2024 is January 2, 2024: owned from then, it qualifies; from January 3, not.
example : ({ truck with ownedFrom := ⟨2024, 1, 2⟩ } : Transfer).applies = true := by decide
example : ({ truck with ownedFrom := ⟨2024, 1, 3⟩ } : Transfer).applies = false := by decide
-- Unless the parent had itself received it under (2.2).
example : ({ truck with ownedFrom := ⟨2024, 3, 1⟩, transferorRolled := true } : Transfer).applies = true := by decide
-- Only a 251(5)(b) right: the half-year rule applies.
example : ({ truck with onlyByRight := true } : Transfer).applies = false := by decide
-- From an arm's-length seller: it applies too.
example : ({ truck with nonArmsLength := false } : Transfer).applies = false := by decide
-- A butterfly transfer of property owned long enough.
example : ({ truck with nonArmsLength := false, butterfly := true } : Transfer).applies = true := by decide

-- The subsidiary's Class 10 at the end of 2024: the $50,000 truck alone, used by the parent before (not AIIP).
def truckCost : Property :=
  { cost := 5000000, acquired := ⟨2024, 6, 1⟩, depreciatedBefore := true, rolledOrRelated := true }
def subsidiary (p : Property) : Facts := { cls := "10", year := 2024, ucc := 5000000, properties := [p] }
-- Without (2.2), half the addition: 30% of $25,000 = $7,500. With it, 30% of $50,000 = $15,000.
example : ReacceleratedIncentive.maximum (subsidiary truckCost) = 750000 := by decide
example : ReacceleratedIncentive.maximum (subsidiary (truck.property truckCost)) = 1500000 := by decide
-- (2.3): the parent leaves the $50,000 out of its G.
example : truck.transferorG 5000000 = 0 := by decide
example : ({ truck with onlyByRight := true } : Transfer).transferorG 5000000 = 5000000 := by decide

-- (2.21): property deemed disposed of and reacquired on a change of use, owned since 2020.
def reacquired : Transfer := deemedReacquisition ⟨2020, 1, 1⟩ ⟨2024, 12, 31⟩ ⟨2020, 2, 1⟩
example : reacquired.applies = true := by decide
example : reacquired.availableForUse = ⟨2020, 2, 1⟩ := by decide

-- (2.4): Class 10 property that would be Class 16(e) goes to Class 16.
example : proceedsClass "10" true = "16" := by decide
example : proceedsClass "10" false = "10" := by decide
example : proceedsClass "8" true = "8" := by decide

example : (explain truck).conclusion = true := by decide

end Canteen.Tests.HalfYearTransfers
