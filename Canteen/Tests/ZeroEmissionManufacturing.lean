import Canteen.ITA.S125_2.ZeroEmissionManufacturing

/-!
# Tests: the zero-emission technology manufacturing deduction, 125.2

Constructed examples.
-/

namespace Canteen.Tests.ZeroEmissionManufacturing

open Canteen Canteen.ITA Canteen.ITA.ZeroEmissionManufacturing

-- A public corporation in 2026 with $10 million of adjusted business income, $8 million of capital and labour costs, $6
-- million of them (75%) in zero-emission technology manufacturing: $7.5 million of profits, all at the general rate
-- (B is the least of $7.5 million, $10 million and $12 million less $1 million of investment income): 7.5%, $562,500.
def big : Facts :=
  { beginsIn := 2026, adjustedBusinessIncome := 1000000000, adjustedWithout5203 := 1000000000,
    costOfCapital := 300000000, costOfLabour := 500000000, zetmCostOfCapital := 200000000,
    zetmCostOfLabour := 400000000, ccpc := false, taxableIncome := 1200000000, aggregateInvestmentIncome := 100000000 }
example : big.profits = 750000000 ∧ big.b = 750000000 ∧ big.d = 0 ∧ deduction big = 56250000 := by decide
-- 92% of costs in zero-emission manufacturing: all $10 million qualifies: $750,000.
example : deduction { big with zetmCostOfLabour := 520000000 } = 75000000 := by decide
-- The phase-out: 5.625% for a year beginning in 2032; nothing from 2035; nothing before 2022.
example : deduction { big with beginsIn := 2032 } = 42187500 ∧ deduction { big with beginsIn := 2035 } = 0 ∧
    deduction { big with beginsIn := 2021 } = 0 := by decide
-- Taxable income below the profits limits B: $5 million of taxable income less $1 million of investment income.
example : ({ big with taxableIncome := 500000000 } : Facts).b = 400000000 := by decide

-- A CCPC with $800,000 of adjusted business income, all from zero-emission manufacturing, a $500,000 small business
-- amount and $900,000 of taxable income: B is $300,000 at 7.5% and D $500,000 at 4.5%: $45,000.
def small : Facts :=
  { beginsIn := 2026, adjustedBusinessIncome := 80000000, adjustedWithout5203 := 80000000,
    costOfCapital := 10000000, costOfLabour := 30000000, zetmCostOfCapital := 10000000,
    zetmCostOfLabour := 30000000, ccpc := true, smallBusinessAmount := 50000000, taxableIncome := 90000000 }
example : small.profits = 80000000 ∧ small.b = 30000000 ∧ small.d = 50000000 ∧ deduction small = 4500000 := by decide
-- No costs: no profits.
example : ({ small with costOfCapital := 0, costOfLabour := 0 } : Facts).profits = 0 := by decide

example : (explain big).conclusion = true := by decide

end Canteen.Tests.ZeroEmissionManufacturing
