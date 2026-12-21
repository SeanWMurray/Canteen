import Canteen.ITA.S127_52.MinimumTaxAdjustments

/-!
# Tests: the minimum tax adjustments

Constructed examples.
-/

namespace Canteen.Tests.MinimumTaxAdjustments

open Canteen Canteen.ITA Canteen.ITA.MinimumTaxAdjustments

-- Noor's rental building earns $30,000 before $45,000 of CCA and interest: for the minimum tax only $30,000 is
-- deductible, and $15,000 is added back.
example : rentalCap 4500000 3000000 0 0 0 = 3000000 := by decide
example : addBack 4500000 (rentalCap 4500000 3000000 0 0 0) = 1500000 := by decide

-- Selling another rental property for a $10,000 taxable gain raises the cap to $40,000; a $5,000 loss on a third
-- rental lowers it to $35,000.
example : rentalCap 4500000 3000000 1000000 0 500000 = 3500000 := by decide

-- A limited partner's $8,000 of interest on money borrowed for the units, against a $3,000 share of income: $3,000.
example : partnershipInterestCap 800000 300000 (covered true false false false) = 300000 := by decide
-- A general partner active in the business keeps all $8,000.
example : partnershipInterestCap 800000 300000 (covered false false false false) = 800000 := by decide

-- $50,000 of flow-through share deductions against $12,000 of resource income: $12,000 allowed.
example : resourceCap 5000000 1200000 0 0 = 1200000 := by decide
-- Interest on the money borrowed to buy the shares has no room left.
example : flowThroughChargesCap 400000 1200000 0 0 1200000 = 0 := by decide

-- A trust deducting $20,000 under 104 that designated $50,000 of gains to beneficiaries under 104(21): $70,000.
example : trustDeduction 2000000 5000000 0 = 7000000 := by decide

example : (explain 4500000 3000000 0 0 0).conclusion = true := by decide
