import Canteen.ITA.S13.InfrastructureClasses

/-!
# Tests: vessels, aircraft, earth-moving equipment, cables, electrical and pipeline property (Regulations Schedule II)

Constructed examples.
-/

namespace Canteen.Tests.InfrastructureClasses

open Canteen Canteen.ITA Canteen.ITA.InfrastructureClasses

-- A tugboat: Class 7, 15%. A Canadian-built vessel the owner put in a 1101(2a) separate class: not here.
example : rate { kind := .vessel, acquired := 20250601 } = some 150 := by decide
example : classOf { kind := .vessel, acquired := 20250601, vesselElsewhere := true } = none := by decide
-- A charter company's aircraft: Class 9, 25%.
example : rate { kind := .aircraft, acquired := 20250601 } = some 250 := by decide
-- An excavator bought in 2025: Class 38; in 1985: Class 22 (50%).
example : classOf { kind := .earthMover, acquired := 20250601 } = some "38" := by decide
example : rate { kind := .earthMover, acquired := 19850601 } = some 500 := by decide

-- A telecom company's new fibre: Class 42 (12%). Copper data cable bought new in 2010: Class 42; copper cable bought
-- second-hand in 2010 from someone who had it in use in 2004: Class 3.
example : rate { kind := .fibreOptic, acquired := 20250601 } = some 120 := by decide
example : classOf { kind := .telecomCable, acquired := 20100601 } = some "42" := by decide
example : classOf { kind := .telecomCable, acquired := 20100601, usedBefore := true } = some "3" := by decide

-- A factory's standby generator: Class 8. A power producer's diesel generator bought in 2025: Class 17 (8%); in 1995:
-- Class 1; in 1985: Class 2. A natural gas turbine bought in 2025: Class 48 (15%).
example : classOf { kind := .generator, acquired := 20250601, smallGenerator := true } = some "8" := by decide
example : rate { kind := .generator, acquired := 20250601 } = some 80 := by decide
example : classOf { kind := .generator, acquired := 19950601 } = some "1" := by decide
example : classOf { kind := .generator, acquired := 19850601 } = some "2" := by decide
example : rate { kind := .combustionTurbine, acquired := 20250601 } = some 150 := by decide

-- A utility's new transmission line: Class 47 (8%); a line bought in 2010 that was in service in 2004: Class 1.
example : rate { kind := .transmission, acquired := 20100601 } = some 80 := by decide
example : classOf { kind := .transmission, acquired := 20100601, usedBefore := true } = some "1" := by decide

-- A new oil pipeline in 2015: Class 49 (8%); its compressor stations: Class 7 (15%). A gas distribution main in 2015:
-- Class 51 (6%); in 2005: Class 1. A carbon dioxide pipeline in 2020: Class 49.
example : classOf { kind := .oilGasPipeline, acquired := 20150601 } = some "49" := by decide
example : classOf { kind := .pipelineCompressor, acquired := 20150601 } = some "7" := by decide
example : rate { kind := .gasDistribution, acquired := 20150601 } = some 60 := by decide
example : classOf { kind := .gasDistribution, acquired := 20050601 } = some "1" := by decide
example : classOf { kind := .co2Pipeline, acquired := 20200601 } = some "49" := by decide
-- A district heating utility's steam pipes, 2025: Class 17.
example : classOf { kind := .heatingDistribution, acquired := 20250601 } = some "17" := by decide

#guard (explain { kind := .earthMover, acquired := 20250601 }).steps.head!.claim ==
  "The property is in Class 38, whose rate is set elsewhere in 1100(1)."

end Canteen.Tests.InfrastructureClasses
