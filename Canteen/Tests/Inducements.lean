import Canteen.ITA.S12.Inducements

/-!
# Tests: inducements and assistance (12(1)(x)), and the elections (12(2.2), 13(7.4), 53(2.1))

Constructed examples.
-/

namespace Canteen.Tests.Inducements

open Canteen Canteen.ITA Canteen.ITA.Inducements

-- A $50,000 government grant toward $200,000 of equipment: elected against capital cost, $150,000 and nothing included.
def equipment : Facts := { amount := 5000000, target := .depreciable 20000000, elected := 5000000 }
example : inclusion equipment = 0 ∧ reducedCost equipment = 15000000 := by decide
-- No election: $50,000 of income.
example : inclusion { equipment with elected := 0 } = 5000000 := by decide
-- A landlord pays a tenant $30,000 to sign; $20,000 of leasehold improvements: elect $20,000, $10,000 included.
def tenant : Facts := { amount := 3000000, target := .depreciable 2000000, elected := 3000000 }
example : reduction tenant = 2000000 ∧ inclusion tenant = 1000000 ∧ reducedCost tenant = 0 := by decide
-- 12(2.2): a $25,000 wage subsidy against $40,000 of wages: the wages become $15,000.
def wages : Facts := { amount := 2500000, target := .expense 4000000, elected := 2500000 }
example : inclusion wages = 0 ∧ reducedCost wages = 1500000 := by decide
-- 53(2.1): a $100,000 grant toward land costing $300,000: $200,000; $40,000 later repaid adds back.
def land : Facts := { amount := 10000000, target := .property 30000000, elected := 10000000 }
example : reducedCost land = 20000000 ∧ reducedCost { land with repaid := 4000000 } = 24000000 := by decide
-- The equipment was sold before the year: no election; all included.
example : inclusion { equipment with target := .depreciable 20000000 true true } = 5000000 := by decide
-- A payment for a share of the business (excluded by (viii)): not included.
example : inclusion { equipment with elected := 0, excluded := 5000000 } = 0 := by decide
-- Not an inducement or assistance at all (judged): nothing.
example : inclusion { equipment with qualifies := .judged "J-12-1-x" false } = 0 := by decide

end Canteen.Tests.Inducements
