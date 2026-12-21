import Canteen.ITA.S145.SubPlans

/-!
# Tests: supplementary unemployment benefit plans

Constructed examples.
-/

namespace Canteen.Tests.SubPlans

open Canteen Canteen.ITA Canteen.ITA.SubPlans

-- An auto parts maker funds a registered plan topping up laid-off workers' EI.
def plan : Plan := { pensionOrProfitSharing := false, employerFunded := true, exclusivelyForLayoffPayments := true,
                     registered := true }
example : trustExempt plan = true := by decide

-- It pays $200,000 in the year, $50,000 twenty days after the year end and $40,000 forty-five days after: $250,000 is
-- deductible this year.
def pays : List Payment := [⟨20000000, 0, false⟩, ⟨5000000, 20, false⟩, ⟨4000000, 45, false⟩]
example : employerDeduction plan pays = 25000000 := by decide

-- If the plan is not registered, nothing is deductible and the trust is taxable.
def unregistered : Plan := { plan with registered := false }
example : employerDeduction unregistered pays = 0 := by decide
example : trustExempt unregistered = false := by decide

-- A laid-off worker receives four payments of $1,200: $4,800 of income.
example : employeeIncome [120000, 120000, 120000, 120000] = 480000 := by decide

-- A plan that also pays retirement benefits is a pension plan, not a SUB plan.
def pension : Plan := { plan with pensionOrProfitSharing := true }
example : isSubPlan pension = false := by decide

example : (explain plan pays).conclusion = true := by decide
