import Canteen.ITA.S13.CleanEnergyCompliance

/-!
# Tests: clean energy equipment transfers, shutdowns and environmental compliance (Regulations 1102(21), (22),
# 1104(14) to (17))

Constructed examples.
-/

namespace Canteen.Tests.CleanEnergyCompliance

open Canteen Canteen.ITA Canteen.ITA.CleanEnergyClasses Canteen.ITA.CleanEnergyCompliance

-- A 10 MW wood-waste cogeneration plant acquired in 2026. Normally 20% fossil fuel and a good heat rate: Class 43.1.
def plant : Equipment :=
  { kind := .cogeneration, acquired := 20260301, capacity := 10000, fossilBtu := 100, wasteBtu := 400, kwh := 1,
    heatBtu := 0, fossilShare := 2000 }
example : plant.classOf = some "43.1" := by decide
-- The year its wood-waste supplier's mill burns down, it runs 60% on natural gas: out of the class.
def gasYear : Equipment := { plant with fossilShare := 6000 }
example : gasYear.classOf = none := by decide
-- The fire was beyond its control, the plant had qualified before, and it is finding a new supplier: deemed to qualify.
example : classWith gasYear (some {}) false = some "43.1" := by decide
-- No reasonable efforts, or a cause within its control: no relief.
example : classWith gasYear (some { reasonableEfforts := false }) false = none := by decide
example : classWith gasYear (some { beyondControl := false }) false = none := by decide
-- The steam host's plant (another person's property) shuts down: relief only if 1104(15)'s conditions are met.
example : classWith gasYear (some { cause := .otherProperty true }) false = some "43.1" := by decide
example : classWith gasYear (some { cause := .otherProperty false }) false = none := by decide
-- A wind farm is never relieved this way (its test is not an operating test).
example : relieved .wind = false := by decide
-- Substantial non-compliance with a provincial environmental permit when it becomes available for use: neither class.
example : classWith plant none true = none := by decide
example : classWith plant none false = some "43.1" := by decide

-- A solar farm bought for $12,000,000 within five years from a developer whose capital cost was $9,000,000: $9,000,000
-- in Class 43.1, $3,000,000 outside it.
example : transferSplit 1200000000 900000000 = (900000000, 300000000) := by decide
-- Bought for less than the developer's cost: all in the class.
example : transferSplit 800000000 900000000 = (800000000, 0) := by decide

#guard (explain gasYear (some {}) false).conclusion
#guard !(explain plant none true).conclusion

end Canteen.Tests.CleanEnergyCompliance
