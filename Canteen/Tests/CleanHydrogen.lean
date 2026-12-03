import Canteen.ITA.S127_48.CleanHydrogen

/-!
# Tests: the clean hydrogen investment tax credit, 127.48

A corporation builds a $10 million electrolysis plant in 2026. Constructed examples.
-/

namespace Canteen.Tests.CleanHydrogen

open Canteen Canteen.ITA Canteen.ITA.CleanHydrogen

def plant : Property := { capitalCost := 1000000000, intensity := 50, year := 2026 }

-- Expected carbon intensity 0.5: 40%, $4 million; 1.0: 25%; 3.0: 15%; 4.5: nil.
example : plant.credit = 400000000 ∧ ({ plant with intensity := 100 }).credit = 250000000 := by decide
example : ({ plant with intensity := 300 }).credit = 150000000 ∧ ({ plant with intensity := 450 }).credit = 0 := by decide
-- 2034: halved (12.5% for the middle tier); 2035: nil.
example : ({ plant with year := 2034 }).credit = 200000000 ∧ ({ plant with year := 2034, intensity := 100 }).credit = 125000000 := by decide
example : ({ plant with year := 2035 }).credit = 0 := by decide
-- 127.46(2): without the labour election, 30%.
example : ({ plant with labourElected := false }).credit = 300000000 := by decide
-- Clean ammonia equipment: 15%.
example : ({ plant with ammonia := true }).credit = 150000000 := by decide
-- (18): the plant averages 1.0, not 0.5: 15 points of its cost come back, $1.5 million.
example : plant.recovery 100 = 150000000 ∧ plant.recovery 60 = 0 := by decide
-- (17): a compliance report a year late on $4 million of credits: 4%, $160,000.
example : latePenalty 400000000 365 = 16000000 := by decide

end Canteen.Tests.CleanHydrogen
