import Canteen.ITA.S56.ResearchGrants

/-!
# Tests: research grants and repayments of scholarships and grants (56(1)(o), (p), 60(q))

Constructed examples.
-/

namespace Canteen.Tests.ResearchGrants

open Canteen Canteen.ITA Canteen.ITA.ResearchGrants

-- Dr. Kim receives a $20,000 grant for archival research and spends $6,000 on travel, meals and lodging abroad and
-- $2,000 on copies; $3,000 of rent at home does not count: $12,000 is income.
def kim : Grant := { amount := 2000000, expenses := 1100000, personal := 300000 }
example : included kim = 1200000 := by decide

-- A $5,000 grant spent entirely on lab equipment rental: nothing.
example : included { amount := 500000, expenses := 500000 } = 0 := by decide

-- A nurse repays a $6,000 bursary from a hospital foundation after not taking the promised job: deductible. Repaid to
-- her own employer, for whom she worked throughout: not.
def nurse : Repayment :=
  { amount := 600000, armsLength := true, wasIncluded := true, failedCondition := true, notEmployee := true,
    forEducation := true }
example : repaymentDeduction nurse = 600000 := by decide
def nurseEmployee : Repayment := { nurse with notEmployee := false }
example : repaymentDeduction nurseEmployee = 0 := by decide

example : (explain kim).conclusion = true := by decide
