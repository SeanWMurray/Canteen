import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Section 13: vessel conversion classes, the vessel proceeds election, and the pandemic pause in replacement periods:
# 13(4.01), (14), (16), (17)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-4.01-14-16-17.txt`):

**13(4.01)** For 13(4)(c)(ii), the period from March 15, 2020 to March 12, 2022 is not counted. **13(14)** A vessel's
conversion costs after March 23, 1967 are a separate prescribed class. **13(16)** A taxpayer disposing of a vessel (where
13(15) does not apply, or it did not elect under 13(15)(b)) may elect, by its filing-due date, to treat the proceeds
that would be included in income as proceeds of another prescribed class that includes a vessel it owns. **13(17)** When
a converted vessel is disposed of without a 13(15)(b) election, the separate conversion class is transferred to the
vessel's class.

Recapture is the class's undepreciated capital cost going negative; amounts and dates are given; days are counted
inclusively. 13(10), (11), (13), (15), (18) to (20) (vessels and property before 1975) are obsolete.
-/

namespace Canteen.ITA.VesselClasses

open Canteen

/-! ## The pandemic pause, 13(4.01) -/

def pausedDays (start finish : Date) : Nat :=
  let s := max start.toDays (⟨2020, 3, 15⟩ : Date).toDays
  let e := min finish.toDays (⟨2022, 3, 12⟩ : Date).toDays
  if e < s then 0 else e - s + 1

/-- (4.01): the 13(4)(c)(ii) deadline, extended by the paused days. -/
def extendedDeadline (disposed deadline : Date) : Date := deadline.addDays (pausedDays disposed deadline)

/-! ## Vessels, 13(14), (16), (17) -/

structure Vessel where
  /-- Undepreciated capital cost of the vessel's class and of its separate conversion class ((14)). -/
  vesselClassUcc : Cents
  conversionUcc : Cents := 0
  /-- The proceeds to credit (capital cost at most). -/
  proceeds : Cents
  /-- (16): elected into another vessel class, with its undepreciated capital cost. -/
  electedInto : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- (17): on the disposition, the conversion class joins the vessel's class. -/
def Vessel.mergedUcc (v : Vessel) : Cents := v.vesselClassUcc + v.conversionUcc

/-- The recapture for the year. -/
def Vessel.recapture (v : Vessel) : Cents :=
  match v.electedInto with
  | some other => (v.proceeds - v.mergedUcc) - other
  | none => v.proceeds - v.mergedUcc

/-- (16): the other class's undepreciated capital cost after the transferred proceeds. -/
def Vessel.otherClassUcc (v : Vessel) : Option Cents := v.electedInto.map fun other => other - (v.proceeds - v.mergedUcc)

theorem election_helps (v : Vessel) (o : Cents) : ({ v with electedInto := some o } : Vessel).recapture ≤
    ({ v with electedInto := none } : Vessel).recapture := by
  simp [Vessel.recapture, Vessel.mergedUcc]

theorem conversion_shelters (v : Vessel) (h : v.electedInto = none) : v.recapture = v.proceeds - (v.vesselClassUcc + v.conversionUcc) := by
  simp [Vessel.recapture, Vessel.mergedUcc, h]

def explain (v : Vessel) : Finding :=
  ⟨decide (0 < v.recapture),
    [⟨s!"Recapture on the vessel: {formatCents v.recapture}.", "ITA 13(1), (16), (17)"⟩], []⟩

end Canteen.ITA.VesselClasses
