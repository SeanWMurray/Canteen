import Canteen.ITA.S142.DebtAccrualAdjustments

/-!
# Tests: convertible and amended obligations, the first year, and foreign exchange, ITR 9103, 9104

Constructed examples.
-/

namespace Canteen.Tests.DebtAccrualAdjustments

open Canteen Canteen.ITA Canteen.ITA.DebtAccrualAdjustments

/-! ## 9103(1) -/

-- A $100,000 convertible debenture; $8,000 of the price is for the conversion right: the cost is $92,000.
example : adjustedCost 10000000 800000 = 9200000 := by decide
-- $4,999.99 is under 5%: disregarded, the cost stays $100,000; exactly $5,000 is 5%.
example : adjustedCost 10000000 499999 = 10000000 := by decide
example : adjustedCost 10000000 500000 = 9500000 := by decide

/-! ## 9103(3) -/

-- A $1,000 note at 10% a year with $100 coupons and $1,100 at the end of year 3; amended after year 1 to pay $50
-- coupons at 5%: year 1 accrues $100, then $50 a year.
example : amended 1 10 100000 [10000] 1 20 [5000, 105000] = [10000, 5000, 5000] := by decide
-- Unamended: $100 a year.
example : DebtAccrual.levelYield 1 10 100000 [10000, 10000, 110000] = [10000, 10000, 10000] := by decide

/-! ## 9103(4), (5) -/

-- $1,500 of discount was already included before 142.3(1) applied: the first year's $1,000 and $500 of the second
-- year's $1,000 are not included again.
example : excludePrior 150000 [100000, 100000, 100000] = [0, 50000, 100000] := by decide
-- Nothing included before: nothing changes.
example : excludePrior 0 [100000, 100000] = [100000, 100000] := by decide
-- (b): $3,000 of interest for earlier periods, received now and otherwise never taxed; $1,000 of the price was paid
-- for it: $2,000 more accrued return.
example : preInitialInterest 300000 100000 = 200000 := by decide
-- More cost than interest: nothing.
example : preInitialInterest 100000 300000 = 0 := by decide
example : prepaid true 50000 = 50000 ∧ prepaid false 50000 = 0 := by decide

/-! ## 9104 -/

-- US$1,000,000 bought at par when the dollar was 1.3500: C$1,350,000. At year end it is 1.3700: a $20,000
-- adjustment, included.
def year1 : Holding := ⟨100000000, 13700, 135000000⟩
example : year1.adjustment = 2000000 := by decide
example : included 0 0 year1.adjustment = 2000000 := by decide
-- The next year the dollar is 1.3600 and the Canadian basis is C$1,370,000: −$10,000, deducted.
def year2 : Holding := ⟨100000000, 13600, 137000000⟩
example : year2.adjustment = -1000000 := by decide
example : deducted 0 year2.adjustment = 1000000 ∧ included 0 0 year2.adjustment = 0 := by decide
-- 9104(2): sold mid-year when the dollar is 1.3650: −$5,000, computed then.
example : (Holding.mk 100000000 13650 137000000).adjustment = -500000 := by decide

/-! ## 9101 -/

-- $40,000 accrued, a $2,000 accrual adjustment and a −$10,000 exchange adjustment: $42,000 in, $10,000 out.
example : included 4000000 200000 (-1000000) = 4200000 ∧ deducted 200000 (-1000000) = 1000000 := by decide

end Canteen.Tests.DebtAccrualAdjustments
