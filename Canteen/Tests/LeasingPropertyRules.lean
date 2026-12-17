import Canteen.ITA.S13.LeasingPropertyRules

/-!
# Tests: leasing property, computer tax shelter property, patents paid for by use and railway sidings, ITR 1100(8),
# (9), (9.1), (17) to (20.2)

Constructed examples.
-/

namespace Canteen.Tests.LeasingPropertyRules

open Canteen Canteen.ITA Canteen.ITA.LeasingPropertyRules

/-! ## Rent, 1100(17.2), (17.3) -/

-- A storage business: $30,000 for the use of units and $10,000 from selling boxes.
def storage : Revenue := { occupancy := 3000000, other := 1000000 }
-- Held by a passive individual investor, occupancy revenue is rent, and the units earn principally rent.
example : rentRevenue (.individual false) storage = 3000000 := by decide
example : principallyRent (.individual false) storage = true := by decide
-- Run by an owner personally active in it, or by a corporation in its business: not rent.
example : principallyRent (.individual true) storage = false := by decide
example : principallyRent (.corporation true) storage = false := by decide
-- A partnership with exactly 2/3 to active individuals and corporations is outside (17.2); just under, it is not.
example : (Holder.partnership true 6667).exempt = true := by decide
example : (Holder.partnership true 6666).exempt = false := by decide
-- An equipment lessor: $80,000 of lease revenue and $20,000 of service fees, principally rent.
example : principallyRent (.corporation true) { rent := 8000000, other := 2000000 } = true := by decide
-- Half and half is not "principally".
example : principallyRent (.corporation true) { rent := 5000000, other := 5000000 } = false := by decide

/-! ## Leasing property, 1100(17) to (20) -/

def crane : Asset := { rentUse := true }
example : leasing crane = true := by decide
example : leasing { crane with rental := true } = false := by decide
example : leasing { crane with class10wOr12n := true } = false := by decide
-- Leased to a dealer who undertakes to sell the lessor's goods.
example : leasing { crane with dealerLease := true } = false := by decide
-- Committed to in 1975, or received from a parent for whom it was grandfathered, or a replacement of such property.
example : leasing { crane with grandfathered := true } = false := by decide
example : leasing { crane with fromExcludedTransferor := true } = false := by decide
example : leasing { crane with replacesExcluded := true } = false := by decide
-- Not used for rent.
example : leasing { crane with rentUse := false } = false := by decide

/-! ## Computer tax shelter property, 1100(20.1), (20.2) -/

example : computerShelter true "12" true false = true := by decide
example : computerShelter false "50" false true = true := by decide
example : computerShelter false "50" false false = false := by decide
example : computerShelter false "8" true true = false := by decide
-- As computer tax shelter property, the servers are not leasing property.
example : leasing { crane with computerShelter := computerShelter false "50" true false } = false := by decide
-- $50,000 otherwise allowed; the business earned $10,000, a partnership share $5,000, and another lost $3,000.
example : shelterAllowed 5000000 [1000000, 500000] [300000] = 1200000 := by decide
example : shelterAllowed 500000 [1000000] [] = 500000 := by decide
example : shelterAllowed 5000000 [100000] [300000] = 0 := by decide

/-! ## Patents, 1100(9), (9.1) -/

-- A Class 14 patent: $2,000 of royalties by use this year, and a $36,500 fixed price over ten years (3,650 days).
example : class14Patent 200000 3650000 365 3650 10000000 = 565000 := by decide
-- Capped at the class's undepreciated capital cost.
example : class14Patent 200000 3650000 365 3650 400000 = 400000 := by decide
-- A Class 44 patent: $1,000 by use, and 25% of the $8,000 without the use-based costs.
example : class44Patent 100000 800000 1000000 = 300000 := by decide

/-! ## Railway sidings, 1100(8) -/

-- A quarry paid $50,000 for a siding; $10,000 deducted before: 4% of $40,000.
example : siding false 5000000 1000000 = 160000 := by decide
example : siding true 5000000 1000000 = 0 := by decide

example : (explain crane).conclusion = true := by decide

end Canteen.Tests.LeasingPropertyRules
