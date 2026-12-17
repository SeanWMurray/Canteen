import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S13.PassengerVehicles
import Canteen.ITA.S13.CapitalCostAllowance

/-!
# Which Schedule II class common business property is in: Regulations Schedule II, Classes 1, 3, 6, 8, 10, 10.1, 12,
# 13, 14, 14.1, 16, 17, 29, 39, 43, 44, 45, 46, 50, 52, 53, 54, 55 and 56

*Income Tax Regulations*, Schedule II, as consolidated to 2026-11-12 (verbatim in `statute/ITR-schedule-II-common.txt`):

**Class 1 (q)** A building or other structure, or part of it, including component parts such as wiring, plumbing,
sprinklers, air-conditioning, heating, lighting, elevators and escalators; **Class 3 (a)** the same acquired before 1988
(or before 1990 under a written obligation of, or under construction on, June 18, 1987); **Class 6 (a)** a frame, log,
stucco on frame, galvanized iron or corrugated metal building used in farming or fishing or with no footings or other
base support below ground, **(c)** a fence, **(d)** a greenhouse and **(e)** an oil or water storage tank; **Class 8
(m)** a greenhouse of a rigid frame and a replaceable flexible plastic cover, and **(i)** any tangible capital property
not in another class except land, an animal, a tree or similar growing thing, an oil or gas well, a mine, a right of way,
a timber limit and the like. **Class 17 (c)** a road, sidewalk, parking area, storage area or similar surface
construction acquired after May 25, 1976; **Class 1 (g)** one acquired before.

**Class 10 (a)** automotive equipment and **(e)** a trailer; **Class 10.1** a passenger vehicle that would be in Class 10
and costs more than the 13(2) prescribed amount; **Class 16 (d), (e), (g)** a taxicab, a car for short-term rental (not
expected to be rented to anyone for more than 30 days in 12 months), and a freight truck or tractor over 11,788 kg used
primarily in a business that includes hauling freight; **Class 54** a zero-emission vehicle not in Class 16 or 55;
**Class 55** a zero-emission vehicle that would otherwise be in Class 16; **Class 56** automotive equipment other than a
motor vehicle that is fully electric or hydrogen-powered, acquired and available for use after March 1, 2020 and before
2034, that would be accelerated or reaccelerated investment incentive property.

**Class 10 (f)** general-purpose electronic data processing equipment and systems software acquired before March 23,
2004; **Class 45** acquired after March 22, 2004 and before March 19, 2007; **Class 50** acquired after March 18, 2007;
**Class 52** acquired after January 27, 2009 and before February 2011, situated in Canada, new, and for a Canadian
business — none of these covering process control or monitor equipment, communications control equipment or data
handling equipment not ancillary to a computer. **Class 46** data network infrastructure equipment acquired after March
22, 2004 that would otherwise be in Class 8 because of paragraph (i).

**Class 12** (b) tableware, (c) a kitchen utensil, (e) a medical or dental instrument and (h) a tool costing less than
$500 if acquired after May 1, 2006 ($200 after May 25, 1976, $100 before) — a tool not including an electronic
communication or data processing device acquired after May 1, 2006 usable other than for measuring, locating and
calculating — (d) a die, jig, pattern, mould or last, (g) linen, (i) a uniform, (j) the cutting or shaping part of a
machine and (o) computer software other than systems software.

**Class 13** a leasehold interest (other than the part 1102(5) puts in another class); **Class 14** a patent, franchise,
concession or licence for a limited period, except a leasehold interest, a licence to use software and Class 44
property; **Class 44** a patent or a right to use patented information; **Class 14.1** goodwill and property acquired
after 2016 for a business that is not tangible, not deductible otherwise, not a share, debt, trust or partnership
interest, or a right to one.

**Class 29** property that would otherwise be in another class, used directly or indirectly in Canada primarily in
manufacturing or processing goods for sale or lease, that is (b) property that would be in Class 8, a storage tank, a
powered industrial lift truck, or a Class 10 (b) or (f) property, (c) acquired after May 8, 1972 and before 1988, or
(iii) machinery or equipment acquired after March 18, 2007 and before 2016; **Class 39** the same acquired after 1987 and
before February 26, 1992; **Class 53** acquired after 2015 and before 2026; **Class 43** acquired after February 25, 1992
and not in Class 29 or 53.

Dates are YYYYMMDD. The property's kind, its uses and the 1102 exclusions are given; a property not of a listed kind
returns `none`, as does land. A property in 1102(1) (inventory, art and the like) is excluded in `PropertyInClasses`;
1101(5b.1) separate building classes and the 1103 elections are in `ClassRules`. Clean energy (43.1, 43.2), resource,
transportation, utility, CCUS and other specialized classes are not encoded here.
-/

namespace Canteen.ITA.CommonClasses

