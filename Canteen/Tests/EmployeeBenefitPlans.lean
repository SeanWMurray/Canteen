import Canteen.ITA.S6.EmployeeBenefitPlans

/-!
# Tests: employee benefit plans, employee trusts and top-up disability payments (6(1)(g), (h), 6(17), (18))

Constructed examples.
-/

namespace Canteen.Tests.EmployeeBenefitPlans

open Canteen Canteen.ITA Canteen.ITA.EmployeeBenefitPlans

-- Bea receives $20,000 from her former employer's unregistered benefit plan, $3,000 of it a return of her own
-- contributions she never deducted: $17,000 is income.
def bea : Receipt := { amount := 2000000, ownContributions := 300000 }
example : included bea = 1700000 := by decide

-- Her survivors receive $12,000 from it as a death benefit: excluded here (taxed under 56(1)(a)(iii)).
example : included { amount := 1200000, deathBenefit := 1200000 } = 0 := by decide

-- Carl's disability insurer fails. Under an employee-pay-all plan, his former employer makes up $8,000 directly, under
-- an agreement to be repaid if the liquidator pays: the plan stays employee-pay-all and nothing is taxed.
example : wageLoss false [⟨800000, true⟩] 1600000 0 = 0 := by decide
-- Under a plan the employer funded, the $8,000 is taxed with the $16,000 the insurer paid.
example : wageLoss true [⟨800000, true⟩] 1600000 0 = 2400000 := by decide
-- A top-up paid to the insurer is not received by Carl and is no benefit.
example : planReceipts [⟨800000, false⟩] = 0 := by decide
example : topUpBenefit ⟨800000, false⟩ = 0 := by decide

example : (explain bea).conclusion = true := by decide
