import Canteen.ITA.S147_5.PooledPension

/-!
# Tests: pooled registered pension plans (147.5)

Constructed examples.
-/

namespace Canteen.Tests.PooledPension

open Canteen Canteen.ITA Canteen.ITA.PooledPension

-- A small employer contributes $3,000 for an employee by April 15 for last year: deductible. The employee's own $2,000
-- is an RRSP premium, deductible within RRSP room.
example : employerDeduction 300000 true false = 300000 := by decide
example : rrspPremium 200000 = 200000 := by decide

-- Ines dies with $80,000 in her PRPP account. Her husband is the successor member: nothing is taxed to her.
example : deemedOnDeath true 8000000 0 = 0 := by decide
-- With no successor, and $30,000 paid to her husband as qualifying survivor, $50,000 is deemed distributed to her.
example : deemedOnDeath false 8000000 3000000 = 5000000 := by decide

-- Her niece receives $50,000; the administrator may designate up to $50,000 (value at death $80,000 less $30,000 to the
-- husband), leaving the niece nothing taxable on it.
example : maxDesignation 5000000 8000000 0 3000000 = 5000000 := by decide
example : nonSurvivorInclusion 5000000 5000000 = 0 := by decide
-- On a second, $2,000 distribution of growth, nothing more can be designated: the niece includes $2,000.
example : maxDesignation 200000 8000000 5000000 3000000 = 0 := by decide
example : nonSurvivorInclusion 200000 0 = 200000 := by decide

-- Had the account fallen so that only $70,000 was paid out against $80,000 taxed, $10,000 is deductible on her final
-- return.
example : postDeathDeduction 8000000 7000000 = 1000000 := by decide

-- Her husband moves his share to his RRSP: tax-free. A cousin cannot do so; nor can anyone take cash tax-free.
example : taxFree .survivingSpouse .rrsp true = true := by decide
example : taxFree .other .rrsp true = false := by decide
example : taxFree .member .cash true = false := by decide

#guard (explain false 8000000 3000000).conclusion

end Canteen.Tests.PooledPension
