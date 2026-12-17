import Canteen.ITA.S13.CleanEnergyClasses

/-!
# Tests: clean energy generation and conservation equipment (Regulations Schedule II, Classes 43.1 and 43.2)

Constructed examples.
-/

namespace Canteen.Tests.CleanEnergyClasses

open Canteen Canteen.ITA Canteen.ITA.CleanEnergyClasses

-- Rooftop solar panels bought new in 2023: Class 43.2 (50%); in 2025: Class 43.1 (30%). Panels bought used from a
-- homeowner who never claimed them: neither; from a business that had them in Class 43.2 three years earlier, left on
-- the same roof: Class 43.1 in 2025.
example : ({ kind := .solar, acquired := 20230601 } : Equipment).classOf = some "43.2" := by decide
example : ({ kind := .solar, acquired := 20250601 } : Equipment).classOf = some "43.1" := by decide
example : ({ kind := .solar, acquired := 20250601, used := true } : Equipment).classOf = none := by decide
example : ({ kind := .solar, acquired := 20250601, used := true, qualifyingTransfer := true } : Equipment).classOf =
    some "43.1" := by decide
-- Bought in 2023 but already in another taxpayer's Class 43.2: Class 43.1.
example : ({ kind := .solar, acquired := 20230601, used := true, qualifyingTransfer := true, priorClass := true } :
    Equipment).classOf = some "43.1" := by decide
-- Panels installed on a US warehouse: neither.
example : ({ kind := .solar, acquired := 20230601, inCanada := false } : Equipment).classOf = none := by decide

-- A 30 MW run-of-river plant built in 2015: Class 43.2; a 60 MW one: neither. A 20 MW plant bought in 1998, over the
-- 15 MW limit of that time: neither.
example : ({ kind := .hydro, acquired := 20150601, capacity := 30000 } : Equipment).classOf = some "43.2" := by decide
example : ({ kind := .hydro, acquired := 20150601, capacity := 60000 } : Equipment).classOf = none := by decide
example : ({ kind := .hydro, acquired := 19980601, capacity := 20000 } : Equipment).classOf = none := by decide

-- Workplace chargers of 7 kW: neither. Level 2 chargers of 19 kW, 90% dedicated to charging, bought in 2023: Class 43.1
-- (under 90 kW). A 150 kW fast charger in 2023: Class 43.2.
example : ({ kind := .evCharger, acquired := 20230601, chargingShare := 9000, stationPower := 7 } : Equipment).classOf =
    none := by decide
example : ({ kind := .evCharger, acquired := 20230601, chargingShare := 9000, stationPower := 19 } : Equipment).classOf =
    some "43.1" := by decide
example : ({ kind := .evCharger, acquired := 20230601, chargingShare := 9000, stationPower := 150 } : Equipment).classOf =
    some "43.2" := by decide
-- A charger on a panel only 60% dedicated to charging: neither.
example : ({ kind := .evCharger, acquired := 20230601, chargingShare := 6000, stationPower := 150 } : Equipment).classOf =
    none := by decide

-- A grid battery, 85% efficient, charged from the grid, in 2023: Class 43.1; charged from the owner's wind farm: 43.2. A
-- 45% efficient one from the grid: neither.
example : ({ kind := .storage, acquired := 20230601, efficiency := 8500 } : Equipment).classOf = some "43.1" := by decide
example : ({ kind := .storage, acquired := 20230601, cleanSource := true } : Equipment).classOf = some "43.2" := by decide
example : ({ kind := .storage, acquired := 20230601, efficiency := 4500 } : Equipment).classOf = none := by decide

-- A 10 MW wood-waste cogeneration plant: 10% fossil fuel, 2 billion BTU of fossil and 60 billion of wood waste, 6 million
-- kWh and 30 billion BTU of heat exported: 3,412 × 64 billion ≤ 11,000 × 50.5 billion, so Class 43.2 in 2020. With 30%
-- fossil fuel: neither.
def cogen : Equipment :=
  { kind := .cogeneration, acquired := 20200601, capacity := 10000, fossilBtu := 2000000000, wasteBtu := 60000000000,
    kwh := 6000000, heatBtu := 30000000000, fossilShare := 1000 }
example : cogen.classOf = some "43.2" := by decide
example : ({ cogen with fossilShare := 3000 } : Equipment).classOf = none := by decide
-- With almost no heat exported and little power, the heat rate fails: neither.
example : ({ cogen with kwh := 1000000, heatBtu := 0 } : Equipment).classOf = none := by decide
-- A 2 MW plant needs no heat rate test.
example : ({ cogen with capacity := 2000, kwh := 1000000, heatBtu := 0 } : Equipment).classOf = some "43.2" := by decide

-- A reconditioned wind turbine: neither. A new offshore one in Canada's exclusive economic zone, 2025: Class 43.1.
example : ({ kind := .wind, acquired := 20250601, reconditioned := true } : Equipment).classOf = none := by decide
example : ({ kind := .wind, acquired := 20250601 } : Equipment).classOf = some "43.1" := by decide

#guard (explain ({ kind := .solar, acquired := 20230601 } : Equipment)).steps.head!.claim ==
  "The equipment is in Class 43.2."

end Canteen.Tests.CleanEnergyClasses
