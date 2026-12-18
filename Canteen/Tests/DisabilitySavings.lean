import Canteen.ITA.S146_4.DisabilitySavings

/-!
# Tests: RDSP payments, the lifetime payment cap and the trust (146.4)

Constructed examples.
-/

namespace Canteen.Tests.DisabilitySavings

open Canteen Canteen.ITA Canteen.ITA.DisabilitySavings

-- Sam's RDSP holds $140,000: $40,000 of family contributions, $70,000 of grants and bonds, and $30,000 of growth. The
-- assistance holdback amount is $20,000. A $12,000 payment is one third contributions ($40,000 of $120,000), so $4,000
-- is tax-free and $8,000 is income.
def first : Payment := { amount := 1200000, contributionsBefore := 4000000, fmvBefore := 14000000, holdback := 2000000 }
example : nonTaxable first 0 = 400000 ∧ taxable first 0 = 800000 := by decide

-- The next year's $12,000 payment, from $130,000 with a $10,000 holdback: $36,000 of contributions remain unrecovered,
-- so $3,600 is tax-free and $8,400 is income.
def second : Payment := { amount := 1200000, contributionsBefore := 4000000, fmvBefore := 13000000, holdback := 1000000 }
example : run 0 [first, second] = [800000, 840000] := by decide

-- A plan with only grants, bonds and growth: the whole payment is income.
example : taxable { amount := 500000, contributionsBefore := 0, fmvBefore := 6000000 } 0 = 500000 := by decide

-- A plan worth no more than its contributions: nothing is income.
example : taxable { amount := 500000, contributionsBefore := 6000000, fmvBefore := 6000000 } 0 = 0 := by decide

-- The yearly cap on lifetime disability assistance payments: $230,000 at age 60 allows $10,000 (230,000 / 23); at 85,
-- a third of the plan.
example : ldapCap 23000000 60 = 1000000 := by decide
example : ldapCap 9000000 85 = 3000000 := by decide

-- $195,000 already contributed: another $10,000 would pass $200,000; $5,000 would not.
example : contributionAllowed 19500000 1000000 = false ∧ contributionAllowed 19500000 500000 = true := by decide

-- An RDSP trust that borrowed to invest is taxed on all its income.
example : ({ borrowed := true, taxableIncome := 300000 } : TrustYear).taxable = 300000 := by decide

#guard !(explain first 0).conclusion

end Canteen.Tests.DisabilitySavings
