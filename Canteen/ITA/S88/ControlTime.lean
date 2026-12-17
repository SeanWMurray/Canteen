import Canteen.Core.Date

/-!
# Paragraphs 88(1)(d.1) to (d.3): when the parent last acquired control, for the bump

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-1-d.1-d.3.txt`):

**88(1)(d.1)** On an 88(1) winding-up, 84(2) (a winding-up dividend), ITAR 21, and 13(21.2) (for property the parent
acquires) do not apply. **(d.2)** For (c), (d) and (d.2), where an acquirer acquired control of the subsidiary from a
vendor with which it did not deal at arm's length (otherwise than only because of a 251(5)(b) right), the acquirer is
deemed to have last acquired control at the earlier of the time the vendor last acquired control (186(2), read for any
person) and the time the vendor is deemed by (d.2) to have. **(d.3)** Control acquired because of shares acquired on an
individual's death is deemed acquired immediately after the death from an arm's length person.

So, for the bump (the property's value when control was last acquired, and whether it was held since), control passes
down a chain of related owners from the first arm's length acquisition, or from a death. Amalgamations (88(4)) are in
`AmalgamationControl`.
-/

namespace Canteen.ITA.ControlTime

open Canteen

/-- One acquisition of control of the subsidiary, in time order. -/
structure Acquisition where
  at_ : Date
  /-- (d.2): from a vendor not dealing at arm's length with the acquirer. -/
  fromRelatedVendor : Bool := false
  /-- (d.3): because of shares acquired on an individual's death. -/
  onDeath : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (d.2), (d.3): the deemed time of each acquisition, given the previous one's. -/
def deemedTime : Option Date → Acquisition → Date
  | some prev, a => if a.fromRelatedVendor && !a.onDeath && prev.toDays ≤ a.at_.toDays then prev else a.at_
  | none, a => a.at_

/-- The time the last acquirer is deemed to have last acquired control, over the chain (oldest first). -/
def lastAcquired : List Acquisition → Option Date :=
  List.foldl (fun prev a => some (deemedTime prev a)) none

/-- (d.1): 84(2) does not apply on an 88(1) winding-up, nor 13(21.2) to property the parent acquires on it. -/
def windingUpDividend (under88_1 : Bool) : Bool := !under88_1

/-! ## Truths -/

/-- An arm's length acquisition is its own time. -/
theorem arms_length (p : Option Date) (a : Acquisition) (h : a.fromRelatedVendor = false) : deemedTime p a = a.at_ := by
  cases p <;> simp [deemedTime, h]

/-- (d.3): control acquired on a death starts afresh. -/
theorem death (p : Option Date) (a : Acquisition) (h : a.onDeath = true) : deemedTime p a = a.at_ := by
  cases p <;> simp [deemedTime, h]

/-- The deemed time is never later than the actual time. -/
theorem not_later (p : Option Date) (a : Acquisition) : (deemedTime p a).toDays ≤ a.at_.toDays := by
  cases p with
  | none => exact Nat.le_refl _
  | some prev =>
    simp only [deemedTime]; split
    · rename_i h; simp only [Bool.and_eq_true, decide_eq_true_eq] at h; exact h.2
    · exact Nat.le_refl _

end Canteen.ITA.ControlTime
