import Canteen.ITA.S18.LandAndSoftCosts

/-!
# Tests: carrying costs of land and soft costs, 18(2) to (3.3); 10(1.1); 53(1)(h)

Constructed examples.
-/

namespace Canteen.Tests.LandAndSoftCosts

open Canteen Canteen.ITA Canteen.ITA.LandAndSoftCosts

-- 18(3): vacant land is land; a building, the land under it and its yard are not, unless used for paid parking.
example : Site.vacant.isLand false = true ∧ Site.subjacent.isLand false = false ∧ Site.yard.isLand true = true := by
  decide

-- 18(2): a developer holds vacant land for development: $80,000 of interest and $20,000 of property tax; $30,000 of
-- parking revenue with $5,000 of other expenses. Without a base level deduction, $25,000 is deductible; $75,000 goes
-- to the land's (inventory) cost.
def lot : Land :=
  { interest := 8000000, propertyTax := 2000000, grossRevenue := 3000000, otherDeductions := 500000, inventory := true }
example : lot.deduction 0 = 2500000 ∧ lot.capitalized 0 = 7500000 := by decide
-- With a $50,000 base level deduction: $75,000 deductible, $25,000 capitalized.
example : lot.deduction 5000000 = 7500000 ∧ lot.capitalized 5000000 = 2500000 := by decide
-- A large base: never more than the costs.
example : lot.deduction 50000000 = 10000000 ∧ lot.capitalized 50000000 = 0 := by decide
-- Land used as a factory site, or a parking lot held for income: fully deductible.
example : ({ lot with usedInBusiness := true } : Land).capitalized 0 = 0 ∧
    ({ lot with heldForIncome := true } : Land).deduction 0 = 10000000 := by decide
-- Expenses above the revenue: nothing from (e).
example : ({ lot with otherDeductions := 4000000 } : Land).deduction 0 = 0 := by decide

-- 18(2.2): a real estate corporation at a 5% prescribed rate: $50,000; not in that business: none.
example : baseLevel true false 0 500 365 = 5000000 ∧ baseLevel false false 0 500 365 = 0 := by decide
-- 18(2.3): associated, allocated $400,000: $20,000; without an agreement: none; an allocation over $1 million is
-- capped.
example : baseLevel true true 40000000 500 365 = 2000000 ∧ baseLevel true true 0 500 365 = 0 ∧
    baseLevel true true 150000000 500 365 = 5000000 := by decide
-- 18(2.5)(b): a 146-day year: 146/365 of $50,000; a 360-day year (51 weeks or more): the full amount.
example : baseLevel true false 0 500 146 = 2000000 ∧ baseLevel true false 0 500 360 = 5000000 := by decide
-- The group's allocations.
example : allocationValid [40000000, 60000000] = true ∧ allocationValid [40000000, 70000000] = false := by decide

-- 18(3.1), (3.3): construction finishes October 31, 2026, but all or substantially all of the building is in use from
-- September 1: the period ends September 1.
def build : Construction := { actualCompletion := 20261031, substantiallyUsed := 20260901 }
example : build.completion = 20260901 := by decide
-- Interest of $120,000 and property tax on the land under it of $15,000 during construction, $30,000 of interest
-- after, and $40,000 of capital cost allowance on equipment: $135,000 is added to the building; $70,000 deductible.
def outlays : List Outlay :=
  [ { amount := 12000000, day := 20260630 }, { amount := 1500000, day := 20260815 },
    { amount := 3000000, day := 20261015 }, { amount := 4000000, day := 20260630, excepted := true } ]
example : addedToBuilding outlays build = 13500000 ∧ deductibleOutlays outlays build = 7000000 := by decide
-- An expense unrelated to the construction or the land (an unrelated business's rent): deductible.
example : ({ amount := 500000, day := 20260630, related := false } : Outlay).capitalized build = 0 := by decide

example : (explain lot 0).conclusion = true := by decide

end Canteen.Tests.LandAndSoftCosts
