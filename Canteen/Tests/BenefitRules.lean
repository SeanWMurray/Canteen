import Canteen.ITA.S15.BenefitRules

/-!
# Tests: stock dividends, forgiven debts, sales tax and relatives (15(1.1) to (1.4))

Constructed examples.
-/

namespace Canteen.Tests.BenefitRules

open Canteen Canteen.ITA Canteen.ITA.BenefitRules

-- 15(1.1): a stock dividend of preferred shares worth $100,000 with $1 of paid-up capital, paid to shift value
-- from a specified shareholder: the $99,999 not included under 82(1) is income.
def freeze : StockDividend := { value := 10000000, includedUnder82 := 100, purpose := .judged "J-15" true }
example : freeze.inclusion = 9999900 := by decide
example : ({ freeze with purpose := .judged "J-15" false } : StockDividend).inclusion = 0 := by decide
-- 15(1.2): a $50,000 shareholder loan settled for $10,000: a $40,000 benefit.
example : ({ principal := 5000000, paid := 1000000 } : Forgiveness).forgiven = 4000000 := by decide
-- 15(1.3): a $40,000 car bought for a shareholder, with $5,200 of HST: the cost is $45,200.
example : costWithTax 4000000 520000 = 4520000 := by decide
-- 15(1.4)(c): the corporation pays $8,000 of a shareholder's son's tuition: a benefit to the shareholder.
def tuition : ShareholderBenefit.Facts := { description := "the son's tuition", shareholder := false, value := 800000 }
def son : Relative := { connected := true }
example : ShareholderBenefit.inclusion (son.forShareholder tuition) = 800000 := by decide
-- Except to the extent included in the son's own income (as an employee, say): $3,000 of it.
example : ShareholderBenefit.inclusion ({ son with includedElsewhere := 300000 }.forShareholder tuition) = 500000 := by decide
-- (1.4)(d): an excluded trust; and an arm's length friend: not the shareholder's.
example : ShareholderBenefit.inclusion ({ son with excludedTrust := true }.forShareholder tuition) = 0 := by decide
example : ShareholderBenefit.inclusion (({ connected := false } : Relative).forShareholder tuition) = 0 := by decide

-- 15(9): $2,400 of deemed interest under 80.4 on a shareholder loan is a 15(1) benefit; for an employee, 6(9) instead.
example : ShareholderBenefit.inclusion (from80_4 240000) = 240000 ∧ ShareholderBenefit.inclusion (from80_4 240000 true) = 0 := by decide
-- 15(7): a non-resident corporation's benefit to a Canadian shareholder is still included.
example : ShareholderBenefit.inclusion { tuition with shareholder := true, corporationResident := false } = 800000 := by decide

end Canteen.Tests.BenefitRules
