import Canteen.ITA.S49.Options

/-!
# Tests: 49(1) to (5)

Constructed examples.
-/

namespace Canteen.Tests.Options

open Canteen Canteen.ITA Canteen.ITA.Options

-- 49(1): a holding company writes a call on its public shares for a $5,000 premium: a $5,000 gain; a corporation's
-- warrant on its own shares, or an option on a principal residence: none.
example : grantGain .ordinary 5000_00 = 5000_00 ∧ grantGain .principalResidence 5000_00 = 0 := by decide
example : grantGain .corporateTreasury 5000_00 = 0 := by decide

-- (2): a $20,000 warrant sold to an arm's length investor lapses: no gain; held by the founder's spouse: $20,000;
-- flow-through: no gain.
example : expiryGain .corporateTreasury {} 20000_00 = 0 := by decide
example : expiryGain .corporateTreasury { holderArmsLength := false } 20000_00 = 20000_00 := by decide
example : expiryGain .corporateTreasury { holderArmsLength := false, flowThrough := true } 20000_00 = 0 := by decide
-- (2.1): a trust's unit option granted to a related person lapses: the premium.
example : expiryGain .trustTreasury { granteeArmsLength := false } 8000_00 = 8000_00 := by decide
example : expiryGain .trustTreasury {} 8000_00 = 0 := by decide

-- (3): a call on land at $1,000,000 bought for $30,000: the vendor's proceeds $1,030,000, the purchaser's cost
-- $1,030,000; under 53(1)(j), the employee's $0 cost base instead.
example : callProceeds 1000000_00 30000_00 = 1030000_00 ∧ callCost 1000000_00 30000_00 none = 1030000_00 := by decide
example : callCost 1000000_00 30000_00 (some 0) = 1000000_00 := by decide

-- (3.01): $4,000 of 53(2)(g.1) reductions: deducted and added back.
example : specifiedAdjustments 4000_00 = (4000_00, 4000_00) ∧ adjustedBase 50000_00 4000_00 = 50000_00 := by decide

-- (3.1): a put at $40 a share on 1,000 shares, bought for $2,000: the holder's proceeds $38,000; the grantor's cost
-- $38,000.
example : putProceeds 40000_00 2000_00 = 38000_00 ∧ putCost 40000_00 2000_00 = 38000_00 := by decide

-- (4), (5): a call written in 2024 for $10,000 and extended in 2025 for $3,000, exercised in 2026 at $500,000: the
-- proceeds include $13,000, and each year can be amended on time to exclude its premium.
def written : Written := { premiums := [(2024, 10000_00), (2025, 3000_00)], exercisedAt := some 500000_00 }
example : written.total = 13000_00 ∧ written.proceeds = 513000_00 := by decide
example : initialYearIncome 90000_00 10000_00 true true = 80000_00 ∧ initialYearIncome 90000_00 10000_00 true false = 90000_00 := by decide
-- Unexercised: the premiums remain gains of their years.
example : ({ written with exercisedAt := none } : Written).proceeds = 0 := by decide

example : (explain written).conclusion = true := by decide

end Canteen.Tests.Options
