import Canteen.ITA.S64.DisabilitySupports

/-!
# Tests: the disability supports deduction (64)

A deaf employee earning $50,000 pays $8,000 for sign-language interpretation to do the job. Constructed examples.
-/

namespace Canteen.Tests.DisabilitySupports

open Canteen Canteen.ITA Canteen.ITA.DisabilitySupports

def worker : Facts := { paid := 800000, earnedIncome := 5000000 }

-- All $8,000 deducted.
example : deduction worker = 800000 := by decide
-- $3,000 of it reimbursed by a provincial program: $5,000.
example : deduction { worker with assistance := 300000 } = 500000 := by decide
-- Only $6,000 of earned income: capped at $6,000.
example : deduction { worker with earnedIncome := 600000 } = 600000 := by decide
-- A student with $2,000 of earnings and $20,000 of other income (scholarships), attending 32 weeks: $375 x 32 = $12,000
-- of student room, $14,000 in all, so $12,000 of supports is deducted in full.
def student : Facts := { paid := 1200000, earnedIncome := 200000, studentWeeks := 32, income := 2200000 }
example : studentAmount student = 1200000 ∧ deduction student = 1200000 := by decide

end Canteen.Tests.DisabilitySupports
