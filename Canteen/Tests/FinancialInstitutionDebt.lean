import Canteen.ITA.S142.FinancialInstitutionDebt

/-!
# Tests: a financial institution's debt obligations, 142.4, 142.5; ITR 9203(2), 9204(5), (6)

Constructed examples.
-/

namespace Canteen.Tests.FinancialInstitutionDebt

open Canteen Canteen.ITA Canteen.ITA.FinancialInstitutionDebt

-- 142.5: trading securities bought for $10,000, worth $11,000, $10,500 and then sold for $12,000: $1,000, −$500 and
-- $1,500 of income, $2,000 in all.
example : markToMarket 1000000 [1100000, 1050000, 1200000] = [100000, -50000, 150000] := by decide

-- 142.4: a bank buys a bond for $95,000 and includes $2,000 of amortized discount: a $97,000 tax basis. It sells for
-- $103,000: a $6,000 gain, $1,000 of it from the issuer's improved credit (the current amount), $5,000 residual.
example : taxBasis 9500000 200000 0 0 = 9700000 := by decide
example : gainOrLoss 10300000 9700000 0 = 600000 ∧ residual 600000 100000 = 500000 := by decide
-- Reg. 9203(2): 1,000 days to maturity, years with 200, 365, 365 and 70 of them: $1,000, $1,825, $1,825, $350.
example : allocate 500000 1000 [200, 365, 365, 70] = [100000, 182500, 182500, 35000] := by decide
-- 142.4(4): $2,000 in the year of sale (the current $1,000 and the year's $1,000), then the rest.
example : recognized 600000 0 100000 false (allocate 500000 1000 [200, 365, 365, 70]) = [200000, 182500, 182500, 35000] := by decide
-- A loss spreads the same way.
example : allocate (-500000) 1000 [200, 365, 365, 70] = [-100000, -182500, -182500, -35000] := by decide
-- A 30-year bond: the period is capped at 20 years, so a full year takes 5% of a $7,305 residual.
example : allocate 730500 10950 [365] = [36500] := by decide
-- Reg. 9204(5): the bank sells the business in the third year: the rest ($2,175) then.
example : accelerate 500000 [100000, 182500, 182500, 35000] 2 = [100000, 182500, 217500] := by decide
-- 142.4(5): sold on the transfer of a business: the whole $6,000 at once.
example : recognized 600000 0 100000 true [] = [600000] := by decide

end Canteen.Tests.FinancialInstitutionDebt
