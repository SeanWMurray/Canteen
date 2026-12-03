import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 1100(0.1), (0.2) and 1104(3.1) to (3.3): immediate expensing

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-0.1-1104-3.1-3.3.txt`):

**1104(3.1) "eligible person or partnership"** a CCPC throughout the year, an individual (not a trust) resident in Canada
throughout the year, or a Canadian partnership of them. **"immediate expensing property"** property of a prescribed class
other than Classes 1 to 6, 14.1, 17, 47, 49 and 51, acquired after April 18, 2021 (a CCPC) or 2021 (others), available
for use before 2024 (before 2025 for individuals and partnerships of them), and new, or not acquired from a non-arm's
length person or with a deemed allowance. **"designated immediate expensing property"** such property available for use
in the year and designated in the prescribed form.

**1100(0.1)** The eligible person deducts the least of (a) its immediate expensing limit, (b) the undepreciated capital
cost of its designated immediate expensing property at year end (before other deductions), and (c) for an eligible person
that is not a CCPC, its income from the business or property using the property. **(0.2)** The deduction comes off the
class first. **1104(3.2), (3.3)** The limit is $1,500,000, nil if associated (256, as (3.6) modifies it) unless the
associated group assigns percentages totalling no more than 100%.

The undepreciated capital cost of the designated property, income and association are given.
-/

namespace Canteen.ITA.ImmediateExpensing

inductive Person where
  | ccpc
  | individual
  /-- A Canadian partnership of eligible persons; whether all its members are individuals throughout the year. -/
  | partnership (allIndividuals : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- "immediate expensing property": its class and dates (year and month acquired, year available for use), and whether
it is new or acquired at arm's length without a deemed allowance. -/
structure Property where
  cls : Nat
  acquiredYear : Nat
  acquiredMonth : Nat
  acquiredDay : Nat := 1
  availableYear : Nat
  newOrArmsLength : Bool := true
  ucc : Cents
  deriving Repr, DecidableEq, Inhabited

def excludedClasses : List Nat := [1, 2, 3, 4, 5, 6, 14, 17, 47, 49, 51]

/-- 1104(3.1) "immediate expensing property" (class 14.1 is given as 14). -/
def Property.eligible (who : Person) (p : Property) : Bool :=
  !excludedClasses.contains p.cls && p.newOrArmsLength &&
  (match who with
    | .ccpc => (p.acquiredYear > 2021 || (p.acquiredYear == 2021 && (p.acquiredMonth > 4 || (p.acquiredMonth == 4 && p.acquiredDay > 18))))
        && p.availableYear < 2024
    | .individual => p.acquiredYear > 2021 && p.availableYear < 2025
    | .partnership allIndividuals => p.acquiredYear > 2021 && p.availableYear < (if allIndividuals then 2025 else 2024))

/-- 1104(3.2), (3.3): the limit, in cents. -/
def limit (associated : Bool) (assignedPct : Nat := 0) (totalPct : Nat := 100) : Cents :=
  if !associated then 150000000 else if totalPct ≤ 100 then 150000000 * assignedPct / 100 else 0

structure Facts where
  who : Person
  /-- The year's designated property (available for use in the year and designated). -/
  designated : List Property
  /-- The immediate expensing limit (`limit`). -/
  limit : Cents := 150000000
  /-- (c): for a person that is not a CCPC, the income from the business or property using the property. -/
  sourceIncome : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (b): the undepreciated capital cost of the eligible designated property. -/
def designatedUcc (f : Facts) : Cents := ((f.designated.filter (·.eligible f.who)).map (·.ucc)).sum

/-- 1100(0.1): the deduction. -/
def deduction (f : Facts) : Cents :=
  let d := min f.limit (designatedUcc f)
  if f.who == .ccpc then d else min d f.sourceIncome

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [⟨s!"Designated property of {c (designatedUcc f)}, a limit of {c f.limit}: {c (deduction f)} deducted.",
    "ITR 1100(0.1); 1104(3.1)-(3.3)"⟩], []⟩

/-! ## Truths -/

private theorem pct (a : Nat) (h : a ≤ 100) : 150000000 * a / 100 ≤ 150000000 := Nat.div_le_of_le_mul (by omega)

/-- At most $1,500,000 (with an assigned percentage of at most 100%). -/
theorem limit_le (associated : Bool) (a t : Nat) (ha : a ≤ 100) : limit associated a t ≤ 150000000 := by
  unfold limit
  split
  · exact Nat.le_refl _
  · split
    · exact pct a ha
    · exact Nat.zero_le _

/-- Never more than the limit nor the designated property's undepreciated capital cost. -/
theorem deduction_le (f : Facts) : deduction f ≤ f.limit ∧ deduction f ≤ designatedUcc f := by
  unfold deduction; simp only
  split
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · exact ⟨Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _), Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)⟩

/-- Buildings (Class 1) are never immediate expensing property. -/
theorem buildings_out (who : Person) (p : Property) (h : p.cls = 1) : p.eligible who = false := by
  simp [Property.eligible, excludedClasses, h]

end Canteen.ITA.ImmediateExpensing
