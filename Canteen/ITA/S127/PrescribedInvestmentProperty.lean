import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S127.InvestmentCredits

/-!
# Prescribed buildings, machinery and equipment, and energy property for the investment tax credit: Regulation 4600

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-4600-4602.txt`):

**4600(1)** A prescribed building, for 127(9) "qualified property" and "qualified resource property", is depreciable
property of the taxpayer that is a building or grain elevator erected on land it owns or leases and that is (a) in Class
1, 3, 6, 20, 24 or 27 or Class 8(c), (d) or (e), or (b) in Class 10(g) (or would be, but for Class 28, 41, 41.1 or
41.2). **(2)** Prescribed machinery and equipment is other depreciable property that is (a) in Class 1(k) or 2(a); (b)
an oil or water storage tank; (c) in Class 8 (other than railway rolling stock); (d) a vessel with its furniture,
fittings and equipment; (e) in Class 10(a), 22 or 38 (other than a highway car or truck); (f) even so, a logging truck
acquired after March 31, 1977 for logging and weighing over 16,000 pounds; (g) in Class 10(b) to (f), (h), (j), (k),
(o), (r), (t) or (u), or Class 41(b) that would otherwise be in Class 10(j), (k), (r), (t) or (u); (h) in Class 10(n) or
15 (other than a roadway); (i) in Class 9(a) to (f); (j) in Class 28, 41(a) to (a.3), 41.1 or 41.2 that would otherwise
be in Class 10(k) or (r); (k) in Class 21, 24, 27, 29, 34, 39, 40, 43, 45, 46, 50, 52 or 53; (l) in Class 41(c) or (d);
(m) in Class 43.1 because of its paragraph (c); or (n) in Class 43.2 because of its paragraph (a). **(3)** Prescribed
energy generation and conservation property is other depreciable property in Class 17(a.1)(i), 43.1, 43.2 or 48.

**4601** prescribes equipment for 127(9) "qualified transportation equipment", repealed in 1996; **4602** prescribes the
areas for "certified property", which is property acquired before 1995 or grandfathered by an agreement or construction
under way on February 22, 1994, and part of a facility under the Regional Development Incentives Act. Neither is
encoded.

The property's class and paragraph in Schedule II, the class it would be in but for Class 28, 41, 41.1 or 41.2, and its
description are given. Whether property is new, acquired for a qualifying use and in the Atlantic region is given, as in
`InvestmentCredits`.
Whether property that is prescribed is also qualified property (its age, use, lessor and region) is `QualifiedProperty`.
-/

namespace Canteen.ITA.PrescribedInvestmentProperty

open Canteen

/-- A Schedule II class and the paragraph of it the property falls in ("" when none matters). -/
structure Placement where
  cls : String
  para : String := ""
  deriving Repr, DecidableEq, Inhabited

def Placement.inClass (p : Placement) (cs : List String) : Bool := cs.contains p.cls
def Placement.is (p : Placement) (c : String) (ps : List String) : Bool := p.cls == c && ps.contains p.para

structure Property where
  placement : Placement
  /-- The class and paragraph it would be in but for Class 28, 41, 41.1 or 41.2. -/
  butFor : Option Placement := none
  building : Bool := false
  grainElevator : Bool := false
  onOwnedOrLeasedLand : Bool := true
  storageTank : Bool := false
  vessel : Bool := false
  railwayRollingStock : Bool := false
  highwayCarOrTruck : Bool := false
  /-- (2)(f): a logging truck acquired after March 31, 1977 for logging, over 16,000 pounds. -/
  heavyLoggingTruck : Bool := false
  roadway : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Property.butForIs (p : Property) (c : String) (ps : List String) : Bool :=
  match p.butFor with
  | some b => b.is c ps
  | none => false

/-- 4600(1). -/
def Property.prescribedBuilding (p : Property) : Bool :=
  (p.building || p.grainElevator) && p.onOwnedOrLeasedLand &&
    (p.placement.inClass ["1", "3", "6", "20", "24", "27"] || p.placement.is "8" ["c", "d", "e"] ||
      p.placement.is "10" ["g"] ||
      (p.placement.inClass ["28", "41", "41.1", "41.2"] && p.butForIs "10" ["g"]))

/-- 4600(2), each paragraph. -/
def Property.machinery (p : Property) : Bool :=
  let l := p.placement
  !p.prescribedBuilding &&
    (l.is "1" ["k"] || l.is "2" ["a"]
      || p.storageTank
      || (l.cls == "8" && !p.railwayRollingStock)
      || p.vessel
      || ((l.is "10" ["a"] || l.inClass ["22", "38"]) && !p.highwayCarOrTruck)
      || p.heavyLoggingTruck
      || l.is "10" ["b", "c", "d", "e", "f", "h", "j", "k", "o", "r", "t", "u"]
      || (l.is "41" ["b"] && p.butForIs "10" ["j", "k", "r", "t", "u"])
      || ((l.is "10" ["n"] || l.cls == "15") && !p.roadway)
      || l.is "9" ["a", "b", "c", "d", "e", "f"]
      || ((l.cls == "28" || l.is "41" ["a", "a.1", "a.2", "a.3"] || l.inClass ["41.1", "41.2"]) &&
          p.butForIs "10" ["k", "r"])
      || l.inClass ["21", "24", "27", "29", "34", "39", "40", "43", "45", "46", "50", "52", "53"]
      || l.is "41" ["c", "d"]
      || l.is "43.1" ["c"]
      || l.is "43.2" ["a"])

/-- 4600(3). -/
def Property.energy (p : Property) : Bool :=
  !p.prescribedBuilding && !p.machinery &&
    (p.placement.is "17" ["a.1(i)"] || p.placement.inClass ["43.1", "43.2", "48"])

def Property.prescribed (p : Property) : Bool := p.prescribedBuilding || p.machinery || p.energy

/-- 127(9) "qualified property": prescribed, new, and acquired for a qualifying use; with the Atlantic credit. -/
def credit (p : Property) (new qualifyingUse atlantic : Bool) (capitalCost : Cents) : Cents :=
  InvestmentCredits.atlanticCredit (p.prescribed && new && qualifyingUse && atlantic) capitalCost

/-! ## Truths -/

theorem car_not_machinery (p : Property) (h1 : p.placement = ⟨"10", "a"⟩) (h2 : p.highwayCarOrTruck = true)
    (h3 : p.heavyLoggingTruck = false) (h4 : p.storageTank = false) (h5 : p.vessel = false) :
    p.machinery = false := by
  simp [Property.machinery, h1, h2, h3, h4, h5, Placement.is, Placement.inClass]

theorem not_prescribed_nil (p : Property) (n q a : Bool) (c : Cents) (h : p.prescribed = false) :
    credit p n q a c = 0 := by
  simp [credit, h, InvestmentCredits.atlanticCredit]

theorem building_excludes_energy (p : Property) (h : p.prescribedBuilding = true) : p.energy = false := by
  simp [Property.energy, h]

def explain (p : Property) : Finding :=
  let kind := if p.prescribedBuilding then "a prescribed building"
    else if p.machinery then "prescribed machinery and equipment"
    else if p.energy then "prescribed energy generation and conservation property" else "not prescribed"
  let para := if p.placement.para = "" then "" else "(" ++ p.placement.para ++ ")"
  ⟨p.prescribed, [⟨s!"Class {p.placement.cls}{para}: {kind}.", "ITR 4600"⟩], []⟩

end Canteen.ITA.PrescribedInvestmentProperty
