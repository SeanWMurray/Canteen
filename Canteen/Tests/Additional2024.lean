import Canteen.ITA.S110_6.Additional2024

/-!
# Tests: the additional capital gains deduction for 2024 (110.6(2.2), (2.3))

An owner sells qualified small business corporation shares on August 1, 2024 for a $2,000,000 gain ($1,000,000
taxable), having used $508,418 of deduction under 110.6(2.1). Constructed examples.
-/

namespace Canteen.Tests.Additional2024

open Canteen Canteen.ITA Canteen.ITA.Additional2024

def sale : Facts := { cumulativeGainsLimit := 2 * 100000000, annualGainsLimit := 2 * 100000000, deducted := 2 * 50841800, qualifyingAfter := 2 * 100000000 }
-- The least of $116,582 and what is left of the limits ($491,582): $116,582.
example : limit sale = 2 * 11658200 := by decide
-- The gain was only $200,000 more than the regular deduction used: the limits cap it.
example : limit { sale with cumulativeGainsLimit := 2 * 60000000, annualGainsLimit := 2 * 60000000 } = 2 * 9158200 := by decide
-- The regular deduction was not claimed in full: nothing.
example : limit { sale with claimedMaximum := false } = 0 := by decide
-- Sold before June 25, 2024: no qualifying gain.
example : limit { sale with qualifyingAfter := 0 } = 0 := by decide

end Canteen.Tests.Additional2024
