import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Other income inclusions and the repayment deductions that undo them (56(1)(a.3), (g), (z.1), (z.4), 60)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-1-a.3-g-z.1-z.4-60-d-f-v-v.2-x-z.txt`):

**56(1)** Income includes (a.3) payments under the federal program for parents of murdered or missing children; (g)
supplementary unemployment benefit plan payments (section 145); (z.1) the value of workshops, seminars and training a
member receives through a registered national arts service organization; and (z.4) payments under a contract to give
the Canada Revenue Agency information on tax non-compliance. **60** A taxpayer deducts (d) interest accruing in the year
on succession duties, inheritance taxes or estate taxes; (f) debts established to have gone bad in the year that arose
from amounts included under 6(3.1) (covenants) or 56.4(2) (restrictive covenants) in an earlier year; (v) repayments of
56(1)(a.3) benefits; (v.2) Canada Recovery Benefit repayments payable by the balance-due day and not deducted before;
(x) repayments of Canada Education Savings grants and designated provincial program amounts included under 146.1(7);
and (z) repayments of Canada Disability Savings amounts included under section 146.4.

The nature and amount of each item are given.
-/

namespace Canteen.ITA.OtherIncomeItems

open Canteen

inductive Inclusion where
  /-- (a.3): parents of victims of crime. -/
  | parentsOfVictims
  /-- (g): supplementary unemployment benefit plan. -/
  | subPlan
  /-- (z.1): arts service organization development programs. -/
  | artsTraining
  /-- (z.4): tax informant payments. -/
  | taxInformant
  deriving Repr, DecidableEq, Inhabited

inductive Deduction where
  /-- (d): interest on death duties. -/
  | deathDutyInterest
  /-- (f): bad debts on covenant amounts included earlier. -/
  | covenantBadDebt
  /-- (v): repayment of parents of victims benefits. -/
  | parentsOfVictimsRepayment
  /-- (v.2): Canada Recovery Benefit repayment. -/
  | recoveryBenefitRepayment
  /-- (x): repayment of education savings grants and bonds. -/
  | educationGrantRepayment
  /-- (z): repayment of disability savings grants and bonds. -/
  | disabilityGrantRepayment
  deriving Repr, DecidableEq, Inhabited

/-- The inclusion each deduction reverses, where there is one. -/
def reverses : Deduction → Option Inclusion
  | .parentsOfVictimsRepayment => some .parentsOfVictims
  | _ => none

def citeInclusion : Inclusion → String
  | .parentsOfVictims => "ITA 56(1)(a.3)"
  | .subPlan => "ITA 56(1)(g)"
  | .artsTraining => "ITA 56(1)(z.1)"
  | .taxInformant => "ITA 56(1)(z.4)"

def citeDeduction : Deduction → String
  | .deathDutyInterest => "ITA 60(d)"
  | .covenantBadDebt => "ITA 60(f)"
  | .parentsOfVictimsRepayment => "ITA 60(v)"
  | .recoveryBenefitRepayment => "ITA 60(v.2)"
  | .educationGrantRepayment => "ITA 60(x)"
  | .disabilityGrantRepayment => "ITA 60(z)"

def included (xs : List (Inclusion × Cents)) : Cents := (xs.map Prod.snd).sum

def deducted (ds : List (Deduction × Cents)) : Cents := (ds.map Prod.snd).sum

/-- Net effect on income. -/
def net (xs : List (Inclusion × Cents)) (ds : List (Deduction × Cents)) : Cents := included xs - deducted ds

def explain (xs : List (Inclusion × Cents)) (ds : List (Deduction × Cents)) : Finding :=
  let c := formatCents
  ⟨net xs ds > 0,
    xs.map (fun x => ⟨s!"Included {c x.2}.", citeInclusion x.1⟩) ++
      ds.map (fun d => ⟨s!"Deducted {c d.2}.", citeDeduction d.1⟩),
    ["the nature and amount of each item"]⟩

/-! ## Truths -/

/-- A benefit repaid in full leaves nothing in income. -/
theorem repaid_in_full (a : Cents) : net [(.parentsOfVictims, a)] [(.parentsOfVictimsRepayment, a)] = 0 := by
  simp [net, included, deducted]

/-- The 60(v) deduction reverses the 56(1)(a.3) inclusion. -/
theorem v_reverses : reverses .parentsOfVictimsRepayment = some .parentsOfVictims := rfl

/-- `explain` concludes positive net income exactly when there is some. -/
theorem explain_sound (xs : List (Inclusion × Cents)) (ds : List (Deduction × Cents)) :
    (explain xs ds).conclusion = decide (net xs ds > 0) := rfl

end Canteen.ITA.OtherIncomeItems
