import Canteen.ITA.S125_7.ExecutiveCompensation

/-!
# Tests: repaying the wage subsidy for executive pay and dividends, 125.7(14), (14.1)

Constructed examples.
-/

namespace Canteen.Tests.ExecutiveCompensation

open Canteen Canteen.ITA Canteen.ITA.ExecutiveCompensation

-- A listed company received $5,000,000 of wage subsidy for the 17th to 23rd periods, while its named executive officers'
-- pay rose from $3,000,000 in 2019 to $4,200,000 in 2021: $1,200,000 is to be repaid.
def co : Facts :=
  { listed := true, subsidies17 := 500000000, exec2019 := 300000000, exec2021 := 420000000, subsidies24 := 100000000,
    exec2022 := 450000000, dividends := 200000000 }
example : co.b17 = 120000000 ∧ co.amount17 = 120000000 := by decide
-- The 24th and later periods: the lesser of the $1,000,000 subsidy and the $1,500,000 rise to 2022; (14.1) the
-- $2,000,000 of dividends to individual shareholders is greater.
example : co.amount24 = 100000000 ∧ co.limit24 = 200000000 := by decide
-- A subsidiary assigned 60% by the group's agreement.
example : ({ co with share := 6000 } : Facts).amount17 = 72000000 := by decide
-- A private company, or flat executive pay: nothing.
example : ({ co with listed := false } : Facts).amount17 = 0 ∧
    ({ co with exec2021 := 300000000 } : Facts).amount17 = 0 := by decide
-- (14): refunds of $400,000, $500,000 and $600,000: the latest absorb the $1,200,000 first.
example : excess 120000000 [40000000, 50000000, 60000000] = [10000000, 50000000, 60000000] := by decide
-- Refunds below the amount: all are excess.
example : excess 120000000 [40000000, 50000000] = [40000000, 50000000] := by decide

example : (explain co).conclusion = true := by decide

end Canteen.Tests.ExecutiveCompensation
