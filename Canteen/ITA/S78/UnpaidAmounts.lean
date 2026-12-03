import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 78: unpaid amounts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-78.txt`):

**78(1)** A deductible outlay or expense owing to a non-arm's length person (both when incurred and at the end of the
second following taxation year) and unpaid at the end of that second year is either (a) included in the debtor's income
for the third year, or (b) if the debtor and creditor file an agreement by the debtor's filing-due date for that third
year, deemed paid and received on the first day of that year (with 153 withholding as if paid), the creditor being deemed
to lend back the unpaid amount less what was withheld. **(3)** If the agreement is filed late, both apply, with (a)
including only 25%. **(2)** A corporation wound up before the end of the second year includes what it owed unpaid in its
year of winding-up.

**78(4)** Remuneration (salary, wages, pension benefits, retiring allowances; not reasonable vacation pay or a salary
deferral arrangement) unpaid 180 days after the end of the year in which it was incurred is deductible only in the year
paid. **(5)** Then 78(1) does not apply.

Years are counted from the year the expense was incurred (year 0). Amounts are given.
-/

namespace Canteen.ITA.UnpaidAmounts

inductive Agreement where
  | none
  /-- Filed by the debtor's filing-due date for the third year. -/
  | timely
  /-- Filed later (78(3)). -/
  | late
  deriving Repr, DecidableEq, Inhabited

structure Expense where
  amount : Cents
  /-- Owed to a non-arm's length person when incurred and at the end of the second following year. -/
  nonArmsLength : Bool
  /-- Paid by the end of the second following year. -/
  paidByYear2 : Cents := 0
  agreement : Agreement := .none
  /-- 78(4) remuneration (not reasonable vacation pay or a salary deferral arrangement). -/
  remuneration : Bool := false
  /-- 78(2): the debtor corporation was wound up before the end of the second year (the year index), and what it had
  paid by then. -/
  woundUpInYear : Option Nat := none
  paidByWindingUp : Cents := 0
  /-- 153 withholding on the deemed payment (78(1)(b)(i)). -/
  withheld : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- What 78(1)-(3) do. -/
structure Outcome where
  /-- The amount included in income, and the year (from the year of the expense). -/
  inclusion : Cents := 0
  inclusionYear : Nat := 3
  /-- 78(1)(b)(i): deemed paid to and received by the creditor on the first day of year 3. -/
  deemedPaid : Cents := 0
  /-- 78(1)(b)(ii): the creditor's deemed loan. -/
  deemedLoan : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Expense.unpaid (e : Expense) : Cents := e.amount - e.paidByYear2

/-- 78(1), (2), (3), (5). -/
def Expense.outcome (e : Expense) : Outcome :=
  if e.remuneration || !e.nonArmsLength then {} else
  match e.woundUpInYear with
  | some y => if y < 2 then { inclusion := e.amount - e.paidByWindingUp, inclusionYear := y } else outcome78 e
  | none => outcome78 e
where
  outcome78 (e : Expense) : Outcome :=
    let u := e.unpaid
    match e.agreement with
    | .none => { inclusion := u }
    | .timely => { deemedPaid := u, deemedLoan := u - e.withheld }
    | .late => { inclusion := u / 4, deemedPaid := u, deemedLoan := u - e.withheld }

/-- 78(4): of remuneration incurred in a year, what is deductible that year (paid within 180 days after its end), and
what is deductible only when paid. -/
def remunerationSplit (amount paidWithin180 : Cents) : Cents × Cents :=
  (min amount paidWithin180, amount - paidWithin180)

def explain (e : Expense) : Finding :=
  let c := formatCents
  let o := e.outcome
  ⟨o.inclusion > 0 || o.deemedPaid > 0, [⟨s!"Unpaid {c e.unpaid} to a non-arm's length creditor: {c o.inclusion} included in year " ++
    s!"{o.inclusionYear}; {c o.deemedPaid} deemed paid, {c o.deemedLoan} deemed lent back.", "ITA 78(1)-(3)"⟩], []⟩

/-! ## Truths -/

/-- Never more included than the expense. -/
theorem inclusion_le (e : Expense) : e.outcome.inclusion ≤ e.amount := by
  unfold Expense.outcome
  split
  · exact Nat.zero_le _
  · have h78 : (Expense.outcome.outcome78 e).inclusion ≤ e.amount := by
      unfold Expense.outcome.outcome78 Expense.unpaid
      split
      · exact Nat.sub_le _ _
      · exact Nat.zero_le _
      · exact Nat.le_trans (Nat.div_le_self _ _) (Nat.sub_le _ _)
    split
    · split
      · exact Nat.sub_le _ _
      · exact h78
    · exact h78

/-- A late agreement includes no more than no agreement. -/
theorem late_le_none (e : Expense) :
    ({ e with agreement := .late } : Expense).outcome.inclusion ≤ ({ e with agreement := .none } : Expense).outcome.inclusion := by
  unfold Expense.outcome Expense.outcome.outcome78 Expense.unpaid
  simp only
  split
  · exact Nat.le_refl _
  · split
    · split
      · exact Nat.le_refl _
      · exact Nat.div_le_self _ _
    · exact Nat.div_le_self _ _

/-- 78(5): remuneration is left to 78(4). -/
theorem remuneration_out (e : Expense) (h : e.remuneration = true) : e.outcome = {} := by
  simp [Expense.outcome, h]

/-- Paid in time, nothing happens. -/
theorem paid (e : Expense) (h : e.amount ≤ e.paidByYear2) (hw : e.woundUpInYear = none) : e.outcome.inclusion = 0 := by
  have hu : e.unpaid = 0 := Nat.sub_eq_zero_of_le h
  unfold Expense.outcome Expense.outcome.outcome78
  simp only [hw, hu]
  split
  · rfl
  · split <;> rfl

/-- 78(4): the two parts add up to the remuneration. -/
theorem split_sum (a p : Cents) : (remunerationSplit a p).1 + (remunerationSplit a p).2 = a := by
  simp only [remunerationSplit]; exact sum a p
where sum (a p : Nat) : min a p + (a - p) = a := by omega

end Canteen.ITA.UnpaidAmounts
