import Canteen.ITA.S104.DeemedResidentTrusts

/-!
# Tests: the trust deduction of a trust deemed resident in Canada (104(7.01))

Constructed examples.
-/

namespace Canteen.Tests.DeemedResidentTrusts

open Canteen Canteen.ITA Canteen.ITA.DeemedResidentTrusts

-- A Bahamas trust settled by a Canadian is deemed resident. It would deduct $200,000 for income payable to
-- beneficiaries, of which $40,000 of Canadian dividends goes to a beneficiary in the United States (a treaty country)
-- and $30,000 of Canadian interest to one in a non-treaty country; it also has $10,000 of designated income payable to
-- non-residents. The deduction is limited to $200,000 − ($10,000 + $14,000 + $18,000) = $158,000.
def flows : List Flow := [⟨4000000, true⟩, ⟨3000000, false⟩]
example : reduction 1000000 flows = 4200000 := by decide
example : maxDeduction 20000000 1000000 flows = 15800000 := by decide

-- All beneficiaries in Canada: the full $200,000.
example : maxDeduction 20000000 0 [] = 20000000 := by decide

example : (explain 20000000 1000000 flows).conclusion = true := by decide
