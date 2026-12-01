import Canteen.ITA.S191.PreferredShareTax

/-!
# Tests: the Part VI.1 tax on taxable preferred share dividends (191.1, 191.2, 110(1)(k))

Pubco pays dividends on preferred shares in 2025. Constructed examples.
-/

namespace Canteen.Tests.PreferredShareTax

open Canteen Canteen.ITA Canteen.ITA.PreferredShareTax

-- $800,000 on short-term preferred shares, $1,000,000 on an elected class, $300,000 on a non-elected class; last year's
-- such dividends were $900,000, so the allowance is $500,000: 40% of $300,000, 40% of $1,000,000, 25% of $300,000:
-- $595,000 of tax, and a $2,082,500 deduction.
def pubco : Facts := { yearEnd := 2025, shortTerm := 80000000, elected := 100000000, notElected := 30000000, priorYearDividends := 90000000 }
example : allowance pubco = 50000000 ∧ tax pubco = 59500000 ∧ deduction pubco = 208250000 := by decide
-- Last year's dividends were $1,200,000: the allowance drops to $300,000.
example : allowance { pubco with priorYearDividends := 120000000 } = 30000000 := by decide
-- Associated, with no allocation: no allowance.
example : allowance { pubco with associated := true } = 0 ∧ allowance { pubco with associated := true, allocated := 20000000 } = 20000000 := by decide
-- Within the allowance: no tax.
example : tax { pubco with shortTerm := 20000000, elected := 20000000, notElected := 0 } = 0 := by decide
-- A 182-day year: the allowance is $249,315.06.
example : allowance { pubco with shortYearDays := some 182 } = 24931506 := by decide
-- In 2011, 45% on the short-term preferred shares and 3.2 times for the deduction.
example : shortTermRate 2011 = 4500 ∧ multiplierTenths 2011 = 32 := by decide

end Canteen.Tests.PreferredShareTax
