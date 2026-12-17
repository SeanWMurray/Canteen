import Canteen.ITA.Reg5900.GroupTaxation

/-!
# Tests: foreign consolidated returns and group loss relief (Regulation 5907(1.1), (1.2))

Constructed examples.
-/

namespace Canteen.Tests.GroupTaxation

open Canteen Canteen.ITA Canteen.ITA.GroupTaxation

-- A US consolidated group: US Holdco (primary) and two subsidiaries. Sub A, earning taxable (FAPI-type) income, would
-- have paid $210,000 alone and reimburses Holdco $150,000. Sub B's $400,000 active loss in the US (a treaty country,
-- so exempt surplus) saves the group $84,000; Holdco pays Sub B $84,000 for it.
def subA : Member := { standaloneTax := 21000000, paidForTax := 15000000 }
def subB : Member := { lossSaving := 8400000, lossCategory := .exempt, paidForLoss := 8400000 }
-- Holdco: taxable surplus down $60,000 (the unreimbursed tax), its underlying foreign tax up $60,000.
example : net .taxable (primaryAdjustments subA) = -6000000 := by decide
example : ((primaryAdjustments subA).map (·.underlyingTax)).sum = 6000000 := by decide
-- Sub B's loss, paid for in full: Holdco's exempt surplus unchanged; Sub B is deemed refunded $84,000.
example : net .exempt (primaryAdjustments subB) = 0 := by decide
example : memberRefund subB = 8400000 := by decide
-- Had Holdco not paid for the loss, its exempt surplus would be up $84,000 (no underlying tax for exempt surplus).
example : net .exempt (primaryAdjustments { subB with paidForLoss := 0 }) = 8400000 := by decide
example : ((primaryAdjustments { subB with paidForLoss := 0 }).map (·.underlyingTax)).sum = 0 := by decide
-- Sub A fully reimbursing: nothing left on Holdco.
example : net .taxable (primaryAdjustments { subA with paidForTax := 21000000 }) = 0 := by decide

-- UK group relief: Opco deducts its sister's £-equivalent $500,000 loss, saving $125,000 of tax on taxable earnings, and
-- pays $100,000 for it: Opco's taxable surplus up $25,000, its underlying foreign tax down $25,000; the sister is
-- refunded $100,000.
def sister : Member := { lossSaving := 12500000, paidForLoss := 10000000 }
example : net .taxable (reliefAdjustments sister) = 2500000 := by decide
example : ((reliefAdjustments sister).map (·.underlyingTax)).sum = -2500000 := by decide
example : memberRefund sister = 10000000 := by decide

#guard (explain [subA, subB]).conclusion

end Canteen.Tests.GroupTaxation
