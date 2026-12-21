import Canteen.ITA.S60.OtherIncomeItems

/-!
# Tests: other income inclusions and the repayment deductions that undo them

Constructed examples.
-/

namespace Canteen.Tests.OtherIncomeItems

open Canteen Canteen.ITA Canteen.ITA.OtherIncomeItems

-- Jules receives $3,000 from an employer's SUB plan during a layoff and $800 of training through an arts service
-- organization: $3,800 is included.
def jules : List (Inclusion × Cents) := [(.subPlan, 300000), (.artsTraining, 80000)]
example : included jules = 380000 := by decide

-- Jules repays $2,000 of Canada Recovery Benefit and $500 of CESG withdrawn from a child's RESP: $2,500 is deducted.
def julesRepays : List (Deduction × Cents) := [(.recoveryBenefitRepayment, 200000), (.educationGrantRepayment, 50000)]
example : net jules julesRepays = 130000 := by decide

-- A $10,000 informant award is income.
example : included [(.taxInformant, 1000000)] = 1000000 := by decide

-- A $4,000 non-compete payment taxed under 56.4(2) last year that the buyer never paid is deducted when it goes bad.
example : deducted [(.covenantBadDebt, 400000)] = 400000 := by decide

example : (explain jules julesRepays).conclusion = true := by decide
