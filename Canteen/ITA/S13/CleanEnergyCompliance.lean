import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S13.CleanEnergyClasses

/-!
# Clean energy equipment: used property bought within the classes, shutdowns, and environmental compliance:
# Regulations 1102(21), (22) and 1104(14) to (17)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-1102-21-22-1104-14-17.txt`):

**1102(21)** Used Class 43.1 property acquired under clauses (b)(iii)(A) and (B) or (e)(iii)(A) and (B) of the class
(bought within five years of its availability for use from a person who had it in Class 34, 43.1 or 43.2, at the same
site) is in Class 43.1 only up to the transferor's capital cost; the excess is not. **(22)** The same for Class 43.2
property the transferor had in Class 43.2: the excess is in neither 43.1 nor 43.2.

**1104(14)** Property not operating as paragraph (c) of Class 43.1 (or (a) of 43.2) requires solely because of a
deficiency, failing or shutdown beyond the taxpayer's control of a system that previously operated as required is
deemed to operate as required during it, if the taxpayer makes all reasonable efforts to rectify it within a reasonable
time. **(15)** The system includes another person's property that would reasonably be part of it if the taxpayer owned
it, uses heat from it, is necessary for it to operate as required, and whose failure could not reasonably have been
anticipated within five years of the system first operating. **(16)** A district energy system is deemed to qualify if
the cogeneration equipment supplying its heat is deemed to by (14). **(17)** Property is not eligible for either class
if, when it becomes available for use, the taxpayer is in substantial non-compliance with an environmental law, by-law or
regulation applicable to it.

Each condition is given. The excess of a transfer goes to whatever other class describes it.
-/

namespace Canteen.ITA.CleanEnergyCompliance

open Canteen Canteen.ITA CleanEnergyClasses

/-! ## Shutdowns, 1104(14) to (16) -/

/-- What failed. -/
inductive Cause where
  /-- The taxpayer's own system. -/
  | own
  /-- 1104(15): another person's property that meets (a) to (d) (or not). -/
  | otherProperty (meets15 : Bool)
  deriving Repr, DecidableEq, Inhabited

structure Shutdown where
  cause : Cause := .own
  beyondControl : Bool := true
  /-- The system operated as required before. -/
  previouslyOperated : Bool := true
  reasonableEfforts : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Cause.counts : Cause → Bool
  | .own => true
  | .otherProperty m => m

/-- 1104(14), (15): deemed to operate as required during the shutdown. -/
def Shutdown.deemed (s : Shutdown) : Bool := s.cause.counts && s.beyondControl && s.previouslyOperated && s.reasonableEfforts

/-- The kinds whose operating test (14) and (16) relieve: paragraph (c) systems and the district energy they supply. -/
def relieved : Kind → Bool
  | .cogeneration | .thermalWaste | .districtEnergy => true
  | _ => false

/-- The class, with a shutdown and the environmental condition of (17). -/
def classWith (e : Equipment) (shutdown : Option Shutdown) (nonCompliant : Bool) : Option String :=
  if nonCompliant then none
  else
    let deemed := relieved e.kind && shutdown.any (·.deemed)
    if deemed && e.common then
      (({ e with fossilBtu := 0, fossilShare := 0, thermalOnly := true } : Equipment)).classOf
    else e.classOf

/-! ## Used property bought within the classes, 1102(21), (22) -/

/-- The part of the capital cost in the class (up to the transferor's capital cost) and the excess outside it. -/
def transferSplit (cost transferorCost : Cents) : Cents × Cents := (min cost transferorCost, cost - transferorCost)

def explain (e : Equipment) (s : Option Shutdown) (nonCompliant : Bool) : Finding :=
  ⟨(classWith e s nonCompliant).isSome, [
    ⟨s!"Shutdown deemed operating: {relieved e.kind && s.any (·.deemed)}; environmental non-compliance: {nonCompliant}.",
      "ITR 1104(14) to (17)"⟩], []⟩

/-! ## Truths -/

/-- Substantial environmental non-compliance keeps property out of both classes. -/
theorem noncompliant_none (e : Equipment) (s : Option Shutdown) : classWith e s true = none := rfl

/-- Without a shutdown the class is the ordinary one. -/
theorem no_shutdown (e : Equipment) : classWith e none false = e.classOf := by
  simp [classWith]

/-- A shutdown within the taxpayer's control never helps. -/
theorem within_control (s : Shutdown) (h : s.beyondControl = false) : s.deemed = false := by
  simp [Shutdown.deemed, h]

/-- Without reasonable efforts to rectify it, a shutdown never helps. -/
theorem needs_efforts (s : Shutdown) (h : s.reasonableEfforts = false) : s.deemed = false := by
  simp [Shutdown.deemed, h]

private theorem split_arith (c t : Nat) : min c t + (c - t) = c := by omega

/-- The two parts of a transfer add up to the capital cost. -/
theorem split_total (c t : Cents) : (transferSplit c t).1 + (transferSplit c t).2 = c := split_arith c t

/-- The part in the class never exceeds the transferor's capital cost. -/
theorem in_class_le (c t : Cents) : (transferSplit c t).1 ≤ t := Nat.min_le_right _ _

/-- `explain` concludes whether the property is in either class. -/
theorem explain_sound (e : Equipment) (s : Option Shutdown) (n : Bool) :
    (explain e s n).conclusion = (classWith e s n).isSome := rfl

end Canteen.ITA.CleanEnergyCompliance
