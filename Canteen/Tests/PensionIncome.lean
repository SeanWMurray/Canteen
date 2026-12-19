import Canteen.ITA.S56.PensionIncome

/-!
# Tests: pensions, benefits, retiring allowances and death benefits (56(1)(a), 60(j.1), 248(1))

Constructed examples.
-/

namespace Canteen.Tests.PensionIncome

open Canteen Canteen.ITA Canteen.ITA.PensionIncome

-- Walter receives $24,000 from his RPP, $8,700 of Old Age Security and $11,000 of CPP: all income.
def walter : List Receipt :=
  [{ kind := .pension, amount := 2400000 }, { kind := .pension, amount := 870000 }, { kind := .pension, amount := 1100000 }]
example : (walter.map included).sum = 4370000 := by decide

-- A $3,000 refund of over-contributions under 147.1(19), not deducted, is not income.
example : included { kind := .pension 300000, amount := 300000 } = 0 := by decide

-- A UK pension a UK resident would be taxed on is income; a payment a resident there would receive tax-free is not.
example : included { kind := .foreignArrangement true, amount := 500000 } = 500000 := by decide
example : included { kind := .foreignArrangement false, amount := 500000 } = 0 := by decide

-- Severance of $60,000 for loss of employment is a retiring allowance.
example : included { kind := .retiringAllowance, amount := 6000000 } = 6000000 := by decide

-- On Elsie's death, her employer pays $15,000 to her husband: $10,000 is exempt, $5,000 is a death benefit.
example : deathBenefit 1500000 (spouseExemption 1500000 0) = 500000 := by decide

-- It pays $6,000 to her husband and $8,000 split equally between two children: the children share the $4,000 left,
-- $2,000 each, and each has $2,000 taxed.
example : otherExemption 400000 600000 800000 = 200000 := by decide
example : deathBenefit 400000 (otherExemption 400000 600000 800000) = 200000 := by decide

-- Walter received a $50,000 retiring allowance after 30 years, 1980 to 2010, with his pension vesting from 1985: 16
-- years before 1996 at $2,000, and 5 unvested years before 1989 at $1,500: $39,500, of which he put $35,000 in his RRSP.
def walterTransfer : Transfer :=
  { designated := 5000000, yearsBefore1996 := 16, yearsBefore1989 := 9, vestedYears := 4, contributed := 3500000 }
example : eligible walterTransfer = 3950000 := by decide
example : transferDeduction walterTransfer = 3500000 := by decide

-- Hired in 1998: nothing can be rolled over.
def recentHire : Transfer :=
  { designated := 5000000, yearsBefore1996 := 0, yearsBefore1989 := 0, vestedYears := 0, contributed := 3500000 }
example : transferDeduction recentHire = 0 := by decide

example : (explain walterTransfer).conclusion = true := by decide
