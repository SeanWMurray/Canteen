import Canteen.ITA.S142.DebtAccrual

/-!
# Tests: accruing a financial institution's return on debt, 142.3; ITR 9100 to 9102; 142.6(1), (1.1), (1.2)

Constructed examples.
-/

namespace Canteen.Tests.DebtAccrual

open Canteen Canteen.ITA Canteen.ITA.DebtAccrual

-- A $10,000 bond at par paying $1,000 a year for two years and $10,000 at the end, a 10% yield: $1,000 a year of
-- return, the balance run out, the $2,000 total return allocated exactly.
example : levelYield 1 10 1000000 [100000, 1100000] = [100000, 100000] ∧ finalBalance 1 10 1000000 [100000, 1100000] = 0 := by decide
example : totalReturn 1000000 [100000, 1100000] = 200000 := by decide
-- A zero-coupon bond bought for $9,090.91 paying $10,000 in a year at 10%: the $909.09 discount is the year's return.
example : levelYield 1 10 909091 [1000000] = [90909] ∧ finalBalance 1 10 909091 [1000000] = 0 := by decide
-- Semi-annual periods grouped into years: two in the first year, one in the second.
example : byYear [100000, 100000, 50000] [2, 1] = [200000, 50000] := by decide

-- Reg. 9101, 9102(5): $1,000 accrued this year; earlier years' return redetermined at $2,100 against $2,000 included:
-- $1,100 included; redetermined at $1,950: $1,000 included and $50 deducted.
example : inclusion 100000 (accrualAdjustment false 210000 200000) false false = 110000 := by decide
example : inclusion 100000 (accrualAdjustment false 195000 200000) false false = 100000 ∧
    deduction (accrualAdjustment false 195000 200000) false false = 5000 := by decide
-- 9102(4): no adjustment in the first year. 142.3(3): nothing for a mark-to-market obligation.
example : accrualAdjustment true 210000 200000 = 0 ∧ inclusion 100000 0 true false = 0 := by decide
-- 142.3(2): $1,000 was required for an earlier year and $600 included: $400 now.
example : catchUp 100000 60000 = 40000 := by decide

-- 142.6(1)(b): a corporation becomes a financial institution holding a bond with a $9,500 basis worth $10,200: a $700
-- gain, and a new $10,200 cost.
example : deemedDisposition 950000 1020000 = (70000, 1020000) := by decide

end Canteen.Tests.DebtAccrual
