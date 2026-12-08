import Canteen.ITA.S68.ConsiderationAllocation

/-!
# Tests: section 68

Constructed examples.
-/

namespace Canteen.Tests.ConsiderationAllocation

open Canteen Canteen.ITA Canteen.ITA.ConsiderationAllocation

-- A business sold for $900,000. Values: land $300,000, building $400,000, goodwill $250,000, a non-compete covenant
-- $50,000 ($1,000,000 in all). The price splits by value: building $360,000, goodwill $225,000, covenant $45,000, land
-- $270,000.
def values : Parts := { land := 300000_00, building := 400000_00, otherProperty := 250000_00, covenant := 50000_00 }
example : allocate 900000_00 values =
    { land := 270000_00, building := 360000_00, otherProperty := 225000_00, covenant := 45000_00 } := by decide

-- The contract puts only $200,000 on the building (to limit the vendor's recapture) and $430,000 on land: section 68
-- moves $160,000 back to the building, for the vendor's proceeds and the purchaser's capital cost alike.
def contract : Parts := { land := 430000_00, building := 200000_00, otherProperty := 225000_00, covenant := 45000_00 }
example : buildingShift 900000_00 values contract = -160000_00 := by decide
example : (vendorProceeds 900000_00 values).2.1 = 360000_00 ∧ (purchaserCost 900000_00 values).2.1 = 360000_00 := by
  decide
example : (explain 900000_00 values contract).conclusion = true := by decide

-- A covenant protected by 56.4(5) is given no value: the price falls on the property.
example : (allocate 900000_00 { values with covenant := 0 }).covenant = 0 := by decide

-- Rounding: $100 for three equal things; the land takes the extra cent.
example : allocate 100_00 { land := 1, building := 1, services := 1 } =
    { land := 33_34, building := 33_33, services := 33_33 } := by decide

-- No values given: the whole price is for the land.
example : (allocate 5000_00 {}).land = 5000_00 := by decide

end Canteen.Tests.ConsiderationAllocation
