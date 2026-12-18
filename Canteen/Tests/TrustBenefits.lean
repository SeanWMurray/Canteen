import Canteen.ITA.S105.TrustBenefits

/-!
# Tests: benefits from a trust and income interests (105, 106)

Constructed examples.
-/

namespace Canteen.Tests.TrustBenefits

open Canteen Canteen.ITA Canteen.ITA.TrustBenefits

-- A family trust lets a beneficiary live rent-free in its cottage, worth $12,000 a year in rent: income under 105(1).
example : inclusion { value := 1200000 } = 1200000 := by decide

-- A $5,000 distribution of income already included under 104(13) is not counted again; a $20,000 capital distribution
-- that reduces the beneficiary's cost base under 53(2)(h) is not income either.
example : inclusion { value := 500000, otherwiseIncluded := 500000 } = 0 := by decide
example : inclusion { value := 2000000, reducesCostBase := 2000000 } = 0 := by decide

-- The trust pays $8,000 of property tax on the house the widow lives in for life, all of it reasonable: her income.
example : upkeep 800000 800000 = 800000 := by decide

-- Ana buys her brother's income interest for $30,000. Over three years she includes $12,000 a year under 104(13) and
-- deducts the cost against it: $12,000, $12,000 and $6,000.
example : deductions (.purchased 3000000) 0 [1200000, 1200000, 1200000] = [1200000, 1200000, 600000] := by decide
-- Her brother, whose interest was created by their father's will, had no cost to deduct.
example : deductions .original 0 [1200000] = [0] := by decide

-- He sold it for $30,000, $2,000 of which was for income already payable and included under 104(13): $28,000 of income,
-- not a capital gain.
example : onDisposition 3000000 200000 = 2800000 := by decide

#guard !(explain { value := 1200000 }).conclusion

end Canteen.Tests.TrustBenefits
