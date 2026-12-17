import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S13.CapitalCostAllowance

/-!
# Vessels, aircraft, earth-moving equipment, cables, electrical and pipeline property: Regulations Schedule II, Classes
# 1, 2, 3, 7, 8, 9, 17, 22, 38, 42, 47, 48, 49 and 51

*Income Tax Regulations*, Schedule II, as consolidated to 2026-11-12 (verbatim in
`statute/ITR-schedule-II-infrastructure.txt`; Classes 1, 3, 8 and 17 in `statute/ITR-schedule-II-common.txt`):

**Class 7** (a) a canoe or rowboat, (b) a scow, (c) a vessel (not of a 1101(2a) separate class or Class 41), (d) its
furniture, fittings and equipment, (e) a spare engine, (g) a vessel under construction, (j) pumping or compression
equipment acquired after February 22, 2005 moving petroleum or natural gas through, into or out of a transmission
pipeline, and (k) acquired after February 25, 2008 moving carbon dioxide through a pipeline. **Class 9** (g) an aircraft,
(h) its furniture, fittings or equipment and (i) spare parts, acquired after May 25, 1976. **Class 22** power-operated
movable equipment designed for excavating, moving, placing or compacting earth, rock, concrete or asphalt, acquired after
March 16, 1964 and before 1988; **Class 38** the same acquired after 1987.

**Class 42** (a) fibre-optic cable and (b) telephone, telegraph or data communication wire or cable acquired after
February 22, 2005 and not used before February 23, 2005; **Class 3 (j)** such wire or cable acquired after May 25, 1976
otherwise.

**Class 17 (a.1)** property (not a building) acquired after February 27, 2000 and not used before February 28, 2000 that
is (i) electrical generating equipment (not in Class 43.1, 43.2 or 48, nor in Class 8 because it is (f) auxiliary
equipment of a taxpayer not in the power business, not regularly a source of supply, (g) of 15 kilowatts or less, or (h)
portable) or (ii) a distributor's equipment for water or steam for heating or cooling; **Class 48** a combustion turbine
generating electricity acquired after February 22, 2005, not used before February 23, 2005 and not Class 8 equipment;
**Class 47** (a) transmission or distribution equipment for electrical energy acquired after February 22, 2005, not a
building and not used before February 23, 2005; **Class 1** (k) electrical generating equipment, (l) a pipeline, (m)
the generating or distributing equipment and plant of a producer or distributor of electrical energy, (o) a water
distributor's distributing plant, where not elsewhere; **Class 2** the same acquired before 1988.

**Class 49** a pipeline (with its control and monitoring devices and valves, not a building) (a) acquired after
February 22, 2005, transmitting petroleum, natural gas or related hydrocarbons and not used before February 23, 2005, or
(b) acquired after February 25, 2008, transmitting carbon dioxide; **Class 51** a pipeline acquired after March 18, 2007,
distributing (not transmitting) natural gas, not used before March 19, 2007 and not a building.

Dates are YYYYMMDD; "acquired before 1988" includes property acquired before 1990 under the June 18, 1987
transitional rules only if entered as acquired before 1988. Whether property was used before the relevant date, and the
Class 1 (l)(ii) exhausting pipeline, Class 41 vessels and 1101(2a) vessels, are given; Class 57 and 58 (CCUS) property
is in `CcusRules`.
-/

namespace Canteen.ITA.InfrastructureClasses

open Canteen

inductive Kind where
  /-- A vessel, canoe, rowboat or scow, its furniture, fittings and equipment, a spare engine. -/
  | vessel
  /-- An aircraft, its furniture, fittings and equipment, and spare parts. -/
  | aircraft
  /-- Power-operated movable equipment for excavating, moving, placing or compacting earth, rock, concrete or asphalt. -/
  | earthMover
  | fibreOptic
  /-- Telephone, telegraph or data communication wire or cable. -/
  | telecomCable
  /-- Electrical generating equipment (other than a combustion turbine). -/
  | generator
  | combustionTurbine
  /-- Equipment transmitting or distributing electrical energy. -/
  | transmission
  /-- A pipeline transmitting petroleum, natural gas or related hydrocarbons. -/
  | oilGasPipeline
  | co2Pipeline
  /-- A pipeline distributing natural gas. -/
  | gasDistribution
  /-- Pumping or compression equipment for a petroleum or gas transmission pipeline. -/
  | pipelineCompressor
  | co2Compressor
  /-- A distributor's equipment for water or steam for heating or cooling. -/
  | heatingDistribution
  deriving DecidableEq, Repr