open Canteen

inductive Kind where
  /-- A building or other structure, with its component parts. -/
  | building
  /-- A frame, log, stucco, galvanized iron or corrugated metal building. -/
  | lightBuilding
  | fence
  | greenhouse
  /-- A greenhouse of a rigid frame and a replaceable flexible plastic cover. -/
  | rigidPlasticGreenhouse
  | storageTank
  /-- A road, sidewalk, parking area, storage area or similar surface construction. -/
  | pavement
  /-- Automotive equipment that is a motor vehicle. -/
  | motorVehicle
  /-- Automotive equipment that is not a motor vehicle (a forklift, a tractor used off-road). -/
  | offRoadEquipment
  | trailer
  /-- General-purpose electronic data processing equipment or its systems software. -/
  | computer
  | dataNetwork
  /-- Computer software other than systems software. -/
  | applicationSoftware
  /-- A tool, a kitchen utensil or a medical or dental instrument (a general-purpose computer is `computer`). -/
  | smallTool
  /-- Tableware, linen, a uniform, a die, jig, pattern, mould or last, or the cutting part of a machine. -/
  | smallwares
  | leasehold
  | patent
  /-- A franchise, concession or licence for a limited period. -/
  | limitedLicence
  /-- Goodwill, or an intangible acquired for a business. -/
  | goodwill
  /-- Other tangible capital property: furniture, fixtures, machinery, equipment. -/
  | equipment
  /-- Land, an animal, a tree, a well, a mine, a right of way, a timber limit. -/
  | land
  deriving DecidableEq, Repr

structure Property where
  kind : Kind
  acquired : Nat
  cost : Cents := 0
  /-- Used directly or indirectly in Canada primarily in manufacturing or processing goods for sale or lease. -/
  manufacturing : Bool := false
  /-- A light building: used in farming or fishing, or with no footings below ground. -/
  farmOrNoFooting : Bool := false
  /-- A motor vehicle: a passenger vehicle as 248(1) defines it. -/
  passenger : Bool := false
  /-- A zero-emission vehicle, or automotive equipment that is fully electric or hydrogen-powered. -/
  zeroEmission : Bool := false
  /-- Off-road equipment: a powered industrial lift truck. -/
  liftTruck : Bool := false
  /-- A taxicab, a short-term rental car or a freight truck over 11,788 kg (Class 16 (d), (e), (g)). -/
  class16Use : Bool := false
  /-- Accelerated or reaccelerated investment incentive property, available for use after March 1, 2020. -/
  incentive : Bool := false
  /-- A computer: process control, communications control or non-ancillary data handling equipment. -/
  controlEquipment : Bool := false
  /-- A computer: situated in Canada, new and for a Canadian business or lease. -/
  newInCanada : Bool := false
  /-- A tool: an electronic communication or data processing device usable beyond measuring, locating, calculating. -/
  multiUseDevice : Bool := false
  /-- The 7307(1) sales tax rate, in basis points. -/
  taxBp : Nat := 0
  deriving Repr

/-- Class 12 (c), (e), (h): the cost a small tool must be under, by date acquired. -/
def toolLimit (acquired : Nat) : Cents :=
  if acquired > 20060501 then 50000 else if acquired > 19760525 then 20000 else 10000

/-- Classes 10 (f), 45, 50 and 52: general-purpose computers, by date acquired. -/
def computerClass (p : Property) : String :=
  if p.acquired < 20040323 then "10"
  else if p.acquired < 20070319 then "45"
  else if 20090127 < p.acquired ∧ p.acquired < 20110201 ∧ p.newInCanada then "52"
  else "50"

/-- The class a motor vehicle is in: 54 and 55 for zero-emission vehicles, 16, 10.1 or 10. -/
def vehicleClass (p : Property) : String :=
  if p.zeroEmission then (if p.class16Use then "55" else "54")
  else if p.class16Use then "16"
  else if p.passenger && p.cost > PassengerVehicles.withTax (PassengerVehicles.costA (p.acquired / 10000)) p.taxBp
    then "10.1"
  else "10"

/-- What the class would be without Class 29, 39, 43 or 53. -/
def baseClass (p : Property) : Option String :=
  match p.kind with
  | .building => some (if p.acquired < 19880101 then "3" else "1")
  | .lightBuilding => some (if p.farmOrNoFooting then "6" else if p.acquired < 19880101 then "3" else "1")
  | .fence | .greenhouse | .storageTank => some "6"
  | .rigidPlasticGreenhouse => some "8"
  | .pavement => some (if p.acquired > 19760525 then "17" else "1")
  | .motorVehicle => some (vehicleClass p)
  | .offRoadEquipment =>
      some (if p.zeroEmission && p.incentive && 20200301 < p.acquired && p.acquired < 20340101 then "56" else "10")
  | .trailer => some "10"
  | .computer => some (if p.controlEquipment then "8" else computerClass p)
  | .dataNetwork => some (if p.acquired > 20040322 then "46" else "8")
  | .applicationSoftware => some "12"
  | .smallTool =>
      some (if p.cost < toolLimit p.acquired && !(p.multiUseDevice && p.acquired > 20060501) then "12" else "8")
  | .smallwares => some "12"
  | .leasehold => some "13"
  | .patent => some "44"
  | .limitedLicence => some "14"
  | .goodwill => some "14.1"
  | .equipment => some "8"
  | .land => none

