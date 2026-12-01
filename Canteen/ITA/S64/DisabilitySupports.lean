import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 64: the disability supports deduction

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-64.txt`):

**64** A taxpayer who files the prescribed form may deduct the lesser of (a) A − B: A the amounts paid in the year (i)
to enable the taxpayer to work, carry on a business actively, attend school, or do funded research, (ii) for one of the
listed supports (sign-language interpretation, captioning, devices for the blind or deaf, note-taking, voice recognition,
reading and tutoring services, attendant care in Canada, job coaching, Braille note-takers, page turners, and the
like), (iii) with receipts, and (iv) not claimed as medical expenses; B the reimbursements and other assistance anyone is
entitled to for them (other than prescribed assistance, and assistance included in income and not deducted); and (b)
the total of (i) employment income (5, 6, 7, 56(1)(n), (o), (r)) and income from businesses carried on actively, and (ii)
for a student, the least of $15,000, $375 a week of attendance, and the rest of the taxpayer's income.

Whether each expense meets (i) to (iv) is given; the assistance, the incomes and the weeks are given. The amounts are
not indexed.
-/

namespace Canteen.ITA.DisabilitySupports

structure Facts where
  /-- A: the qualifying amounts paid in the year. -/
  paid : Cents
  /-- B: the reimbursements and assistance. -/
  assistance : Cents := 0
  /-- (b)(i): employment income and income from businesses carried on actively. -/
  earnedIncome : Cents
  /-- (b)(ii): weeks attending a designated educational institution or secondary school. -/
  studentWeeks : Nat := 0
  /-- (b)(ii)(C): income for the year (without section 64). -/
  income : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (b)(ii): the student allowance. -/
def studentAmount (f : Facts) : Cents :=
  if f.studentWeeks = 0 then 0 else min 1500000 (min (37500 * f.studentWeeks) (f.income - f.earnedIncome))

/-- (b): the income cap. -/
def cap (f : Facts) : Cents := f.earnedIncome + studentAmount f

/-- 64: the deduction. -/
def deduction (f : Facts) : Cents := min (f.paid - f.assistance) (cap f)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [⟨s!"Disability supports of {c f.paid}, less {c f.assistance} of assistance, up to earned income of {c f.earnedIncome}" ++
    (if studentAmount f > 0 then s!" and {c (studentAmount f)} as a student" else "") ++ s!": {c (deduction f)} deducted.", "ITA 64"⟩], []⟩

/-! ## Truths -/

/-- Never more than the supports paid, net of assistance. -/
theorem deduction_le_net (f : Facts) : deduction f ≤ f.paid - f.assistance := Nat.min_le_left _ _

/-- Not a student: never more than earned income. -/
theorem not_student (f : Facts) (h : f.studentWeeks = 0) : deduction f ≤ f.earnedIncome := by
  have : cap f = f.earnedIncome := by simp [cap, studentAmount, h]
  rw [← this]; exact Nat.min_le_right _ _

/-- (b)(ii): the student allowance never exceeds $15,000. -/
theorem student_le (f : Facts) : studentAmount f ≤ 1500000 := by
  unfold studentAmount; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

end Canteen.ITA.DisabilitySupports
