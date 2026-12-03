import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 13(26) to (32): available-for-use rules

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-13-26-32.txt`):

**13(26)** No capital cost allowance (the cost is kept out of undepreciated capital cost) until the property becomes
available for use. **(27)** Property other than a building becomes available for use at the earliest of (a) first use to
earn income, (b) the start of the first taxation year beginning more than 357 days after the end of the year it was
acquired in (the *two-year rolling start*), (c) immediately before its disposition, (d) delivery when capable of producing
a saleable product or service, (e) installation of pollution control equipment, (f) for a listed corporation, the end of
the year it first books depreciation, (g) farming or fishing property delivered and capable, (h) vehicles, aircraft and
vessels when licensed, (i) spare parts when the property they replace became available, (j) offshore gravity base
structures, and (k) replacement property for an earlier property. **(28)** A building: (a) all or substantially all of
it first used for its purpose, (b) construction complete, (c) the two-year rolling start, (d) before disposition, (e)
replacement property; each renovation or addition is a separate building.

**13(29)** A long-term project election: at the end of each year, the cost of the project's property (not rental
buildings) acquired before the end of the last year ending more than 357 days before, and still not available for use,
less what this subsection has already made available, becomes available for use. **(30)** Property acquired from a
non-arm's length person (or in a butterfly reorganization) that was available for use to it is available for use on
acquisition; **(31)** and for the rolling start, the transferor's acquisition time is the taxpayer's. **(32)** Rent paid
to a non-arm's length lessor before the property would have been available for use, less rent received for it, becomes
a Class 13 capital cost rather than a deduction.

Times are day ordinals; years run from their first to their last day inclusive.
-/

namespace Canteen.ITA.AvailableForUse

structure Year where
  first : Nat
  last : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (27)(b), (28)(c): the start of the first taxation year beginning more than 357 days after the end of the year in which
the property was acquired. -/
def rollingStart (years : List Year) (acquired : Nat) : Option Nat := do
  let y ← years.find? fun y => y.first ≤ acquired && acquired ≤ y.last
  let next ← years.find? fun z => y.last + 357 < z.first
  pure next.first

/-- The events of (27) and (28), as the days they happened (if they have). -/
structure Property where
  acquired : Nat
  building : Bool := false
  /-- (27)(a): first used to earn income; (28)(a): all or substantially all of the building first used for its purpose. -/
  firstUsed : Option Nat := none
  /-- (27)(c), (28)(d). -/
  disposed : Option Nat := none
  /-- (27)(d): delivered and capable of producing a saleable product or service. -/
  deliveredCapable : Option Nat := none
  /-- (27)(e), (g), (h), (i), (j), (k), (f): the day the particular test is met, where it applies. -/
  specialTest : Option Nat := none
  /-- (28)(b): construction complete; (28)(e): the replacement rule. -/
  constructionComplete : Option Nat := none
  replacement : Option Nat := none
  /-- (30): acquired from a non-arm's length person (or in a butterfly) for whom it was available for use. -/
  nonArmsLengthAvailable : Bool := false
  /-- (31): acquired from a non-arm's length person (or in a butterfly) who acquired it on this day. -/
  transferorAcquired : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

def earliest : List (Option Nat) → Option Nat
  | [] => none
  | none :: xs => earliest xs
  | some a :: xs => match earliest xs with
    | none => some a
    | some b => some (min a b)

/-- 13(27), (28), (30), (31): the day the property becomes available for use, given the taxation years. -/
def Property.availableForUse (p : Property) (years : List Year) : Option Nat :=
  if p.nonArmsLengthAvailable then some p.acquired else
  let rolling := rollingStart years (p.transferorAcquired.getD p.acquired)
  if p.building then
    earliest [p.firstUsed, p.constructionComplete, rolling, p.disposed, p.replacement]
  else
    earliest [p.firstUsed, rolling, p.disposed, p.deliveredCapable, p.specialTest, p.replacement]

/-- 13(26): the capital cost that enters undepreciated capital cost by the end of a year. -/
def uccAddition (cost : Cents) (available : Option Nat) (yearLast : Nat) : Cents :=
  match available with
  | some d => if d ≤ yearLast then cost else 0
  | none => 0

/-- 13(29): over the inclusion years, the cost of the project's property eligible under (c) each year (acquired early
enough and still not otherwise available for use); returns the cost made available each year. -/
def projectSchedule : Cents → List Cents → List Cents
  | _, [] => []
  | already, c :: cs => let now := c - already; now :: projectSchedule (already + now) cs

/-- 13(32): rent paid to a non-arm's length lessor before the property would have been available for use, less rent
received for it: a Class 13 capital cost. -/
def leaseCost (rentPaid rentReceived : Cents) : Cents := rentPaid - rentReceived

def explain (p : Property) (years : List Year) : Finding :=
  ⟨(p.availableForUse years).isSome, [⟨match p.availableForUse years with
      | some d => s!"Available for use on day {d}."
      | none => "Not yet available for use: no capital cost allowance.", "ITA 13(26)-(31)"⟩], []⟩

/-! ## Truths -/

theorem earliest_le : ∀ (xs : List (Option Nat)) (a : Nat), some a ∈ xs → ∃ b, earliest xs = some b ∧ b ≤ a
  | [], _, h => by cases h
  | x :: xs, a, h => by
    rcases List.mem_cons.mp h with h | h
    · subst h
      simp only [earliest]
      split
      · exact ⟨a, rfl, Nat.le_refl _⟩
      · exact ⟨_, rfl, Nat.min_le_left _ _⟩
    · obtain ⟨b, hb, hle⟩ := earliest_le xs a h
      cases x with
      | none => exact ⟨b, by simp [earliest, hb], hle⟩
      | some c => exact ⟨min c b, by simp [earliest, hb], Nat.le_trans (Nat.min_le_right _ _) hle⟩

/-- Never later than the rolling start. -/
theorem by_rolling_start (p : Property) (years : List Year) (d : Nat)
    (h : rollingStart years (p.transferorAcquired.getD p.acquired) = some d) (hn : p.nonArmsLengthAvailable = false) :
    ∃ e, p.availableForUse years = some e ∧ e ≤ d := by
  unfold Property.availableForUse
  simp only [hn, h, Bool.false_eq_true, ite_false]
  split
  · refine earliest_le _ d ?_; simp
  · refine earliest_le _ d ?_; simp

/-- Never later than the disposition. -/
theorem by_disposition (p : Property) (years : List Year) (d : Nat) (h : p.disposed = some d) (hn : p.nonArmsLengthAvailable = false) :
    ∃ e, p.availableForUse years = some e ∧ e ≤ d := by
  unfold Property.availableForUse
  simp only [hn, h, Bool.false_eq_true, ite_false]
  split
  · refine earliest_le _ d ?_; simp
  · refine earliest_le _ d ?_; simp

/-- 13(30): available on acquisition. -/
theorem non_arms_length (p : Property) (years : List Year) (h : p.nonArmsLengthAvailable = true) :
    p.availableForUse years = some p.acquired := by
  simp [Property.availableForUse, h]

private theorem catch_up (a c : Nat) : a + (c - a) = max a c := by omega

/-- 13(29): what has been made available always equals the largest eligible cost so far: never more than is eligible. -/
theorem project_total : ∀ (a : Cents) (cs : List Cents), a + (projectSchedule a cs).sum = cs.foldl max a
  | a, [] => by simp [projectSchedule]
  | a, c :: cs => by
    simp only [projectSchedule, List.sum_cons, List.foldl_cons]
    rw [← Nat.add_assoc, catch_up, project_total]

end Canteen.ITA.AvailableForUse
