import Canteen.ITA.S137.CreditUnions

/-!
# Tests: credit unions, section 137

Constructed examples.
-/

namespace Canteen.Tests.CreditUnions

open Canteen Canteen.ITA Canteen.ITA.CreditUnions

-- 137(2): $5,000 of bonus interest and $3,000 of borrowing allocations paid in the period, $1,000 of which was deducted
-- for the year before: $7,000.
example : paymentsDeduction 500000 300000 100000 = 700000 := by decide
-- 137(5): a farmer's $400 rebate on an equipment loan is income; on a car loan for personal use, not.
example : memberInclusion 40000 true = 40000 ∧ memberInclusion 40000 false = 0 := by decide
-- 137(4.1): dividends on a member's unlisted shares are interest; a return of paid-up capital is not.
example : interest false false true = true ∧ interest true false true = false ∧ interest false true true = false := by decide

-- 137(6): $100 million owed to members (deposits included), $5 million of member shares: a $5.25 million maximum
-- cumulative reserve.
example : maximumCumulativeReserve 10000000000 500000000 = 525000000 := by decide
-- 137(4.3): a $2 million preferred-rate amount, a $90,000 small business deduction at 17%: $2,529,411.76.
example : preferredRateAmount 200000000 9000000 1700 = 252941176 := by decide
-- 137(3): taxable income of $1 million; 4/3 of the reserve less that amount is more; the small business deduction's base
-- is $500,000: B is $500,000. In 2015 (40%) at 17%: $34,000; in 2016 (20%): $17,000; in 2026: nothing.
example : base 100000000 525000000 252941176 50000000 = 50000000 := by decide
example : additionalDeduction 1700 100000000 525000000 252941176 50000000 (phaseOut 0 0 0 365 0 0) = 3400000 := by decide
example : additionalDeduction 1700 100000000 525000000 252941176 50000000 (phaseOut 0 0 0 0 366 0) = 1700000 := by decide
example : additionalDeduction 1700 100000000 525000000 252941176 50000000 (phaseOut 0 0 0 0 0 365) = 0 := by decide
-- A year from July 1, 2016 to June 30, 2017: 184 days at 20%, 181 at nil: 10.08%.
example : phaseOut 0 0 0 0 184 181 = 1008 := by decide

-- 137(5.1), (5.2): $10,000 of dividends and $4,000 of non-taxable gains, a 25% member: $2,500 and $1,000 allocated.
example : allocate 1000000 400000 2500 = (250000, 100000) := by decide
-- 137(7): private for the small business deduction, not for Part IV.
example : privateFor .smallBusinessDeduction = true ∧ privateFor .other = false := by decide

end Canteen.Tests.CreditUnions
