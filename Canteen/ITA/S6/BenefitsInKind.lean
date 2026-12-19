import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Employment benefits, fees and reimbursements (6(1)(a), (c), (j), 6(4), (9), (15), (15.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-6-1-a-c-j-4-9-15-15.1.txt`):

**6(1)(a)** Employment income includes the value of board, lodging and other benefits of any kind received or enjoyed
by the taxpayer, or a non-arm's length person, because of the office or employment, except benefits (i) from the
employer's contributions to a DPSP, employee life and health trust, group sickness or accident plan, group term life
policy, PRPP, private health services plan, RPP or supplementary unemployment benefit plan; (ii) under an RCA, employee
benefit plan or employee trust; (iii) from the use of an automobile (taxed under (e) and (k)); (iv) from counselling on
(A) the mental or physical health of the taxpayer or a related individual, other than for an outlay to which 18(1)(l)
applies, or (B) re-employment or retirement; (v) under a salary deferral arrangement, except as included because of
6(11); or (vi) received by someone other than the taxpayer under an employer's education program, if the taxpayer deals
at arm's length with the employer and the benefit is reasonably not a substitute for pay. **(c)** It includes director's
and other fees. **(j)** It includes awards and reimbursements of amounts that would otherwise be deductible under 8(1),
except to the extent otherwise included or taken into account in the 8(1) claim. **6(4)** It includes the prescribed
amount for group term life insurance on the taxpayer's life. **(9)** It includes a benefit deemed by 80.4(1) on a loan.
**(15)** A benefit is enjoyed when an obligation is settled or extinguished, valued at **(15.1)** its forgiven amount,
computed as in 80(1) for a commercial obligation, ignoring amounts included because of the settlement, (f) and (h) of B,
and 80(2)(b) and (q).

The kind of each benefit, its value, the prescribed group term life amount, the 80.4 benefit and the forgiven amount are
given.
-/

namespace Canteen.ITA.BenefitsInKind

open Canteen

inductive Kind where
  /-- (a): board, lodging and other benefits. -/
  | general
  /-- (a)(i): from the employer's contributions to a listed plan. -/
  | planContribution
  /-- (a)(ii): under an RCA, employee benefit plan or employee trust. -/
  | deferredPlan
  /-- (a)(iii): the use of an automobile, taxed under (e) and (k). -/
  | automobileUse
  /-- (a)(iv)(A): health counselling; `recreational` if the outlay is one to which 18(1)(l) applies. -/
  | healthCounselling (recreational : Bool)
  /-- (a)(iv)(B): re-employment or retirement counselling. -/
  | careerCounselling
  /-- (a)(v): under a salary deferral arrangement; `under11` if included because of 6(11). -/
  | salaryDeferral (under11 : Bool)
  /-- (a)(vi): an education program for a family member. -/
  | familyEducation (armsLength : Bool) (payInstead : Bool)
  /-- (c): director's or other fees. -/
  | fees
  /-- (j): an award or reimbursement of amounts deductible under 8(1); `counted` is the part otherwise included or taken
  into account in the 8(1) claim. -/
  | reimbursement (counted : Cents)
  /-- 6(4): group term life insurance; the value is the prescribed amount. -/
  | groupTermLife
  /-- 6(9): a benefit deemed by 80.4(1). -/
  | loanBenefit
  /-- 6(15), (15.1): a debt settled or extinguished; the value is the forgiven amount. -/
  | forgivenDebt
  deriving Repr, DecidableEq, Inhabited

structure Benefit where
  kind : Kind
  value : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The amount of one benefit included in employment income. -/
def included (b : Benefit) : Cents :=
  match b.kind with
  | .general | .fees | .groupTermLife | .loanBenefit | .forgivenDebt => b.value
  | .planContribution | .deferredPlan | .automobileUse | .careerCounselling => 0
  | .healthCounselling r => if r then b.value else 0
  | .salaryDeferral u => if u then b.value else 0
  | .familyEducation al sub => if al && !sub then 0 else b.value
  | .reimbursement c => b.value - c

def total (bs : List Benefit) : Cents := (bs.map included).sum

def explain (bs : List Benefit) : Finding :=
  let c := formatCents
  ⟨total bs > 0,
    [⟨s!"{bs.length} benefits worth {c (bs.map Benefit.value).sum}; {c (total bs)} is included.",
      "ITA 6(1)(a), (c), (j), 6(4), (9), (15)"⟩],
    ["the kind and value of each benefit", "the prescribed group term life amount", "the forgiven amount"]⟩

/-! ## Truths -/

/-- No benefit is included at more than its value. -/
theorem included_le (b : Benefit) : included b ≤ b.value := by
  unfold included; split
  all_goals first
    | exact Nat.le_refl _
    | exact Nat.zero_le _
    | exact Nat.sub_le _ _
    | (split <;> first | exact Nat.le_refl _ | exact Nat.zero_le _)

/-- The listed plan, deferred plan, automobile and career counselling benefits are never taxed under (a). -/
theorem excluded (b : Benefit)
    (h : b.kind = .planContribution ∨ b.kind = .deferredPlan ∨ b.kind = .automobileUse ∨ b.kind = .careerCounselling) :
    included b = 0 := by
  rcases h with h | h | h | h <;> simp [included, h]

/-- A family member's education benefit is taxed when it replaces pay. -/
theorem education_pay (b : Benefit) (al : Bool) (h : b.kind = .familyEducation al true) : included b = b.value := by
  simp [included, h]

/-- `explain` concludes an inclusion exactly when there is one. -/
theorem explain_sound (bs : List Benefit) : (explain bs).conclusion = decide (total bs > 0) := rfl

end Canteen.ITA.BenefitsInKind
