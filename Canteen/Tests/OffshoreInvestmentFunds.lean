import Canteen.ITA.S94_1.OffshoreInvestmentFunds

/-!
# Tests: offshore investment fund property, 94.1

Constructed examples.
-/

namespace Canteen.Tests.OffshoreInvestmentFunds

open Canteen Canteen.ITA Canteen.ITA.OffshoreInvestmentFunds

-- A Canadian corporation holds $100,000 of shares in a low-tax offshore fund holding bonds, which distributes almost
-- nothing, the tax saving being one of the main reasons.
def fund : Property := { nonResidentEntity := true, portfolioValue := true, mainReason := true }
example : fund.applies = true := by decide
-- A controlled foreign affiliate, a prescribed entity, an operating company, or no tax motive: outside the section.
example : ({ fund with controlledForeignAffiliate := true } : Property).applies = false ∧
    ({ fund with prescribed := true } : Property).applies = false ∧
    ({ fund with portfolioValue := false } : Property).applies = false ∧
    ({ fund with mainReason := false } : Property).applies = false := by decide

-- A 5% prescribed rate all year: 1/12 of 7% of $100,000 each month ($583.33), $6,999.96 in all, less $1,000 of
-- distributions: $5,999.96 included.
def y : Year := { months := List.replicate 12 ⟨10000000, 500⟩, income := 100000 }
example : imputed 0 y.months = 699996 ∧ inclusion fund 0 y = 599996 := by decide
-- (2) C: the next year, with no distributions, the designated cost includes last year's $5,999.96.
example : run fund 0 [y, { y with income := 0 }] = [599996, 741996] := by decide
-- The rate falls to 3% half way through the year.
example : imputed 0 (List.replicate 6 ⟨10000000, 500⟩ ++ List.replicate 6 ⟨10000000, 300⟩) = 599994 := by decide
-- Distributing $8,000: nothing included.
example : inclusion fund 0 { y with income := 800000 } = 0 := by decide
-- (2) D: bought for $80,000 when worth $100,000: the designated cost is $100,000 (the caller adds the $20,000).
example : imputed 0 [⟨8000000 + 2000000, 500⟩] = 58333 := by decide

example : (explain fund 0 y).conclusion = true := by decide

end Canteen.Tests.OffshoreInvestmentFunds