/-- Classes 29, 39, 43 and 53: where manufacturing or processing use moves property, by date acquired. Class 29 (b)
takes Class 8 property and storage tanks at any date, a powered industrial lift truck (b)(iii) before 1988, from March 19,
2007 to 2015 and (in Class 53) from 2016 to 2025, and a computer before 1988 ((b)(v), Class 10 (f)) or from March 19,
2007 to January 27, 2009 ((b)(vi)); Classes 39 and 43 read Class 29 without (b)(iii) and (v), and Class 53 without
(b)(iv) to (vi). -/
def manufacturingClass (p : Property) (b : String) : Option String :=
  let a := p.acquired
  let c8 := b == "8" || p.kind == .storageTank
  let lift := p.liftTruck && b == "10"
  let comp := p.kind == .computer && b != "8"
  if a ≤ 19720508 then none
  else if a < 19880101 then (if c8 || lift || (comp && b == "10") then some "29" else none)
  else if a < 19920226 then (if c8 then some "39" else none)
  else if a < 20070319 then (if c8 then some "43" else none)
  else if a < 20160101 then (if c8 || lift || (comp && a < 20090128) then some "29" else none)
  else if a < 20260101 then (if c8 || lift then some "53" else none)
  else if c8 then some "43" else none

/-- The property's Schedule II class. -/
def classOf (p : Property) : Option String :=
  match baseClass p with
  | none => none
  | some b => if p.manufacturing then (manufacturingClass p b).orElse (fun _ => some b) else some b

/-- The rate for the property's class (1100(1)(a)), in tenths of a percent; `none` for Classes 13, 14 and 29, which
have their own schedules. -/
def rate (p : Property) : Option Nat := (classOf p).bind CapitalCostAllowance.rate

def explain (p : Property) : Finding :=
  ⟨(classOf p).isSome, [
    ⟨match classOf p with
      | some c => s!"The property is in Class {c}" ++
          (match CapitalCostAllowance.rate c with
            | some r => s!", at {r / 10}.{r % 10}%."
            | none => ", which has its own allowance schedule.")
      | none => "The property is in no class: it is land or similar non-depreciable property.",
     "ITR Schedule II; ITR 1100(1)(a)"⟩], []⟩

/-! ## Truths -/

/-- A building acquired after 1987 is in Class 1 (4%). -/
theorem building_class1 (p : Property) (hk : p.kind = .building) (h : 19880101 ≤ p.acquired) (hm : p.manufacturing = false) :
    classOf p = some "1" := by
  have : ¬ p.acquired < 19880101 := by omega
  simp [classOf, baseClass, hk, this, hm]

/-- A zero-emission vehicle is in Class 54 or 55, never Class 10.1, whatever it cost. -/
theorem zev_not_10_1 (p : Property) (hk : p.kind = .motorVehicle) (hz : p.zeroEmission = true) :
    classOf p = some "54" ∨ classOf p = some "55" := by
  unfold classOf baseClass vehicleClass manufacturingClass
  cases p.class16Use <;> cases p.manufacturing <;> simp [hk, hz] <;> split <;> simp <;> split <;> simp_all

/-- Land is in no class. -/
theorem land_none (p : Property) (h : p.kind = .land) : classOf p = none := by simp [classOf, baseClass, h]

/-- Manufacturing use never moves a building. -/
theorem building_stays (p : Property) (hk : p.kind = .building) :
    classOf p = some (if p.acquired < 19880101 then "3" else "1") := by
  unfold classOf baseClass manufacturingClass
  cases p.manufacturing <;> simp [hk] <;> split <;> simp_all

/-- Every class this assigns, other than 13, 14 and 29, has a 1100(1)(a) rate. -/
theorem rated (c : String) (h : c ∈ ["1", "3", "6", "8", "10", "10.1", "12", "14.1", "16", "17", "43", "44", "45",
    "46", "50", "52", "53", "54", "55", "56"]) : (CapitalCostAllowance.rate c).isSome := by
  simp at h; rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst h <;> rfl

/-- `explain` concludes whether the property is in a class. -/
theorem explain_sound (p : Property) : (explain p).conclusion = (classOf p).isSome := rfl

end Canteen.ITA.CommonClasses
