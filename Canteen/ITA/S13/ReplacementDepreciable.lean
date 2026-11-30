import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.Core.Date

/-!
# Subsections 13(4), (4.1) and 44(1.1), (2), (4) to (6): replacement of depreciable property, and its timing

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-4-44-2-6.txt`):

**13(4)** Where depreciable property (the former property) is disposed of (a) involuntarily (expropriated, stolen,
destroyed: proceeds of the kinds in 13(21) "proceeds of disposition" (b) to (d)) or (b) as a former business property,
and the taxpayer elects in the year it acquires a replacement: (c) the proceeds otherwise credited to the class are
reduced by the lesser of (i) their excess over the class's undepreciated capital cost immediately before (the
recapture), and (ii) the amount used to acquire, within the time (for (a), the later of the end of the second
following year and 24 months after the initial year; otherwise the first and 12 months), a replacement of a
prescribed class; and (d) that reduction is deemed proceeds of a disposition in the replacement's class, at the later
of the replacement's acquisition and the former property's disposition. **13(4.1)** A replacement is one (a) reasonably
acquired to replace the former property, (a.1) put to the same or a similar use, (b) for the same or a similar
business, and (c), (d) taxable Canadian property where the former property was (not treaty-protected, if it was not).

**44(1.1)** For property transferred to a child under 73(3), the 44(1)(e)(iii) reserve is read with 1/10 and 9 for 1/5
and 4. **44(2)** For involuntary dispositions, the property is disposed of, and the proceeds receivable, at the earliest
of (a) agreeing to full compensation, (b) the compensation being finally determined, (c) two years after the loss
without proceedings, (d) a disposition deemed by 70 or 128.1(4)(b), and (e) for a corporation (not an 88(1)
subsidiary), immediately before its winding-up. **44(4)** An election under 44(1) is one under 13(4), and the reverse.
**(5)** Replacement property for 44(1), as in 13(4.1). **44(6)** For a former business property that is a building and
its land, the gain on one part may be elected to be proceeds of the other.

Whether a property is a replacement (13(4.1), 44(5)), its kind, and the election are facts; the reasonableness in (a) is
a judgment call. The amount used to acquire the replacement in time is given (with the deadline, as in
`ReplacementProperty`, the taxpayer's). 13(4.2), (4.3) and 44(7) are not encoded.
-/

namespace Canteen.ITA.ReplacementDepreciable

inductive Kind where
  /-- (a): proceeds of an involuntary disposition (13(21) "proceeds of disposition" (b) to (d)). -/
  | involuntary
  /-- (b): a former business property. -/
  | formerBusinessProperty
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 13(4.1): the replacement tests. -/
structure Replacement where
  toReplace : Answer := .fact true
  sameUse : Bool := true
  sameBusiness : Bool := true
  /-- (c), (d): taxable Canadian property (not treaty-protected) where the former property was. -/
  tcpMatches : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Replacement.qualifies (r : Replacement) : Bool := r.toReplace.value && r.sameUse && r.sameBusiness && r.tcpMatches

structure Facts where
  kind : Kind
  /-- The proceeds otherwise credited to the class (F or G in 13(21) "undepreciated capital cost"). -/
  proceeds : Cents
  /-- The class's undepreciated capital cost immediately before the disposition. -/
  ucc : Cents
  replacement : Replacement := {}
  /-- (c)(ii): the amount used to acquire the replacement within the time. -/
  usedInTime : Cents
  elected : Bool := true
  deriving Repr, DecidableEq, Inhabited

def applies (f : Facts) : Bool := f.kind != .other && f.replacement.qualifies && f.elected

/-- (c)(i): the recapture otherwise. -/
def recapture (f : Facts) : Cents := f.proceeds - f.ucc

/-- (c): the reduction in the proceeds credited to the former class. -/
def reduction (f : Facts) : Cents := if applies f then min (recapture f) f.usedInTime else 0

/-- The proceeds credited to the former class. -/
def creditedProceeds (f : Facts) : Cents := f.proceeds - reduction f

/-- (d): the amount credited to the replacement's class. -/
def replacementCredit (f : Facts) : Cents := reduction f

/-! ## 44(2): when an involuntary disposition happens -/

structure Timing where
  /-- When the property was lost, destroyed or taken. -/
  lostOn : Date
  /-- (a): the day full compensation is agreed, if it is. -/
  agreedOn : Option Date := none
  /-- (b): the day compensation is finally determined in proceedings, if any are taken. -/
  determinedOn : Option Date := none
  /-- (c): proceedings were taken within two years. -/
  proceedingsTaken : Bool := false
  /-- (d), (e): a disposition deemed by 70 or 128.1(4)(b), or a winding-up. -/
  otherEvent : Option Date := none
  deriving Repr, DecidableEq, Inhabited

def earliest (ds : List Date) : Option Date := ds.foldl (fun acc d => match acc with
  | none => some d
  | some a => if d.before a then some d else some a) none

/-- 44(2): the time of disposition. -/
def Timing.disposedOn (t : Timing) : Option Date :=
  let twoYears : Option Date := if t.proceedingsTaken then none else some ⟨t.lostOn.year + 2, t.lostOn.month, t.lostOn.day⟩
  earliest ([t.agreedOn, t.determinedOn, twoYears, t.otherEvent].filterMap id)

/-! ## 44(6): building and land -/

/-- 44(6): moving an elected part of one part's gain to the other part's proceeds. -/
def reallocate (proceedsA acbA proceedsB : Cents) (elected : Cents) : Cents × Cents :=
  let moved := min elected (proceedsA - acbA)
  (proceedsA - moved, proceedsB + moved)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨applies f, [
    if applies f then
      ⟨s!"Of the {c (recapture f)} recapture, {c (reduction f)} is deferred by the {c f.usedInTime} spent on the replacement: " ++
        s!"{c (creditedProceeds f)} is credited to the former class, and {c (replacementCredit f)} to the replacement's.", "ITA 13(4)(c), (d)"⟩
    else ⟨"No 13(4) election on a replacement for an involuntary disposition or a former business property: the recapture stands.", "ITA 13(4)"⟩],
    f.replacement.toReplace.judgments⟩

/-! ## Truths -/

/-- (c): never more deferred than the recapture. -/
theorem reduction_le_recapture (f : Facts) : reduction f ≤ recapture f := by
  unfold reduction; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- (c)(ii): never more deferred than was spent on the replacement. -/
theorem reduction_le_spent (f : Facts) : reduction f ≤ f.usedInTime := by
  unfold reduction; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

private theorem shift (p r : Nat) (h : r ≤ p) : p - r + r = p := by omega

private theorem move (pa m pb : Nat) (h : m ≤ pa) : pa - m + (pb + m) = pa + pb := by omega

/-- (d): the deferral moves the amount between classes; the total credited is unchanged. -/
theorem conserved (f : Facts) (h : reduction f ≤ f.proceeds) : creditedProceeds f + replacementCredit f = f.proceeds :=
  shift _ _ h

/-- 44(6): the total proceeds of the two parts are unchanged. -/
theorem reallocate_total (pa aa pb e : Cents) (h : min e (pa - aa) ≤ pa) :
    (reallocate pa aa pb e).1 + (reallocate pa aa pb e).2 = pa + pb := by
  simp only [reallocate]; exact move _ _ _ h

end Canteen.ITA.ReplacementDepreciable
