import Canteen.ITA.S13.UnitsOfProduction

/-!
# Tests: units-of-production allowances on industrial mineral mines, timber limits and woods assets, ITR 1100(1)(e),
# (f), (g) and Schedules IV to VI

Constructed examples.
-/

namespace Canteen.Tests.UnitsOfProduction

open Canteen Canteen.ITA Canteen.ITA.UnitsOfProduction

/-! ## Schedule V -/

-- A gravel pit bought for $500,000, worth $50,000 when worked out, with 900,000 tonnes; 60,000 mined this year.
def pit : Mine := { cost := 50000000, residual := 5000000, units := 900000, mined := 60000, ucc := 50000000 }
-- $450,000 over 900,000 tonnes is 50 cents a tonne: $30,000.
example : pit.allowance = 3000000 := by decide
-- As accelerated investment incentive property bought in 2023: 1.5 times, $45,000; in 2024, 1.25 times.
example : ({ pit with incentive := .accelerated 2023 } : Mine).allowance = 4500000 := by decide
example : ({ pit with incentive := .accelerated 2024 } : Mine).allowance = 3750000 := by decide
-- The next year: the first year's rate with A at 1, 50 cents.
example : ({ pit with later := some .firstYearPlain } : Mine).allowance = 3000000 := by decide
-- A survey finds only 500,000 tonnes left when the undepreciated capital cost was $400,000: 70 cents a tonne.
example : ({ pit with later := some (.revised 40000000 500000) } : Mine).allowance = 4200000 := by decide
-- The last rate used.
example : ({ pit with later := some (.previous ⟨50, 1⟩) } : Mine).allowance = 3000000 := by decide
-- Capped at the undepreciated capital cost.
example : ({ pit with ucc := 2000000 } : Mine).allowance = 2000000 := by decide
-- The $100 election, with $80 of sales.
example : pit.allowance true 8000 = 8000 := by decide
example : pit.allowance true 50000 = 10000 := by decide

/-! ## Schedule VI -/

-- A $1,000,000 cutting right, $20,000 of it survey and cruise costs, for 500,000 cubic metres; 40,000 cut.
def stand : Limit := { cost := 100000000, surveys := 2000000, timber := 500000, cut := 40000, ucc := 100000000 }
-- $980,000 over 500,000 cubic metres: $1.96 a cubic metre, $78,400, plus a tenth of the surveys, $2,000.
example : stand.allowance = 8040000 := by decide
-- With $19,000 of the surveys already deducted, only $1,000 is left.
example : ({ stand with surveysDeducted := 1900000 } : Limit).surveyPart = 100000 := by decide
-- The $100 election.
example : stand.allowance true 1000000 = 10000 := by decide

/-! ## Schedule IV -/

-- $200,000 of logging roads and camps on a limit cruised at 1,000,000 cubic metres, 200,000 cut before, 80,000 now.
def roads : WoodsPart := { ucc := 20000000, cruise := 1000000, cutBefore := 200000, cut := 80000 }
-- 80,000 of the 800,000 left: a tenth, $20,000.
example : roads.amount = 2000000 := by decide
-- Bought this year as accelerated property in 2023: 1.5 times.
example : ({ roads with incentive := .accelerated 2023 } : WoodsPart).amount = 3000000 := by decide
-- A second limit is rated separately.
def camp : WoodsPart := { ucc := 5000000, cruise := 100000, cutBefore := 0, cut := 50000 }
example : class15 [roads, camp] = 4500000 := by decide

example : (explain pit).conclusion = true := by decide

end Canteen.Tests.UnitsOfProduction
