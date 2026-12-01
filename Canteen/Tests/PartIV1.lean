import Canteen.ITA.S187.PartIV1

/-!
# Tests: Part IV.1 (187.2, 187.3) and the tax on personal services business income (123.5)

Constructed examples.
-/

namespace Canteen.Tests.PartIV1

open Canteen Canteen.ITA Canteen.ITA.PartIV1

-- Holdco receives a $100,000 dividend on Pubco's taxable preferred shares, deducted under 112: $10,000 of Part IV.1 tax.
def pref : Received := { amount := 10000000, deductible := 10000000 }
example : pref.tax = 1000000 := by decide
-- Pubco elected under 191.2 for the class: none (Pubco pays 40% instead of 25%).
example : ({ pref with payerElected := true } : Received).tax = 0 := by decide
-- An excepted dividend (Holdco has a substantial interest in the payer): none.
example : ({ pref with excepted := true } : Received).tax = 0 := by decide
-- Two dividends, one elected: $10,000.
example : tax [pref, { pref with payerElected := true }] = 1000000 := by decide
-- 187.3: a restricted financial institution's $50,000 of deductible dividends on taxable RFI shares acquired in 1990: $5,000.
example : rfiTax 5000000 true = 500000 := by decide
-- 123.5: $200,000 of personal services business income: $10,000 more Part I tax.
example : psbTax 20000000 = 1000000 := by decide

end Canteen.Tests.PartIV1