structure Property where
  kind : Kind
  acquired : Nat
  /-- Used, or acquired for use, by anyone before the date the class names (February 23, 2005 for Classes 42, 47, 48 and
  49 (a); March 19, 2007 for Class 51; February 28, 2000 for Class 17). -/
  usedBefore : Bool := false
  /-- A generator: auxiliary equipment of a taxpayer not in the power business, not regularly a source of supply; or of
  15 kilowatts or less; or portable (Class 8 (f) to (h)). -/
  smallGenerator : Bool := false
  /-- A vessel: of a 1101(2a) separate class, or in Class 41. -/
  vesselElsewhere : Bool := false
  deriving Repr

/-- Class 1 or, if acquired before 1988, Class 2. -/
def utility (acquired : Nat) : String := if acquired < 19880101 then "2" else "1"

def classOf (p : Property) : Option String :=
  let a := p.acquired
  match p.kind with
  | .vessel => if p.vesselElsewhere then none else some "7"
  | .aircraft => if a > 19760525 then some "9" else none
  | .earthMover => if a ≤ 19640316 then none else if a < 19880101 then some "22" else some "38"
  | .fibreOptic => some "42"
  | .telecomCable => if a > 20050222 && !p.usedBefore then some "42" else if a > 19760525 then some "3" else none
  | .generator =>
      if p.smallGenerator then some "8"
      else if a > 20000227 && !p.usedBefore then some "17" else some (utility a)
  | .combustionTurbine =>
      if p.smallGenerator then some "8"
      else if a > 20050222 && !p.usedBefore then some "48"
      else if a > 20000227 && !p.usedBefore then some "17" else some (utility a)
  | .transmission => if a > 20050222 && !p.usedBefore then some "47" else some (utility a)
  | .oilGasPipeline => if a > 20050222 && !p.usedBefore then some "49" else some (utility a)
  | .co2Pipeline => if a > 20080225 then some "49" else some (utility a)
  | .gasDistribution => if a > 20070318 && !p.usedBefore then some "51" else some (utility a)
  | .pipelineCompressor => if a > 20050222 then some "7" else some (utility a)
  | .co2Compressor => if a > 20080225 then some "7" else some (utility a)
  | .heatingDistribution => if a > 20000227 && !p.usedBefore then some "17" else some (utility a)

def rate (p : Property) : Option Nat := (classOf p).bind CapitalCostAllowance.rate

def explain (p : Property) : Finding :=
  ⟨(classOf p).isSome, [
    ⟨match classOf p with
      | some c => s!"The property is in Class {c}" ++
          (match CapitalCostAllowance.rate c with
            | some r => s!", at {r / 10}.{r % 10}%."
            | none => ", whose rate is set elsewhere in 1100(1).")
      | none => "The property is in none of these classes.",
     "ITR Schedule II; ITR 1100(1)(a)"⟩], []⟩

/-! ## Truths -/

/-- Earth-moving equipment acquired after 1987 is in Class 38. -/
theorem earthMover_38 (p : Property) (hk : p.kind = .earthMover) (h : 19880101 ≤ p.acquired) :
    classOf p = some "38" := by
  have h1 : ¬ p.acquired ≤ 19640316 := by omega
  have h2 : ¬ p.acquired < 19880101 := by omega
  simp [classOf, hk, h1, h2]

/-- Fibre-optic cable is always in Class 42. -/
theorem fibre_42 (p : Property) (hk : p.kind = .fibreOptic) : classOf p = some "42" := by simp [classOf, hk]

/-- A small, portable or auxiliary generator is in Class 8 whenever acquired. -/
theorem small_generator (p : Property) (hk : p.kind = .generator ∨ p.kind = .combustionTurbine)
    (hs : p.smallGenerator = true) : classOf p = some "8" := by
  rcases hk with hk | hk <;> simp [classOf, hk, hs]

/-- Electrical transmission equipment is in Class 47, 1 or 2, never anywhere else. -/
theorem transmission_classes (p : Property) (hk : p.kind = .transmission) :
    classOf p = some "47" ∨ classOf p = some "1" ∨ classOf p = some "2" := by
  simp only [classOf, hk, utility]
  split
  · simp
  · split <;> simp

/-- `explain` concludes whether the property is in one of these classes. -/
theorem explain_sound (p : Property) : (explain p).conclusion = (classOf p).isSome := rfl

end Canteen.ITA.InfrastructureClasses
