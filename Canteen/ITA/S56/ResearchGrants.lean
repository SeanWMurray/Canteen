import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Research grants and repayments of scholarships and grants (56(1)(o), (p), 60(q))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-1-o-p-60-q.txt`):

**56(1)(o)** A grant received to carry on research or similar work is income to the extent it exceeds the year's
expenses of the work, other than (i) personal or living expenses (except travel, including all meals and lodging, while
away from home on the work), (ii) reimbursed expenses, and (iii) expenses otherwise deductible. **60(q)** An individual
deducts an amount repaid in the year to an arm's length payer if (i) it was included as a 56(1)(n)(i) scholarship or
bursary or a 56(1)(o) grant from that payer, (ii) a condition was attached when it was paid, (iii) the individual had to
repay it for failing the condition, (iv) the individual did not, in the period, provide more than occasional services to
the payer as an officer or employee, and (v) it was paid to further the individual's education. **56(1)(p)** Such
repayments received from an individual are the recipient's income.

The grant, expenses and repayment conditions are given.
-/

namespace Canteen.ITA.ResearchGrants

open Canteen

structure Grant where
  amount : Cents
  /-- Research expenses of the year: travel away from home (with all meals and lodging) and other costs of the work. -/
  expenses : Cents
  /-- (i): personal or living expenses at home. -/
  personal : Cents := 0
  /-- (ii), (iii): reimbursed or otherwise deductible expenses. -/
  reimbursedOrDeducted : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 56(1)(o): the inclusion. -/
def included (g : Grant) : Cents := g.amount - (g.expenses - g.personal - g.reimbursedOrDeducted)

structure Repayment where
  amount : Cents
  armsLength : Bool
  /-- (i): included as a scholarship, bursary or research grant from the payer. -/
  wasIncluded : Bool
  /-- (ii), (iii): repaid for failing a condition attached when paid. -/
  failedCondition : Bool
  /-- (iv): no more than occasional services to the payer as an officer or employee. -/
  notEmployee : Bool
  /-- (v): paid to further the individual's education. -/
  forEducation : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 60(q): the deduction. -/
def repaymentDeduction (r : Repayment) : Cents :=
  if r.armsLength && r.wasIncluded && r.failedCondition && r.notEmployee && r.forEducation then r.amount else 0

def explain (g : Grant) : Finding :=
  let c := formatCents
  ⟨included g > 0,
    [⟨s!"Grant {c g.amount}; qualifying expenses {c (g.expenses - g.personal - g.reimbursedOrDeducted)}.", "ITA 56(1)(o)(i) to (iii)"⟩,
     ⟨s!"Included {c (included g)}.", "ITA 56(1)(o)"⟩],
    ["the expenses' nature", "reimbursements"]⟩

/-! ## Truths -/

/-- Never more than the grant. -/
theorem included_le (g : Grant) : included g ≤ g.amount := Nat.sub_le _ _

/-- A grant spent wholly on qualifying expenses is not income. -/
theorem spent (g : Grant) (h : g.amount + g.personal + g.reimbursedOrDeducted ≤ g.expenses) : included g = 0 := by
  have key : ∀ a e p r : Nat, a + p + r ≤ e → a - (e - p - r) = 0 := by intro a e p r h; omega
  exact key _ _ _ _ h

/-- A repayment to a non-arm's length payer is never deducted. -/
theorem related_payer (r : Repayment) (h : r.armsLength = false) : repaymentDeduction r = 0 := by
  simp [repaymentDeduction, h]

/-- `explain` concludes an inclusion exactly when there is one. -/
theorem explain_sound (g : Grant) : (explain g).conclusion = decide (included g > 0) := rfl

end Canteen.ITA.ResearchGrants
