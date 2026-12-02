import Canteen.ITA.S125_1.ManufacturingProcessing

/-!
# Tests: the manufacturing and processing profits deduction, 125.1 and Regulations 5200 to 5202

A manufacturer with $1,000,000 of adjusted business income and taxable income, $2,000,000 of manufacturing equipment
and $50,000 of rents (85% of it used directly in production), and $600,000 of labour (half of it on the factory
floor). Constructed examples.
-/

namespace Canteen.Tests.ManufacturingProcessing

open Canteen Canteen.ITA Canteen.ITA.ManufacturingProcessing

def plant : Facts := { adjustedBusinessIncome := 100000000, grossCapital := 200000000, rentalCost := 5000000, qualifiedCapital := 17000000, labour := 60000000, qualifiedLabour := 30000000, grossRevenue := 500000000, manufacturingRevenue := 400000000, taxableIncome := 100000000 }

-- 5202: C = 10% of $2,000,000 + $50,000; MC = 100/85 of $170,000 = $200,000; ML = 100/75 of $300,000 = $400,000.
example : costOfCapital plant = 25000000 ∧ mpCapital plant = 20000000 ∧ mpLabour plant = 40000000 := by decide
-- 5200: $1,000,000 × $600,000 ÷ $850,000.
example : profits plant = 70588235 := by decide
-- 125.1(1): 13% of it.
example : base plant = 70588235 ∧ deduction plant = 9176470 := by decide
-- As a CCPC with a $500,000 small business amount, only the excess.
example : deduction { plant with ccpc := true, smallBusinessAmount := 50000000 } = 2676470 := by decide
-- (b)(ii): $100,000 of foreign business credits, times 4, comes off taxable income.
example : paraB { plant with foreignBusinessCredit := 10000000 } = 60000000 := by decide
example : base { plant with foreignBusinessCredit := 10000000 } = 60000000 := by decide
-- 5201: a small manufacturer takes all its adjusted business income.
example : profits { plant with adjustedBusinessIncome := 15000000, smallManufacturerActivities := true, groupActiveIncome := 15000000 } = 15000000 := by decide
example : profits { plant with smallManufacturerActivities := true, groupActiveIncome := 20000001 } = 70588235 := by decide
-- 125.1(3)(l): under 10% of revenue from manufacturing, none.
example : profits { plant with manufacturingRevenue := 49999999 } = 0 := by decide

-- 123.4(1): taking the base out of full rate taxable income leaves the 15% rate.
def rates : CorporateRates.Facts := { taxableIncome := 100000000, ccpc := false }
example : CorporateRates.tax rates = 15000000 ∧ CorporateRates.tax (toRates plant rates) = 15000000 := by decide
example : CorporateRates.fullRateTaxableIncome (toRates plant rates) = 29411765 := by decide

end Canteen.Tests.ManufacturingProcessing
