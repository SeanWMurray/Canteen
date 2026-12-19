import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Scholarships, fellowships, bursaries and prizes (56(1)(n), (3), (3.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-1-n-3-3.1.txt`):

**56(1)(n)** Scholarships, fellowships, bursaries and prizes for achievement in one's field (other than employment or
business receipts, 56(1)(q) research grants and prescribed prizes) are income to the extent they exceed the scholarship
exemption. **56(3)** The exemption is (a) awards received in connection with enrolment in a program for which the
taxpayer is a qualifying student in the year, the year before or the year after, or in elementary or secondary school;
plus (b) for awards to produce a literary, dramatic, musical or artistic work, the lesser of the award and the year's
expenses to fulfil its conditions (excluding personal expenses other than travel, meals and lodging away from home,
reimbursable expenses and expenses otherwise deductible); plus (c) the lesser of $500 and the rest. **(3.1)** (a) An
award is in connection with enrolment only to the extent it is reasonably intended to support it; (b) for a part-time
qualifying student (118.6(1) (a)(ii)), the exempt amount is limited to the program's tuition and materials for the
claim year.

Whether an award supports enrolment, the student's status and the expenses are given.
-/

namespace Canteen.ITA.Scholarships

open Canteen

inductive Kind where
  /-- In connection with enrolment as a full-time qualifying student, or in elementary or secondary school. -/
  | fullTime
  /-- In connection with enrolment as a part-time qualifying student. -/
  | partTime
  /-- To produce an artistic work. -/
  | artistic
  /-- Any other award or prize. -/
  | other
  deriving Repr, DecidableEq, Inhabited

structure Award where
  amount : Cents
  kind : Kind
  /-- (3.1)(a): the part reasonably intended to support the enrolment. -/
  supporting : Option Cents := none
  /-- (3.1)(b): tuition and materials for the part-time program in the claim year. -/
  tuitionAndMaterials : Cents := 0
  /-- (3)(b): qualifying expenses to fulfil an artistic award's conditions. -/
  expenses : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The part of an award exempt under 56(3)(a) or (b). -/
def specificExemption (a : Award) : Cents :=
  match a.kind with
  | .fullTime => min a.amount (a.supporting.getD a.amount)
  | .partTime => min (min a.amount (a.supporting.getD a.amount)) a.tuitionAndMaterials
  | .artistic => min a.amount a.expenses
  | .other => 0

def total (as : List Award) : Cents := (as.map Award.amount).sum

/-- 56(3): the scholarship exemption. -/
def exemption (as : List Award) : Cents :=
  let specific := (as.map specificExemption).sum
  specific + min 50000 (total as - specific)

/-- 56(1)(n): the inclusion. -/
def inclusion (as : List Award) : Cents := total as - exemption as

def explain (as : List Award) : Finding :=
  let c := formatCents
  ⟨inclusion as > 0,
    [⟨s!"Awards {c (total as)}; exemption {c (exemption as)}.", "ITA 56(3), (3.1)"⟩,
      ⟨s!"Included {c (inclusion as)}.", "ITA 56(1)(n)"⟩],
    ["the student's status", "whether each award supports enrolment", "artistic expenses and tuition"]⟩

/-! ## Truths -/

/-- No award's exempt part exceeds the award. -/
theorem specific_le (a : Award) : specificExemption a ≤ a.amount := by
  unfold specificExemption; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Awards of $500 or less in all are never taxed. -/
theorem small (as : List Award) (h : total as ≤ 50000) : inclusion as = 0 := by
  have key : ∀ t s : Nat, t ≤ 50000 → t - (s + min 50000 (t - s)) = 0 := by intro t s h; omega
  exact key _ _ h

/-- A full-time student's supporting scholarships are entirely exempt. -/
theorem full_time (a : Award) (h : a.kind = .fullTime) (hs : a.supporting = none) : specificExemption a = a.amount := by
  simp [specificExemption, h, hs]

/-- `explain` concludes an inclusion exactly when there is one. -/
theorem explain_sound (as : List Award) : (explain as).conclusion = decide (inclusion as > 0) := rfl

end Canteen.ITA.Scholarships
