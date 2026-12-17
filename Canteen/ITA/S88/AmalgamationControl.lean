import Canteen.Core.Date
import Canteen.ITA.S88.ControlTime

/-!
# Subsection 88(4): an amalgamation is not an acquisition of control, for the bump

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-4.txt`):

**88(4)** For 88(1)(c), (c.2), (d) and (d.2) (and, for greater certainty, (c.3) to (c.8) and (d.3)): (a) subject to
(c), control of a corporation is deemed not acquired because of an amalgamation; (b) the corporation formed on an
amalgamation is deemed the same corporation as, and a continuation of, each predecessor; and (c) on an 87(9)
amalgamation (a triangular amalgamation, where the parent's shares are issued to the predecessors' shareholders),
control of a predecessor the parent did not control before the amalgamation is deemed acquired by the parent
immediately before it.

So when a parent later winds up (or amalgamates with) an amalgamated subsidiary, the bump looks through the
amalgamation: each property's value is taken when the parent last acquired control of the predecessor that held it,
and a triangular amalgamation that brings in a corporation from outside counts as acquiring it just before.

The events affecting one predecessor (or the corporation that continues it) are given in time order; the
acquisitions of control follow `ControlTime` (88(1)(d.2), (d.3)).
-/

namespace Canteen.ITA.AmalgamationControl

open Canteen ControlTime

/-- An event in the history of the subsidiary (or of the predecessor that held the property). -/
inductive Event where
  /-- An acquisition of control (88(1)(d.2), (d.3) as in `ControlTime`). -/
  | acquired (a : Acquisition)
  /-- An amalgamation on `at_`; `triangular` for one described in 87(9), and `parentControlledBefore` whether the
  parent controlled this predecessor before it. -/
  | amalgamated (at_ : Date) (triangular : Bool) (parentControlledBefore : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- (4)(c): the amalgamation is deemed an acquisition of control of this predecessor, immediately before it. -/
def deemedAcquisition (triangular parentControlledBefore : Bool) : Bool := triangular && !parentControlledBefore

/-- One step: (4)(a), (b) carry the time through an amalgamation; (4)(c) sets it for a triangular one bringing in a
predecessor the parent did not control. -/
def step (prev : Option Date) : Event → Option Date
  | .acquired a => some (deemedTime prev a)
  | .amalgamated at_ t c => if deemedAcquisition t c then some at_ else prev

/-- When the parent is deemed to have last acquired control, over the history (oldest first). -/
def lastAcquired (events : List Event) : Option Date := events.foldl step none

/-- (4)(a): whether an event is (deemed) an acquisition of control. -/
def isAcquisition : Event → Bool
  | .acquired _ => true
  | .amalgamated _ t c => deemedAcquisition t c

def explain (events : List Event) : String :=
  match lastAcquired events with
  | some d => s!"Control is deemed last acquired on {d} (an ordinary amalgamation is not an acquisition of control, " ++
      "and the amalgamated corporation continues each predecessor; ITA 88(4))."
  | none => "Control has not been acquired (ITA 88(4)(a))."

/-! ## Truths -/

/-- (4)(a), (b): an ordinary amalgamation changes nothing. -/
theorem ordinary_keeps (p : Option Date) (d : Date) (c : Bool) : step p (.amalgamated d false c) = p := by
  simp [step, deemedAcquisition]

/-- (4)(c) applies only where the parent did not control the predecessor before: otherwise nothing changes. -/
theorem controlled_keeps (p : Option Date) (d : Date) (t : Bool) : step p (.amalgamated d t true) = p := by
  simp [step, deemedAcquisition]

/-- (4)(c): a triangular amalgamation bringing in a predecessor the parent did not control is an acquisition, then. -/
theorem triangular_new (p : Option Date) (d : Date) : step p (.amalgamated d true false) = some d := by
  simp [step, deemedAcquisition]

/-- Amalgamations appended to a history change nothing unless (4)(c) applies. -/
theorem append_ordinary (es : List Event) (d : Date) (c : Bool) :
    lastAcquired (es ++ [.amalgamated d false c]) = lastAcquired es := by
  simp [lastAcquired, List.foldl_append, step, deemedAcquisition]

end Canteen.ITA.AmalgamationControl
