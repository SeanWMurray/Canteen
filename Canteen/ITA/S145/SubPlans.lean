import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Supplementary unemployment benefit plans (145)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-145.txt`):

**145(1)** A *supplementary unemployment benefit plan* is an arrangement (not a pension plan or employees profit sharing
plan) under which an employer pays a trustee exclusively to pay periodic amounts to employees or former employees who
are or may be laid off; it is *registered* if the Minister accepts it for the year. **(2)** The trust of a registered
plan pays no Part I tax. **(3)** Amounts received from the trustee are the recipient's income. **(4)** An employer
includes amounts it receives on the plan's amendment, termination or winding-up. **(5)** An employer deducts payments
to the trustee of a registered plan made in the year or within 30 days after it, not deducted before.

The plan's terms and registration, the dates of payments (as days after the year end) and the amounts are given.
-/

namespace Canteen.ITA.SubPlans

open Canteen

structure Plan where
  pensionOrProfitSharing : Bool
  employerFunded : Bool
  exclusivelyForLayoffPayments : Bool
  registered : Bool
  deriving Repr, DecidableEq

/-- (1): a supplementary unemployment benefit plan. -/
def isSubPlan (p : Plan) : Bool := !p.pensionOrProfitSharing && p.employerFunded && p.exclusivelyForLayoffPayments

/-- (2): whether the trust is exempt from Part I tax. -/
def trustExempt (p : Plan) : Bool := isSubPlan p && p.registered

/-- An employer's payment to the trustee: its amount and how many days after the year end it was paid (0 if within the
    year). -/
structure Payment where
  amount : Cents
  daysAfter : Nat
  deductedBefore : Bool := false
  deriving Repr, DecidableEq

/-- (5): the employer's deduction for the year. -/
def employerDeduction (p : Plan) (ps : List Payment) : Cents :=
  if trustExempt p then ((ps.filter (fun x => decide (x.daysAfter ≤ 30) && !x.deductedBefore)).map Payment.amount).sum
  else 0

/-- (3): an employee's inclusion. -/
def employeeIncome (received : List Cents) : Cents := received.sum

/-- (4): an employer's inclusion on amendment, termination or winding-up. -/
def employerRecovery (received : Cents) : Cents := received

def explain (p : Plan) (ps : List Payment) : Finding :=
  let c := formatCents
  ⟨trustExempt p,
    [⟨if isSubPlan p then "The arrangement is a supplementary unemployment benefit plan."
        else "The arrangement is not a supplementary unemployment benefit plan.", "ITA 145(1)"⟩,
     ⟨if trustExempt p then "It is registered: the trust pays no Part I tax." else "The trust is not exempt.",
      "ITA 145(2)"⟩,
     ⟨s!"The employer deducts {c (employerDeduction p ps)}.", "ITA 145(5)"⟩],
    ["the plan's terms and registration", "the dates and amounts of payments"]⟩

/-! ## Truths -/

/-- A pension plan is never a SUB plan. -/
theorem pension_not_sub (p : Plan) (h : p.pensionOrProfitSharing = true) : isSubPlan p = false := by
  simp [isSubPlan, h]

/-- An unregistered plan gives the employer no deduction. -/
theorem unregistered_no_deduction (p : Plan) (ps : List Payment) (h : p.registered = false) :
    employerDeduction p ps = 0 := by
  simp [employerDeduction, trustExempt, h]

/-- `explain` concludes the trust is exempt exactly when it is. -/
theorem explain_sound (p : Plan) (ps : List Payment) : (explain p ps).conclusion = trustExempt p := rfl

end Canteen.ITA.SubPlans
