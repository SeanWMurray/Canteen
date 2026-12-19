import Canteen.ITA.S147_2.EmployeePensionContributions

/-!
# Tests: an employee's contributions to a registered pension plan (147.2(4), (6), 8(1)(m))

Constructed examples.
-/

namespace Canteen.Tests.EmployeePensionContributions

open Canteen Canteen.ITA Canteen.ITA.EmployeePensionContributions

-- Ines contributes $7,200 to her defined benefit plan for this year's service: all deductible.
def ines : Contributions := { current := 720000 }
example : deduction ines = 720000 := by decide

-- Gus buys back three years of 1985 to 1987 service, when he was not in any plan, for $12,000, and contributes $2,000
-- for current service: $3,500 of the buy-back this year, the rest later.
def gus : Contributions := { current := 200000, pastNonContributor := 1200000, years := 3 }
example : partB gus = 350000 := by decide
example : deduction gus = 550000 := by decide
-- After three years of $3,500, the $1,500 left exceeds the three-year limit of $10,500 and is never deductible.
def gusLater : Contributions := { current := 200000, pastNonContributor := 150000, years := 3, deductedBefore := 1050000 }
example : partB gusLater = 0 := by decide
-- After two years, $3,500 more is deductible.
def gusThird : Contributions := { current := 200000, pastNonContributor := 500000, years := 3, deductedBefore := 700000 }
example : partB gusThird = 350000 := by decide

-- Hana pays $5,000 for 1988 service while she was already in the plan, with $2,000 of current contributions: only
-- $1,500 fits under the $3,500 shared limit.
def hana : Contributions := { current := 200000, pastContributor := 500000 }
example : deduction hana = 350000 := by decide

-- If Hana dies, the limit falls away for that year and the one before.
def hanaDeath : Contributions := { hana with death := true }
example : deduction hanaDeath = 700000 := by decide

example : (explain gus).conclusion = true := by decide
