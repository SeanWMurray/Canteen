import Canteen.ITA.S6.BenefitsInKind

/-!
# Tests: employment benefits, fees and reimbursements (6(1)(a), (c), (j), 6(4), (9), (15), (15.1))

Constructed examples.
-/

namespace Canteen.Tests.BenefitsInKind

open Canteen Canteen.ITA Canteen.ITA.BenefitsInKind

-- Lena's employer gives her a $1,200 gym membership, pays $3,000 into her RPP and $800 for her dental plan, provides
-- $600 of retirement counselling, and $2,400 of group term life (the prescribed amount): $3,600 is included.
def lena : List Benefit :=
  [{ kind := .general, value := 120000 }, { kind := .planContribution, value := 300000 },
   { kind := .planContribution, value := 80000 }, { kind := .careerCounselling, value := 60000 },
   { kind := .groupTermLife, value := 240000 }]
example : total lena = 360000 := by decide

-- Health counselling is exempt; the same spending on a club membership (18(1)(l)) is not.
example : included { kind := .healthCounselling false, value := 50000 } = 0 := by decide
example : included { kind := .healthCounselling true, value := 50000 } = 50000 := by decide

-- A $5,000 tuition benefit for her son is exempt if she deals at arm's length and it is not in lieu of pay.
example : included { kind := .familyEducation true false, value := 500000 } = 0 := by decide
example : included { kind := .familyEducation true true, value := 500000 } = 500000 := by decide
example : included { kind := .familyEducation false false, value := 500000 } = 500000 := by decide

-- $8,000 of director's fees, a $1,100 80.4 interest benefit and a forgiven $10,000 loan are all included.
def omar : List Benefit :=
  [{ kind := .fees, value := 800000 }, { kind := .loanBenefit, value := 110000 }, { kind := .forgivenDebt, value := 1000000 }]
example : total omar = 1910000 := by decide

-- A $2,000 reimbursement of supplies, of which $1,500 already reduced his 8(1)(i) claim: $500 more is included.
example : included { kind := .reimbursement 150000, value := 200000 } = 50000 := by decide

-- Salary deferral benefits are taxed only as 6(11) requires; the company car is left to 6(1)(e).
example : included { kind := .salaryDeferral false, value := 1000000 } = 0 := by decide
example : included { kind := .salaryDeferral true, value := 1000000 } = 1000000 := by decide
example : included { kind := .automobileUse, value := 700000 } = 0 := by decide

example : (explain lena).conclusion = true := by decide
