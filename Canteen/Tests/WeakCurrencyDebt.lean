import Canteen.ITA.S20_3.WeakCurrencyDebt

/-!
# Tests: weak currency debt, 20.3

Constructed examples.
-/

namespace Canteen.Tests.WeakCurrencyDebt

open Canteen Canteen.ITA Canteen.ITA.WeakCurrencyDebt

-- A Canadian company borrows $1,000,000 worth of a high-interest currency at 30%, converts it to Canadian dollars and
-- uses it in its business, when a Canadian-dollar loan on the same terms would bear 5%.
def loan : Debt :=
  { finalCurrencyUse := true, seriesAmount := 100000000, rateBp := 3000, finalRateBp := 500, borrowed := 100000000 }
example : loan.weak = true := by decide
-- (2)(a): $300,000 of interest; only the $50,000 a Canadian-dollar loan would bear is deductible.
def year1 : Period := { interest := 30000000, equivalent := 5000000 }
example : deduction loan year1 = 5000000 ∧ denied loan year1 = 25000000 := by decide
-- (2)(b), (c): the currency falls and the loan is repaid with $750,000; the $250,000 of denied interest counts as paid
-- to settle it, so there is no foreign exchange gain.
example : fxGain loan [year1] 75000000 = 0 := by decide
-- Repaid with $600,000: a $150,000 gain, business income.
example : fxGain loan [year1] 60000000 = 15000000 := by decide
-- (3): a $20,000 gain on a designated hedge reduces the interest.
example : ({ year1 with hedge := 2000000 } : Period).hedged = 28000000 := by decide
-- A spread of 1.5 points, a $400,000 series, or a bank: all of the interest is deductible.
example : deduction { loan with rateBp := 650 } year1 = 30000000 ∧
    deduction { loan with seriesAmount := 40000000 } year1 = 30000000 ∧
    deduction { loan with financialInstitution := true } year1 = 30000000 := by decide
-- Borrowed to invest in the same currency: not a weak currency debt.
example : ({ loan with finalCurrencyUse := false } : Debt).weak = false := by decide

example : (explain loan year1).conclusion = true := by decide

end Canteen.Tests.WeakCurrencyDebt
