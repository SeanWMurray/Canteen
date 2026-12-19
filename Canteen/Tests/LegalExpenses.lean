import Canteen.ITA.S60.LegalExpenses

/-!
# Tests: legal expenses for objections, appeals, pensions and retiring allowances (56(1)(l), (l.1), 60(o), (o.1))

Constructed examples.
-/

namespace Canteen.Tests.LegalExpenses

open Canteen Canteen.ITA Canteen.ITA.LegalExpenses

-- Ana pays $4,000 to an accountant to object to a reassessment: deductible. The Tax Court later awards her $1,500 of
-- costs: income.
example : objectionDeductible .taxAssessment = true := by decide
example : awardIncluded .taxAssessment 150000 = 150000 := by decide

-- Legal fees in a dispute with a neighbour are not deductible, and an award of costs there is not income.
example : objectionDeductible .other = false := by decide
example : awardIncluded .other 150000 = 0 := by decide

-- Ben spends $12,000 suing for wrongful dismissal and receives $40,000 as a retiring allowance, rolling $16,000 of it
-- into his RRSP: he deducts the $12,000.
def ben : PensionClaim := { expenses := 1200000, obtained := 4000000, rolledOver := 1600000 }
example : pensionDeduction ben = 1200000 := by decide

-- Had he received only $10,000 and rolled $4,000 of it over, $6,000 now, and more later if more is received.
def benSmall : PensionClaim := { expenses := 1200000, obtained := 1000000, rolledOver := 400000 }
example : pensionDeduction benSmall = 600000 := by decide
def benLater : PensionClaim := { expenses := 1200000, obtained := 3000000, rolledOver := 400000, deductedBefore := 600000 }
example : pensionDeduction benLater = 600000 := by decide

-- If the whole allowance went into an RRSP, nothing.
def benRolled : PensionClaim := { expenses := 1200000, obtained := 1000000, rolledOver := 1000000 }
example : pensionDeduction benRolled = 0 := by decide

example : (explain ben).conclusion = true := by decide
