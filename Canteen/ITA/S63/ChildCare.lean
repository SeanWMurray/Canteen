import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 63: child care expenses

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-63.txt` and `statute/ITA-63-2.2-2.3-3.txt`):

* **63(1)** a taxpayer may deduct child care expenses paid for services in the year for an eligible child
  (receipted, not claimed by another, not reimbursed), up to (e) the lesser of 2/3 of earned income and
  the total of the annual child care expense amounts, less (f) what a higher-income supporting person
  deducted for the same children under 63(2).
* **63(2)** where the taxpayer's income exceeds that of a supporting person of the child (both computed
  without section 63 and 60(v.1) and (w)), the deduction is limited to the total periodic child care
  expense amounts times C: the weeks the supporting person was a student (full-time), incapable of caring
  for children because of infirmity, in prison, or separated, plus the months as a part-time student.
* **63(3)** "annual child care expense amount": $11,000 for a child eligible for the disability credit,
  $8,000 for a child under 7 at the end of the year, $5,000 otherwise; "periodic": 1/40 of it; "eligible
  child": a child of the taxpayer or spouse (or dependent on them, with income no more than 118(1.1) F),
  under 16 at any time in the year or dependent because of infirmity; "earned income": employment income,
  business income and the like.
* **63(3) "child care expense"**: an expense for child care in Canada for an eligible child (baby sitting, day nursery,
  boarding school or camp), (a) to let the taxpayer or a supporting person living with the child work, carry on a
  business, do funded research, or attend school (a program of 3 weeks or more, 10 hours a week or 12 hours a month),
  (b) provided by a Canadian resident who is not a parent of the child, a supporting person, a related minor, or a
  person for whom a 118 credit is claimed; but not (c) boarding school or camp costs beyond the periodic amount for
  each week the child attended, nor (d) medical expenses (118.2(2)), or medical, clothing, transport, education, or
  board and lodging costs. **"supporting person"**: a parent, the spouse or partner, or one who claimed a 118 credit
  for the child, who lived with the taxpayer in the year and within 60 days after it.
* **63(2.2), (2.3)** a student (a program of 3 weeks or more, 10 hours a week or 12 a month) with no supporting person,
  or with the higher income, who files the form, may deduct the least of (a) the child care expenses paid less the
  63(1) deduction, (b) 2/3 of income (without 63, 60(v.1) and (w)), (c) the periodic amounts times C: the weeks (as a
  full-time student) and other months (as a student) in which the taxpayer (and any supporting person) were students,
  (d) the annual amounts less the 63(1) deduction, and (e) with a supporting person, the 63(2)(b) amount less 2/3 of
  earned income.

The qualifying amount paid is given, or computed from expenses whose (a), (b) and (d) conditions are given, with (c)'s
weekly cap on boarding school and camp computed. The receipts and the 63(1)(c) and (d) exclusions are facts. The
amounts are not indexed. Section 64 is in `DisabilitySupports`.
-/

namespace Canteen.ITA.ChildCare

structure Child where
  /-- Age at the end of the year. -/
  age : Nat
  /-- (a): a person for whom the 118.3 disability amount may be deducted. -/
  disability : Bool := false
  /-- "eligible child" (d): dependent on the taxpayer or spouse, with a mental or physical infirmity. -/
  infirmDependant : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- "eligible child": under 16 at any time in the year (16 or younger at its end), or dependent and infirm. -/
def Child.eligible (c : Child) : Bool := c.age ≤ 16 || c.infirmDependant

/-- "annual child care expense amount". -/
def Child.annual (c : Child) : Cents :=
  if !c.eligible then 0 else if c.disability then 1100000 else if c.age < 7 then 800000 else 500000

/-- An expense paid for child care. -/
structure Expense where
  description : String
  amount : Cents
  child : Child
  /-- "child care expense" (a), (b), and not (d): for an eligible purpose, by a qualifying provider, and not medical,
  clothing, transport, education or board. -/
  qualifies : Bool := true
  /-- (c): at a boarding school or camp, for this many weeks. -/
  campWeeks : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- "child care expense" (c): boarding school or camp only up to the periodic amount for each week attended. -/
def Expense.qualifying (e : Expense) : Cents :=
  if !e.qualifies then 0 else match e.campWeeks with
    | some w => min e.amount (e.child.annual * w / 40)
    | none => e.amount

structure Facts where
  /-- Qualifying child care expenses paid for services in the year (besides `expenses`). -/
  paid : Cents
  children : List Child
  /-- The taxpayer's earned income for the year. -/
  earnedIncome : Cents
  /-- (f): deducted for these children by a higher-income supporting person under 63(2). -/
  deductedByOther : Cents := 0
  /-- 63(2): the taxpayer's income exceeds a supporting person's (both without 63, 60(v.1) and (w)). -/
  higherIncome : Bool := false
  /-- 63(2) C (i): weeks the supporting person was a full-time student, incapacitated, in prison or separated. -/
  weeks : Nat := 0
  /-- C (ii): other months the supporting person was a part-time student. -/
  months : Nat := 0
  /-- Expenses to test against "child care expense". -/
  expenses : List Expense := []
  /-- 63(2.2)(a), (c): the taxpayer was a student in the year, and filed the form. -/
  student : Bool := false
  /-- 63(2.2)(b), (2.3)(e): there is a supporting person of an eligible child. -/
  supportingPerson : Bool := true
  /-- 63(2.3)(b): income (without 63, 60(v.1) and (w)). -/
  income : Cents := 0
  /-- 63(2.3) C: the weeks in which the taxpayer (and any supporting person) were full-time students. -/
  studentWeeks : Nat := 0
  /-- 63(2.3) C: the other months in which they were students. -/
  studentMonths : Nat := 0
  deriving Repr, DecidableEq, Inhabited

def annualTotal (f : Facts) : Cents := (f.children.map Child.annual).sum

/-- The child care expenses paid. -/
def paidTotal (f : Facts) : Cents := f.paid + (f.expenses.map Expense.qualifying).sum

/-- 63(1)(e), (f). -/
def limit (f : Facts) : Cents := min (f.earnedIncome * 2 / 3) (annualTotal f) - f.deductedByOther

/-- 63(2)(b): A × C, A the periodic amounts (1/40 of the annual). -/
def higherIncomeLimit (f : Facts) : Cents := annualTotal f * (f.weeks + f.months) / 40

/-- The deduction under 63(1) (with 63(2)). -/
def deduction (f : Facts) : Cents :=
  let d := min (paidTotal f) (limit f)
  if f.higherIncome then min d (higherIncomeLimit f) else d

/-- 63(2.3): the least of (a) to (e). -/
def studentAmount (f : Facts) : Cents :=
  let a := paidTotal f - deduction f
  let b := f.income * 2 / 3
  let c := annualTotal f * (f.studentWeeks + f.studentMonths) / 40
  let d := annualTotal f - deduction f
  let e := if f.supportingPerson then higherIncomeLimit f - f.earnedIncome * 2 / 3 else a
  min a (min b (min c (min d e)))

/-- 63(2.2): a student with no supporting person, or with the higher income. -/
def studentDeduction (f : Facts) : Cents :=
  if f.student && (!f.supportingPerson || f.higherIncome) then studentAmount f else 0

/-- 63(1) and (2.2) together. -/
def total (f : Facts) : Cents := deduction f + studentDeduction f

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [
    ⟨s!"The annual child care expense amounts for the eligible children total {c (annualTotal f)}; two-thirds of earned income " ++
      s!"is {c (f.earnedIncome * 2 / 3)}.", "ITA 63(1)(e); 63(3)"⟩] ++
    (if f.higherIncome then
      [⟨s!"The taxpayer has the higher income: the deduction is limited to 1/40 of those amounts for each of {f.weeks + f.months} " ++
        s!"weeks and months, {c (higherIncomeLimit f)}.", "ITA 63(2)"⟩] else []) ++
    [⟨s!"Of {c (paidTotal f)} paid, {c (deduction f)} is deductible.", "ITA 63(1)"⟩] ++
    (if studentDeduction f > 0 then
      [⟨s!"As a student, a further {c (studentDeduction f)}.", "ITA 63(2.2), (2.3)"⟩] else []), []⟩

/-! ## Truths -/

/-- Never more than what was paid, nor more than two-thirds of earned income. -/
theorem deduction_le (f : Facts) : deduction f ≤ paidTotal f ∧ deduction f ≤ f.earnedIncome * 2 / 3 := by
  have h1 : min (paidTotal f) (limit f) ≤ paidTotal f := Nat.min_le_left _ _
  have h2 : min (paidTotal f) (limit f) ≤ f.earnedIncome * 2 / 3 :=
    Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _))
  unfold deduction; simp only
  split
  · exact ⟨Nat.le_trans (Nat.min_le_left _ _) h1, Nat.le_trans (Nat.min_le_left _ _) h2⟩
  · exact ⟨h1, h2⟩

/-- The higher-income spouse deducts nothing while the other is at home: no weeks, no months. -/
theorem higher_income_nil (f : Facts) (h : f.higherIncome = true) (hw : f.weeks = 0) (hm : f.months = 0) : deduction f = 0 := by
  simp [deduction, higherIncomeLimit, h, hw, hm]

private theorem add_sub_le (d x p : Nat) (h : d ≤ p) (hx : x ≤ p - d) : d + x ≤ p := by omega

/-- 63(2.2): the student deduction never exceeds what the 63(1) deduction left. -/
theorem studentDeduction_le (f : Facts) : studentDeduction f ≤ paidTotal f - deduction f := by
  unfold studentDeduction studentAmount; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Together, never more than what was paid. -/
theorem total_le (f : Facts) : total f ≤ paidTotal f :=
  add_sub_le _ _ _ (deduction_le f).1 (studentDeduction_le f)

/-- "child care expense" (c): a camp counts for no more than the periodic amount per week. -/
theorem camp_le (e : Expense) (w : Nat) (h : e.campWeeks = some w) : e.qualifying ≤ e.child.annual * w / 40 := by
  unfold Expense.qualifying; split
  · exact Nat.zero_le _
  · rw [h]; exact Nat.min_le_right _ _

end Canteen.ITA.ChildCare
