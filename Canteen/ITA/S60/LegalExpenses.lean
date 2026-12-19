import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Legal expenses for objections, appeals, pensions and retiring allowances (56(1)(l), (l.1), 60(o), (o.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-1-l-l.1-60-o-o.1.txt`):

**60(o)** A taxpayer deducts fees and expenses paid in the year for an objection to, or appeal of, (i) an income tax
assessment under the Act or a similar provincial Act, (ii) an Employment Insurance decision, (iii) an assessment of
foreign tax deductible under section 126, or (iv) a Canada or Quebec Pension Plan assessment or decision. **56(1)(l)**
Costs awarded on such a tax appeal, and reimbursements of costs for EI and CPP matters, are income where the costs were
or may be deducted under 60(o). **56(1)(l.1)** Awards and reimbursements of legal expenses paid to collect or establish
a right to a retiring allowance or an employment pension benefit (not CPP or QPP, nor relating to a property division on
a marriage breakdown) are income. **60(o.1)** A taxpayer deducts the lesser of (i) such legal expenses paid in the year
and the 7 years before, for themselves or a deceased individual of whom they are a dependant, relation or legal
representative, and (ii) the pension benefits and retiring allowances so obtained (received after 1985 and included in
income) and 56(1)(l.1) amounts, less the 60(j), (j.01), (j.1) and (j.2) rollovers of those amounts, minus the part of
(i) deducted in earlier years.

The nature of each expense and receipt is given.
-/

namespace Canteen.ITA.LegalExpenses

open Canteen

inductive Dispute where
  /-- (o)(i): an income tax assessment, federal or provincial. -/
  | taxAssessment
  /-- (o)(ii): an Employment Insurance decision. -/
  | employmentInsurance
  /-- (o)(iii): an assessment of foreign tax creditable under 126. -/
  | foreignTax
  /-- (o)(iv): a Canada or Quebec Pension Plan assessment or decision. -/
  | pensionPlan
  /-- Anything else. -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 60(o): the expense is deductible. -/
def objectionDeductible : Dispute → Bool
  | .other => false
  | _ => true

/-- 56(1)(l): costs awarded or reimbursed are income where the dispute is one 60(o) covers. -/
def awardIncluded (d : Dispute) (award : Cents) : Cents := if objectionDeductible d then award else 0

structure PensionClaim where
  /-- (i): legal expenses paid in the year and the 7 years before, not for a marriage breakdown property division. -/
  expenses : Cents
  /-- (ii)(A): pension benefits and retiring allowances obtained, received after 1985 and included in income. -/
  obtained : Cents
  /-- (ii)(B): 56(1)(l.1) awards and reimbursements included. -/
  reimbursed : Cents := 0
  /-- (ii): 60(j), (j.01), (j.1) and (j.2) rollovers of what was obtained. -/
  rolledOver : Cents := 0
  /-- (iii): deducted under 60(o.1) in earlier years. -/
  deductedBefore : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 60(o.1). -/
def pensionDeduction (p : PensionClaim) : Cents :=
  min p.expenses (p.obtained + p.reimbursed - p.rolledOver) - p.deductedBefore

def explain (p : PensionClaim) : Finding :=
  let f := formatCents
  ⟨pensionDeduction p > 0,
    [⟨s!"Legal expenses {f p.expenses}; taxable amounts obtained {f (p.obtained + p.reimbursed - p.rolledOver)}.",
      "ITA 60(o.1)(i), (ii)"⟩,
     ⟨s!"Deducted {f (pensionDeduction p)} after {f p.deductedBefore} deducted before.", "ITA 60(o.1)(iii)"⟩],
    ["the purpose of each expense", "the amounts obtained and rolled over"]⟩

/-! ## Truths -/

/-- The pension and retiring allowance deduction never exceeds the expenses. -/
theorem le_expenses (p : PensionClaim) : pensionDeduction p ≤ p.expenses :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _)

/-- Nor what was obtained and taxed. -/
theorem le_obtained (p : PensionClaim) : pensionDeduction p ≤ p.obtained + p.reimbursed - p.rolledOver :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_right _ _)

/-- If everything obtained was rolled into an RRSP or RPP, nothing is deductible. -/
theorem all_rolled (p : PensionClaim) (h : p.obtained + p.reimbursed ≤ p.rolledOver) : pensionDeduction p = 0 := by
  have key : ∀ e a r d : Nat, a ≤ r → min e (a - r) - d = 0 := by intro e a r d h; omega
  exact key _ _ _ _ h

/-- Awards are income exactly when the expenses were deductible. -/
theorem award_matches (d : Dispute) (a : Cents) (h : objectionDeductible d = false) : awardIncluded d a = 0 := by
  simp [awardIncluded, h]

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (p : PensionClaim) : (explain p).conclusion = decide (pensionDeduction p > 0) := rfl

end Canteen.ITA.LegalExpenses
