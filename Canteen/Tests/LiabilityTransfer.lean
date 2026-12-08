import Canteen.ITA.S191.LiabilityTransfer

/-!
# Tests: transferring Part VI.1 tax, 191.3

Constructed examples.
-/

namespace Canteen.Tests.LiabilityTransfer

open Canteen Canteen.ITA Canteen.ITA.LiabilityTransfer

-- A holding company owes $100,000 of Part VI.1 tax on taxable preferred share dividends but has no taxable income to
-- use the 110(1)(k) deduction; its profitable sister company takes on $80,000 and deducts 3.5 times it, $280,000.
def deal : Facts := { transferorTax := 100000_00, specified := 80000_00 }
example : transferred deal = 80000_00 ∧ transferorTaxAfter deal = 20000_00 := by decide
example : transfereeDeduction deal = 280000_00 := by decide
-- Specifying more than the tax moves only the tax.
example : transferred { deal with specified := 150000_00 } = 100000_00 := by decide
-- Filed late, without the resolutions, or later amended: deemed not filed.
example : transferred { deal with onTime := false } = 0 := by decide
example : transferred { deal with formAndResolutions := false } = 0 := by decide
example : transferred { deal with amended := true } = 0 := by decide
-- An unrelated profitable company acquired mainly to use the deduction: the tax specified is nil.
example : transferred { deal with purpose := true } = 0 := by decide

-- The holding company pays its sister $70,000 in marketable securities (cost $50,000) for the agreement: a $20,000 gain
-- for it, a $70,000 cost for the sister, and nothing in the sister's income.
example : considerationGain { deal with consideration := some (70000_00, 50000_00) } = 20000_00 ∧
    considerationCost { deal with consideration := some (70000_00, 50000_00) } = 70000_00 := by decide

-- (6): the sister's own Part VI.1 liability is $130,000 ($50,000 of its own plus the $80,000). Its $50,000 payment
-- does not reduce what the holding company owes ($80,000); a further $30,000 does, to $50,000.
example : transferorOwing deal 130000_00 0 50000_00 = 80000_00 := by decide
example : transferorOwing deal 130000_00 0 80000_00 = 50000_00 := by decide
-- The holding company's own $30,000 payment discharges both.
example : transferorOwing deal 130000_00 30000_00 0 = 50000_00 := by decide

example : (explain deal).conclusion = true := by decide

end Canteen.Tests.LiabilityTransfer
