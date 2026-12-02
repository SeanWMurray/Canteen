import Canteen.ITA.S91.ForeignAccrualPropertyIncome

/-!
# Tests: foreign accrual property income, 95(1), 91, 92(1), 113(1)

A Canadian corporation's wholly-owned foreign subsidiary earns $1,000,000 of interest and a $200,000 taxable capital gain,
with $300,000 of allowable capital losses and $100,000 of its foreign accrual property losses of other years claimed.
Constructed examples.
-/

namespace Canteen.Tests.ForeignAccrualPropertyIncome

open Canteen Canteen.ITA Canteen.ITA.ForeignAccrualPropertyIncome

def sub : Affiliate := { propertyIncome := 100000000, taxableGains := 20000000, allowableCapitalLosses := 30000000, priorLosses := 10000000 }

-- E caps the capital losses at the gains: FAPI $1,200,000 − $200,000 − $100,000.
example : sub.e = 20000000 ∧ sub.fapi = 90000000 := by decide
-- F.1: a $500,000 foreign accrual capital loss of other years against $150,000 of net gains.
example : ({ propertyIncome := 0, taxableGains := 20000000, allowableCapitalLosses := 5000000, priorCapitalLosses := 50000000 } : Affiliate).f1 = 15000000 := by
  decide
-- A.1, G: a $100,000 80(13) amount doubled, less $50,000 of losses, is carried to next year as G.
example : ({ propertyIncome := 0, forgiveness := 10000000, losses := 5000000 } : Affiliate).g = 15000000 := by decide
example : ({ propertyIncome := 0, forgiveness := 10000000, losses := 5000000 } : Affiliate).fapi = 0 := by decide

def owner : Holding := { participatingBp := 10000, foreignAccrualTax := 15000000 }
-- 91(1), (4): $900,000 included; $150,000 of foreign tax × 4 = $600,000 deducted; the share's cost rises by $300,000.
example : inclusion sub owner = 90000000 ∧ foreignTaxDeduction sub owner = 60000000 ∧ adjustedCostBase sub owner = 30000000 := by decide
-- A CCPC's relevant tax factor is 1.9.
example : foreignTaxDeduction sub { owner with generalCorporation := false } = 28500000 := by decide
-- Foreign tax of 25%: nothing left.
example : net sub { owner with foreignAccrualTax := 22500000 } = 0 := by decide
-- A 40% shareholding.
example : inclusion sub { owner with participatingBp := 4000 } = 36000000 := by decide

-- 113(1)(a): a dividend from exempt surplus.
example : ({ exempt := 100000000 } : Dividend).deduction = 100000000 := by decide
-- (b): $750,000 from taxable surplus taxed at 25% abroad ($250,000): wholly deductible.
example : ({ taxable := 75000000, taxableForeignTax := 25000000 } : Dividend).deduction = 75000000 := by decide
-- (b), (c): $100,000 of foreign tax (× 3) and $50,000 withholding (× 4).
def thin : Dividend := { taxable := 75000000, taxableForeignTax := 10000000, taxableWithholding := 5000000 }
example : thin.paraB = 30000000 ∧ thin.paraC = 20000000 ∧ thin.deduction = 50000000 := by decide
-- (a.1): hybrid surplus: half, plus the foreign tax × 3.5 up to the other half.
example : ({ hybrid := 100000000 } : Dividend).deduction = 50000000 := by decide
example : ({ hybrid := 100000000, hybridForeignTax := 20000000 } : Dividend).deduction = 100000000 := by decide
-- 91(5): the taxable surplus dividend out of FAPI already taxed: up to the $300,000 net 92(1) additions.
example : thin.previouslyTaxed 30000000 = 30000000 := by decide

end Canteen.Tests.ForeignAccrualPropertyIncome
