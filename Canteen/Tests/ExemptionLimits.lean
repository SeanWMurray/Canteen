import Canteen.ITA.S110_6.ExemptionLimits

/-!
# Tests: 110.6(1.1), (4), (5), (13), (31)

Constructed examples.
-/

namespace Canteen.Tests.ExemptionLimits

open Canteen Canteen.ITA Canteen.ITA.ExemptionLimits

-- 110.6(1.1): a farm corporation with $3,000,000 of assets, $400,000 in a NISA account: tested on $2,600,000.
example : assetsForTests 3000000_00 400000_00 = 2600000_00 := by decide
-- (4): a $700,000 claim, the (2)(a) amount $625,000 and the (2.2) amount nil: $625,000.
example : totalDeduction 700000_00 625000_00 0 = 625000_00 := by decide
-- (5): an owner who emigrated in June, resident throughout the year before: resident throughout the year.
example : residentThroughout true true false = true ∧ residentThroughout true false false = false := by decide
-- (13): gains in the non-resident part of the year: nil.
example : gainsCounted 80000_00 true = 0 ∧ gainsCounted 80000_00 false = 80000_00 := by decide

-- (31): shares sold in 2022 with a reserve, so that $400,000 of deductions were claimed over 2022 to 2025 under the
-- rising limit, when without the reserve only $340,000 could have been: the 2025 deduction of $150,000 falls by $60,000.
example : afterReserveRule 150000_00 400000_00 340000_00 true = 90000_00 := by decide
example : afterReserveRule 150000_00 400000_00 340000_00 false = 150000_00 := by decide

example : (explain 150000_00 400000_00 340000_00 true).conclusion = true := by decide

end Canteen.Tests.ExemptionLimits
