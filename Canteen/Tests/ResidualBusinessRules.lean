import Canteen.ITA.S12.ResidualBusinessRules

/-!
# Tests: written-down inventory, deemed interest, mutual holding corporation dividends, non-life insurers and the
# treaty branch tax rate, ITA 12.4, 80.5, 139.2, 141.1, 219.2

Constructed examples.
-/

namespace Canteen.Tests.ResidualBusinessRules

open Canteen Canteen.ITA Canteen.ITA.ResidualBusinessRules

-- 12.4: a land developer deducted $30,000 of 20(1)(p) bad debts on a lot it sold on credit, and recovered $5,000;
-- it sells the lot again: $25,000 comes back in.
example : inventoryInclusion true 3000000 500000 = 2500000 := by decide
-- Not until it disposes of it; and nothing if the recoveries match.
example : inventoryInclusion false 3000000 500000 = 0 := by decide
example : inventoryInclusion true 3000000 3000000 = 0 := by decide

-- 80.5: a shareholder's interest-free $200,000 loan used to buy rental property: the $8,000 80.4 benefit is
-- deductible interest; used for a cottage, it is not.
example : deemedInterest 800000 true = 800000 := by decide
example : deemedInterest 800000 false = 0 := by decide

-- 139.2: $1,200 of property distributed to a policyholder is a $1,200 dividend.
example : mhcDividend 120000 = 120000 := by decide

-- 141.1: a property and casualty insurer that is otherwise private has no capital dividend account or dividend
-- refund, but stays private for other purposes; a life insurer is unaffected.
example : isPrivate true true .capitalDividendAccount = false := by decide
example : isPrivate true true .dividendRefund129 = false := by decide
example : isPrivate true true .other = true := by decide
example : isPrivate true false .dividendRefund129 = true := by decide

-- 219.2: a treaty limiting dividends from a wholly-owned subsidiary to 5% and silent on branch tax: 5%.
example : branchRate false (some 500) = 500 := by decide
-- A treaty that limits the branch tax itself is applied under 219 directly; no treaty: 25%.
example : branchRate true (some 500) = 2500 := by decide
example : branchRate false none = 2500 := by decide

example : (explain 3000000 500000).conclusion = true := by decide

end Canteen.Tests.ResidualBusinessRules
