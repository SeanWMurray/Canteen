import Canteen.ITA.S142.ConvertibleObligations

/-!
# Tests: convertible and amended specified debt obligations (Regulation 9103)

Constructed examples.
-/

namespace Canteen.Tests.ConvertibleObligations

open Canteen Canteen.ITA Canteen.ITA.ConvertibleObligations

-- A bank buys a $1,000,000 convertible debenture for $1,000,000; $40,000 (4%) of the price is for the conversion
-- right: disregarded, cost stays $1,000,000.
example : costFor9102 100000000 4000000 = 100000000 := by decide
example : disregarded 100000000 4000000 = true := by decide
-- $50,000 (exactly 5%): deducted, cost $950,000, and the $50,000 discount is accrued as return.
example : costFor9102 100000000 5000000 = 95000000 := by decide
example : disregarded 100000000 5000000 = false := by decide
-- $120,000 (12%): cost $880,000.
example : costFor9102 100000000 12000000 = 88000000 := by decide

-- An amendment: cost $950,000; $60,000 accrued and $40,000 of interest received before; the remaining payments become
-- $30,000 and $1,000,000. Balance $970,000; remaining return $60,000; total $120,000 = $1,070,000 − $950,000.
example : balanceAt 95000000 6000000 4000000 = 97000000 := by decide
example : remainingReturn 97000000 [3000000, 100000000] = 6000000 := by decide
example : DebtAccrual.totalReturn 95000000 [4000000, 3000000, 100000000] = 12000000 := by decide
-- An amendment cutting the principal to $900,000: the remaining return is negative.
example : remainingReturn 97000000 [3000000, 90000000] = -4000000 := by decide

-- A trust company becomes a financial institution: $8,000 of the year's accrued return was already included last
-- year; $3,000 is left. Interest of $12,000 for earlier periods, never otherwise included, of which $5,000 of the
-- purchase price was attributable: $7,000 is added.
example : initialYearReturn 1100000 800000 = 300000 := by decide
example : preInitialInterest 1200000 500000 = 700000 := by decide

#guard (explain 100000000 5000000).conclusion
#guard !(explain 100000000 4000000).conclusion

end Canteen.Tests.ConvertibleObligations
