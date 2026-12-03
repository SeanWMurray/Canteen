import Canteen.ITA.S147.EmployerPensionContributions

/-!
# Tests: an employer's registered pension plan contributions, 147.2(1) to (3), (7), (8); ITR 8516

Constructed examples. The taxation year runs from day 0 to day 364.
-/

namespace Canteen.Tests.EmployerPensionContributions

open Canteen Canteen.ITA Canteen.ITA.EmployerPensionContributions

-- A going-concern valuation: $10 million of liabilities, $500,000 of current service cost, $11 million of assets (a
-- 10% surplus, all of which may be disregarded): $500,000 may be recommended.
def valuation : Valuation :=
  { effectiveDay := 0, liabilities := 1000000000, currentServiceCost := 50000000, assets := 1100000000 }
example : valuation.disregarded = 100000000 ∧ valuation.recommendation = 50000000 := by decide

-- $50,000 to a money purchase provision during the year, $200,000 to the defined benefit provision 36 days after the
-- year end, and $30,000 more 136 days after: $250,000 deductible, the last too late.
def contributions : List Contribution :=
  [ { amount := 5000000, day := 100, provision := .moneyPurchase },
    { amount := 20000000, day := 400, provision := .definedBenefit },
    { amount := 3000000, day := 500, provision := .definedBenefit } ]
example : deduction 0 364 contributions (some valuation) = 25000000 := by decide
-- Without a valuation only the money purchase contribution is deductible; one already deducted is not.
example : deduction 0 364 contributions none = 5000000 := by decide
example : deduction 0 364 [{ amount := 5000000, day := 100, provision := .moneyPurchase, deductedEarlier := true }] none
    = 0 := by decide
-- A $700,000 defined benefit contribution is deductible only to the $500,000 recommended.
example : deduction 0 364 [{ amount := 70000000, day := 200, provision := .definedBenefit }] (some valuation)
    = 50000000 := by decide

-- A valuation effective 1,500 days before the contribution is too old.
example : deduction 1400 1764 [{ amount := 20000000, day := 1500, provision := .definedBenefit }] (some valuation)
    = 0 := by decide

-- A surplus of 30% with $500,000 of current service cost: $13 million of assets leaves nothing to recommend.
example : ({ valuation with assets := 1300000000 } : Valuation).recommendation = 0 := by decide

-- Reg. 8516(2): a solvency valuation with $12 million of liabilities on termination and $11 million of assets: $1
-- million, all its assets counted; nothing for a designated plan.
def solvency : Valuation := { basis := .solvency, effectiveDay := 0, liabilities := 1200000000, assets := 1100000000 }
example : solvency.recommendation = 100000000 := by decide
example : deduction 0 364 [{ amount := 100000000, day := 300, provision := .definedBenefit }]
    (some { solvency with designatedPlan := true }) = 0 := by decide

-- 147.2(7): $200,000 paid under a permitted letter of credit counts; one the standards law does not permit does not.
example : deduction 0 364 [{ amount := 20000000, day := 300, provision := .definedBenefit, letterOfCredit := true }]
    (some valuation) = 20000000 := by decide
example : deduction 0 364
    [{ amount := 20000000, day := 300, provision := .definedBenefit, letterOfCredit := true, permitted := false }]
    (some valuation) = 0 := by decide
-- 147.2(8): a predecessor's former employees count for defined benefits, not for a money purchase provision.
example : deduction 0 364
    [{ amount := 20000000, day := 300, provision := .definedBenefit, ownEmployees := false, predecessorEmployees := true }]
    (some valuation) = 20000000 := by decide
example : deduction 0 364
    [{ amount := 20000000, day := 300, provision := .moneyPurchase, ownEmployees := false, predecessorEmployees := true }]
    none = 0 := by decide

end Canteen.Tests.EmployerPensionContributions
