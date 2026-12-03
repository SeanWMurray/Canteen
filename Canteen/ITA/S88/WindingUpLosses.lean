import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 88(1.1) and (1.2): a subsidiary's losses on its winding-up into its parent

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-1.1-1.2.txt`):

**88(1.1)** When a Canadian corporation is wound up into another Canadian corporation that owned at least 90% of the
shares of each class (the rest held by persons at arm's length with the parent), its non-capital, farm, restricted farm
and limited partnership losses and its restricted interest and financing expense, to the extent (a) it had not deducted
them and (b) they would have been deductible by it in a year beginning after the winding-up began, are (c), (d), (d.1),
(d.2), (d.3) the parent's, from the same business or source, for the parent's taxation year in which the subsidiary's
loss year ended; never deductible in a parent year that began before the winding-up began. **(e)** If control of the
parent is acquired after the winding-up began, or control of the subsidiary at any time, losses and expenses for years
ending before then are deductible in later years only to the extent of the parent's income from the loss business (and
similar businesses), carried on for profit throughout the year; other losses not at all. **(f), (g)** The parent may
elect to treat a loss that would be its loss for a year beginning after the winding-up began as its loss for its
immediately preceding year (so it can be used in that year).

**88(1.2)** The subsidiary's net capital losses pass to the parent in the same way, except that (c) after either
acquisition of control none are deductible.

Taxation years are identified by their last day (yyyymmdd); the parent's years are given in order. Carry-forward and
carry-back periods are those of 111(1): 20 and 3 years for non-capital and farm losses, indefinite forward and 3 back for
net capital losses; limited partnership losses and restricted interest and financing expense carry only forward.
-/

namespace Canteen.ITA.WindingUpLosses

inductive Kind where
  | business
  /-- A non-capital loss from property or another source, or 110.5. -/
  | otherSource
  | farm
  | restrictedFarm
  | limitedPartnership
  /-- Restricted interest and financing expense (18.2), from a business. -/
  | rifeBusiness
  | rifeOther
  | netCapital
  deriving Repr, DecidableEq

/-- 111(1): the years forward (none means no limit) and back a loss may be carried. -/
def Kind.forward : Kind → Option Nat
  | .business | .otherSource | .farm | .restrictedFarm => some 20
  | _ => none

def Kind.back : Kind → Nat
  | .business | .otherSource | .farm | .restrictedFarm | .netCapital => 3
  | _ => 0

/-- 88(1.1)(e), (1.2)(c): whether the loss survives an acquisition of control (only by streaming, for these). -/
def Kind.streamed : Kind → Bool
  | .business | .farm | .rifeBusiness => true
  | _ => false

/-- Losses that (e) and (1.2)(c) leave untouched. -/
def Kind.unrestricted : Kind → Bool
  | .restrictedFarm | .limitedPartnership => true
  | _ => false

structure Loss where
  kind : Kind
  /-- The last day of the subsidiary's loss year. -/
  yearEnd : Nat
  amount : Cents
  /-- (a): deducted by the subsidiary. -/
  deducted : Cents := 0
  /-- (b): would still have been deductible by the subsidiary after the winding-up began. -/
  deductible : Bool := true
  deriving Repr

structure WindUp where
  bothCanadian : Bool
  /-- Each class: the parent's shares and the shares issued. -/
  classes : List (Nat × Nat)
  othersArmsLength : Bool
  /-- The day the winding-up began. -/
  commenced : Nat
  /-- The last days of the parent's taxation years, in order. -/
  parentYearEnds : List Nat
  /-- (f), (g), (1.2)(d). -/
  electPreceding : Bool := false
  /-- When control of the parent (after the winding-up began) or of the subsidiary was acquired. -/
  controlAcquired : Option Nat := none
  deriving Repr

def WindUp.qualifies (w : WindUp) : Bool :=
  w.bothCanadian && w.othersArmsLength && !w.classes.isEmpty && w.classes.all (fun (p, t) => decide (9 * t ≤ 10 * p))

/-- The index of the parent's year ending in or after a day. -/
def yearIndex (ends : List Nat) (d : Nat) : Nat := (ends.takeWhile (· < d)).length

/-- Whether the parent's year with this index began after the winding-up began. -/
def WindUp.beganAfter (w : WindUp) (j : Nat) : Bool :=
  match j with
  | 0 => false
  | j + 1 => decide (w.commenced ≤ w.parentYearEnds.getD j 0)

/-- (c), (d), (1.2): the parent's year (by index) for which the loss is the parent's, after any (f) election. -/
def WindUp.lossYear (w : WindUp) (l : Loss) : Nat :=
  let k := yearIndex w.parentYearEnds l.yearEnd
  if w.electPreceding && w.beganAfter k then k - 1 else k

/-- (a), (b): what passes. -/
def Loss.carried (l : Loss) : Cents := if l.deductible then l.amount - l.deducted else 0

/-- Whether the parent may deduct the loss in its year `j` at all (111(1) periods; never in a year that began before
the winding-up began). -/
def WindUp.inPeriod (w : WindUp) (l : Loss) (j : Nat) : Bool :=
  let k := w.lossYear l
  w.beganAfter j &&
    (if k < j then (match l.kind.forward with | some n => decide (j ≤ k + n) | none => true)
     else decide (j < k) && decide (k ≤ j + l.kind.back))

/-- The facts of the parent's year `j` used by (e). -/
structure ParentYear where
  index : Nat
  /-- Income from the loss business and similar businesses; and whether the business was carried on for profit
  throughout the year. -/
  businessIncome : Cents := 0
  forProfit : Bool := false
  deriving Repr

/-- (e), (1.2)(c): the loss is for a year ending before an acquisition of control that precedes the end of the year. -/
def WindUp.restricted (w : WindUp) (l : Loss) (y : ParentYear) : Bool :=
  match w.controlAcquired with
  | some t => decide (l.yearEnd < t) && decide (t ≤ w.parentYearEnds.getD y.index 0) && !l.kind.unrestricted
  | none => false

/-- The most of the loss the parent may deduct in the year (the caller tracks what is used). -/
def WindUp.deductible (w : WindUp) (l : Loss) (y : ParentYear) : Cents :=
  if !w.qualifies || !w.inPeriod l y.index then 0
  else if !w.restricted l y then l.carried
  else if l.kind.streamed && y.forProfit then min l.carried y.businessIncome
  else 0

/-! ## Results -/

theorem nonqualifying (w : WindUp) (l : Loss) (y : ParentYear) (h : w.qualifies = false) : w.deductible l y = 0 := by
  simp [WindUp.deductible, h]

theorem le_carried (w : WindUp) (l : Loss) (y : ParentYear) : w.deductible l y ≤ l.carried := by
  unfold WindUp.deductible
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · split
      · exact Nat.min_le_left _ _
      · exact Nat.zero_le _

/-- Never in the year the loss is attributed to. -/
theorem not_own_year (w : WindUp) (l : Loss) (y : ParentYear) (h : y.index = w.lossYear l) : w.deductible l y = 0 := by
  have : w.inPeriod l y.index = false := by
    simp [WindUp.inPeriod, h]
  simp [WindUp.deductible, this]

private theorem restricted_of (w : WindUp) (l : Loss) (y : ParentYear) (t : Nat) (hc : w.controlAcquired = some t)
    (h1 : l.yearEnd < t) (h2 : t ≤ w.parentYearEnds.getD y.index 0) (hu : l.kind.unrestricted = false) :
    w.restricted l y = true := by
  unfold WindUp.restricted
  rw [hc]
  simp only [decide_eq_true h1, decide_eq_true h2, hu, Bool.not_false, Bool.and_self]

/-- (e): after an acquisition of control, a streamed loss is deductible only against the business's income. -/
theorem streamed_le_income (w : WindUp) (l : Loss) (y : ParentYear) (t : Nat) (hc : w.controlAcquired = some t)
    (h1 : l.yearEnd < t) (h2 : t ≤ w.parentYearEnds.getD y.index 0) (hu : l.kind.unrestricted = false) :
    w.deductible l y ≤ y.businessIncome := by
  have hr := restricted_of w l y t hc h1 h2 hu
  unfold WindUp.deductible
  rw [hr]
  simp only [Bool.not_true, Bool.false_eq_true, ite_false]
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _

/-- (e), (1.2)(c): other-source losses and net capital losses do not survive it. -/
theorem lost (w : WindUp) (l : Loss) (y : ParentYear) (t : Nat) (hc : w.controlAcquired = some t)
    (h1 : l.yearEnd < t) (h2 : t ≤ w.parentYearEnds.getD y.index 0)
    (hk : l.kind = .otherSource ∨ l.kind = .netCapital ∨ l.kind = .rifeOther) : w.deductible l y = 0 := by
  have hu : l.kind.unrestricted = false := by rcases hk with hk | hk | hk <;> simp [hk, Kind.unrestricted]
  have hs : l.kind.streamed = false := by rcases hk with hk | hk | hk <;> simp [hk, Kind.streamed]
  have hr := restricted_of w l y t hc h1 h2 hu
  simp [WindUp.deductible, hr, hs]

/-- (f): the election never makes the loss later. -/
theorem election_earlier (w : WindUp) (l : Loss) :
    w.lossYear l ≤ yearIndex w.parentYearEnds l.yearEnd := by
  unfold WindUp.lossYear
  dsimp only
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

def explain (w : WindUp) : Finding :=
  ⟨w.qualifies, [⟨if w.qualifies then "The subsidiary's unused losses pass to the parent." else
    "Not a qualifying winding-up: the subsidiary's losses do not pass.", "ITA 88(1.1), (1.2)"⟩], []⟩

end Canteen.ITA.WindingUpLosses
