import Canteen.ITA.S127.PrescribedInvestmentProperty

/-!
# Tests: prescribed buildings, machinery and equipment, and energy property for the investment tax credit,
# Regulation 4600

Constructed examples.
-/

namespace Canteen.Tests.PrescribedInvestmentProperty

open Canteen Canteen.ITA Canteen.ITA.PrescribedInvestmentProperty

-- 4600(1): a Class 1 plant building on leased land is a prescribed building; on land it neither owns nor leases, no.
def plant : Property := { placement := ⟨"1", ""⟩, building := true }
example : plant.prescribedBuilding = true ∧
    ({ plant with onOwnedOrLeasedLand := false } : Property).prescribedBuilding = false := by decide
-- (1)(b): a Class 41.2 mine building that would otherwise be in Class 10(g).
def mine : Property := { placement := ⟨"41.2", ""⟩, butFor := some ⟨"10", "g"⟩, building := true }
example : mine.prescribedBuilding = true := by decide

-- 4600(2)(k): Class 53 manufacturing equipment; (c): Class 8 equipment but not railway rolling stock.
example : ({ placement := ⟨"53", ""⟩ } : Property).machinery = true := by decide
example : ({ placement := ⟨"8", ""⟩, railwayRollingStock := true } : Property).machinery = false := by decide
-- (e), (f): a highway truck in Class 10(a) is not, unless it is a heavy logging truck.
example : ({ placement := ⟨"10", "a"⟩, highwayCarOrTruck := true } : Property).machinery = false := by decide
example : ({ placement := ⟨"10", "a"⟩, highwayCarOrTruck := true, heavyLoggingTruck := true } : Property).machinery
    = true := by decide
-- (m): Class 43.1 because of paragraph (c) is machinery; otherwise, (3): energy property. (3): Class 48.
example : ({ placement := ⟨"43.1", "c"⟩ } : Property).machinery = true := by decide
example : ({ placement := ⟨"43.1", "d"⟩ } : Property).energy = true := by decide
example : ({ placement := ⟨"48", ""⟩ } : Property).energy = true := by decide
-- A Class 50 computer is machinery; Class 12 tools are not prescribed.
example : ({ placement := ⟨"12", ""⟩ } : Property).prescribed = false := by decide

-- The Atlantic credit: $400,000 of new Class 53 equipment for manufacturing in Nova Scotia: $40,000; used, nothing.
example : credit { placement := ⟨"53", ""⟩ } true true true 400000_00 = 40000_00 := by decide
example : credit { placement := ⟨"53", ""⟩ } false true true 400000_00 = 0 := by decide

example : (explain plant).conclusion = true := by decide

end Canteen.Tests.PrescribedInvestmentProperty
