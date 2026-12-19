import Canteen.ITA.S110_2.LumpSumAveraging

/-!
# Tests: retroactive lump-sum averaging (110.2, 120.31)

Constructed examples.
-/

namespace Canteen.Tests.LumpSumAveraging

open Canteen Canteen.ITA Canteen.ITA.LumpSumAveraging

-- Paula wins a wrongful dismissal award in 2025: $30,000 for lost 2022 salary and $25,000 for 2023. Spread back, her
-- 2022 tax rises by $6,000 (plus $900 notional interest) and her 2023 tax by $5,000. Taken in 2025 at her top rate the
-- $55,000 would cost $16,500: averaging saves $4,600.
def portions : List Portion :=
  [{ year := 2022, amount := 3000000, taxPayable := 1000000, taxWith := 1600000, interest := 90000 },
    { year := 2023, amount := 2500000, taxPayable := 1100000, taxWith := 1600000 }]
example : deduction false .employmentAward 2025 portions = 5500000 := by decide
example : added false .employmentAward 2025 portions = 1190000 := by decide
example : worthwhile false .employmentAward 2025 portions 1650000 = true := by decide

-- The interest part of the award cannot be averaged.
example : deduction false .interest 2025 portions = 0 := by decide
-- $2,500 of arrears is below the $3,000 threshold.
example : deduction false .supportArrears 2025 [{ year := 2023, amount := 250000, taxPayable := 0, taxWith := 0 }] = 0 :=
  by decide
-- A year she was not resident throughout does not count.
example : total .employmentAward 2025 [{ (portions.head!) with eligibleYear := false }] = 0 := by decide
-- A trust cannot average.
example : deduction true .pensionArrears 2025 portions = 0 := by decide

#guard (explain .employmentAward 2025 portions 1650000).conclusion

end Canteen.Tests.LumpSumAveraging
