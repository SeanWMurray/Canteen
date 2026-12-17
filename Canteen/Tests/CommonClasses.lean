import Canteen.ITA.S13.CommonClasses

/-!
# Tests: which Schedule II class common business property is in

Constructed examples.
-/

namespace Canteen.Tests.CommonClasses

open Canteen Canteen.ITA Canteen.ITA.CommonClasses

-- An office building bought in 2025: Class 1, 4%. The same building bought in 1985: Class 3, 5%.
example : classOf { kind := .building, acquired := 20250615 } = some "1" := by decide
example : classOf { kind := .building, acquired := 19850615 } = some "3" := by decide
example : rate { kind := .building, acquired := 20250615 } = some 40 := by decide
-- A steel-clad farm machine shed with no footings: Class 6; the same shed with a concrete foundation, not used in
-- farming or fishing: Class 1.
example : classOf { kind := .lightBuilding, acquired := 20250615, farmOrNoFooting := true } = some "6" := by decide
example : classOf { kind := .lightBuilding, acquired := 20250615 } = some "1" := by decide
-- The paved parking lot beside it: Class 17, 8%. A fence: Class 6, 10%.
example : classOf { kind := .pavement, acquired := 20250615 } = some "17" := by decide
example : rate { kind := .fence, acquired := 20250615 } = some 100 := by decide

-- A $45,000 pickup that is not a passenger vehicle: Class 10. A $50,000 car bought in 2025 with 13% HST: over $38,000
-- plus tax ($42,940), so Class 10.1. A $40,000 car: Class 10.
example : classOf { kind := .motorVehicle, acquired := 20250615, cost := 4500000 } = some "10" := by decide
example : classOf { kind := .motorVehicle, acquired := 20250615, cost := 5000000, passenger := true, taxBp := 1300 } =
    some "10.1" := by decide
example : classOf { kind := .motorVehicle, acquired := 20250615, cost := 4000000, passenger := true, taxBp := 1300 } =
    some "10" := by decide
-- A $70,000 electric car: Class 54, whatever it cost. An electric taxi: Class 55; a diesel one: Class 16.
example : classOf { kind := .motorVehicle, acquired := 20250615, cost := 7000000, passenger := true,
                    zeroEmission := true } = some "54" := by decide
example : classOf { kind := .motorVehicle, acquired := 20250615, zeroEmission := true, class16Use := true } = some "55" :=
  by decide
example : classOf { kind := .motorVehicle, acquired := 20250615, class16Use := true } = some "16" := by decide
-- An electric forklift in 2025, accelerated investment incentive property: Class 56. A propane forklift: Class 10, but
-- in a factory, Class 53; bought in 2026 for the factory, back to Class 10 (Class 43 reads Class 29 without (b)(iii)).
example : classOf { kind := .offRoadEquipment, acquired := 20250615, zeroEmission := true, incentive := true } = some "56" :=
  by decide
example : classOf { kind := .offRoadEquipment, acquired := 20250615, liftTruck := true } = some "10" := by decide
example : classOf { kind := .offRoadEquipment, acquired := 20250615, liftTruck := true, manufacturing := true } =
    some "53" := by decide
example : classOf { kind := .offRoadEquipment, acquired := 20260615, liftTruck := true, manufacturing := true } =
    some "10" := by decide

-- A laptop: Class 50 (55%) after March 18, 2007, Class 45 in 2005, Class 10 in 2003; a new one used in Canada in 2010:
-- Class 52 (100%). A factory's process control computer: Class 8, or Class 53 if bought in 2020 for manufacturing.
example : classOf { kind := .computer, acquired := 20250615 } = some "50" := by decide
example : classOf { kind := .computer, acquired := 20050615 } = some "45" := by decide
example : classOf { kind := .computer, acquired := 20030615 } = some "10" := by decide
example : classOf { kind := .computer, acquired := 20100615, newInCanada := true } = some "52" := by decide
example : classOf { kind := .computer, acquired := 20200615, controlEquipment := true } = some "8" := by decide
example : classOf { kind := .computer, acquired := 20200615, controlEquipment := true, manufacturing := true } =
    some "53" := by decide
-- A general-purpose computer used in the factory stays in Class 50 (Class 53 reads Class 29 without (b)(vi)).
example : classOf { kind := .computer, acquired := 20200615, manufacturing := true } = some "50" := by decide

-- A $300 drill: Class 12 (100%). A $600 drill: Class 8. A $300 two-way radio, an electronic communication device usable
-- for more than measuring, locating and calculating: not a Class 12 tool, so Class 8 (radiocommunication equipment).
example : classOf { kind := .smallTool, acquired := 20250615, cost := 30000 } = some "12" := by decide
example : classOf { kind := .smallTool, acquired := 20250615, cost := 60000 } = some "8" := by decide
example : classOf { kind := .smallTool, acquired := 20250615, cost := 30000, multiUseDevice := true } = some "8" := by
  decide
-- Accounting software: Class 12. Restaurant tableware and uniforms: Class 12.
example : classOf { kind := .applicationSoftware, acquired := 20250615 } = some "12" := by decide
example : classOf { kind := .smallwares, acquired := 20250615 } = some "12" := by decide

-- Office furniture: Class 8, 20%. A stamping press bought in 2020 for the factory: Class 53, 50%; in 2010, Class 29;
-- in 2000, Class 43; in 1990, Class 39; in 2026, Class 43.
example : rate { kind := .equipment, acquired := 20250615 } = some 200 := by decide
example : classOf { kind := .equipment, acquired := 20200615, manufacturing := true } = some "53" := by decide
example : classOf { kind := .equipment, acquired := 20100615, manufacturing := true } = some "29" := by decide
example : classOf { kind := .equipment, acquired := 20000615, manufacturing := true } = some "43" := by decide
example : classOf { kind := .equipment, acquired := 19900615, manufacturing := true } = some "39" := by decide
example : classOf { kind := .equipment, acquired := 20260615, manufacturing := true } = some "43" := by decide

-- Leasehold improvements: Class 13. A patent: Class 44. A 10-year franchise: Class 14. Goodwill: Class 14.1, 5%.
-- Land: no class.
example : classOf { kind := .leasehold, acquired := 20250615 } = some "13" := by decide
example : classOf { kind := .patent, acquired := 20250615 } = some "44" := by decide
example : classOf { kind := .limitedLicence, acquired := 20250615 } = some "14" := by decide
example : rate { kind := .goodwill, acquired := 20250615 } = some 50 := by decide
example : classOf { kind := .land, acquired := 20250615 } = none := by decide

#guard (explain { kind := .equipment, acquired := 20200615, manufacturing := true }).steps.head!.claim ==
  "The property is in Class 53, at 50.0%."
#guard (explain { kind := .land, acquired := 20250615 }).conclusion == false

end Canteen.Tests.CommonClasses
