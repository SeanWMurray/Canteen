import Canteen.ITA.S127_48.HydrogenRules

/-!
# Tests: section 127.48, the rest

Constructed examples.
-/

namespace Canteen.Tests.HydrogenRules

open Canteen Canteen.ITA Canteen.ITA.CleanHydrogen Canteen.ITA.HydrogenRules

-- (4): filing-due date day 180, the 2026 deadline day 400: filed on day 540 is on time, day 546 is not.
example : formTimely 540 180 400 = true ∧ formTimely 546 180 400 = false := by decide
-- (5): bought on day 10, available for use on day 200.
example : acquiredAt 10 200 = 200 := by decide

-- (6): 1.20 modelled; disposing of the renewable power's attributes deems it above 4.5: no credit.
example : intensity 120 {} = 120 ∧ intensity 120 { attributesDisposed := true } = 451 := by decide
example : rate (intensity 120 { attributesDisposed := true }) 2028 = 0 := by decide
-- (6)(f): 100 GWh consumed, 70 own generation, 50 under a power purchase agreement: 70, 30, 0 from the grid.
example : electricityMix 100 70 50 = (70, 30, 0) ∧ electricityMix 100 20 30 = (20, 30, 50) := by decide
-- A 10-year power purchase agreement counts for half.
example : prorated20 80 10 = 40 := by decide

-- (8): a revised plan confirmed at 1.80; one never filed: disqualified.
example : revised (.confirmed 180) = (180, true) ∧ revised .notFiled = (451, false) := by decide

-- (10): a $100,000,000 electrolyser, $10,000,000 of provincial assistance: $90,000,000; a $20,000,000 substation 60%
-- serving the project: $12,000,000; an air separation unit used 70% for hydrogen and 30% for ammonia.
def lyser : Cost := { cost := 100000000_00, assistance := 10000000_00 }
example : lyser.shared = 90000000_00 := by decide
def sub : Cost := { cost := 20000000_00, projectUse := 60, totalUse := 100 }
example : sub.shared = 12000000_00 := by decide
def asu : Cost := { cost := 10000000_00, hydrogenPct := 70 }
example : asu.split = (7000000_00, 3000000_00) := by decide
-- (13): $5,000,000 unpaid 180 days after year-end: out now, in when paid.
example : { lyser with unpaid := 5000000_00 }.shared = 85000000_00 ∧ laterCost 5000000_00 false = 5000000_00 := by decide
-- (11): assistance repaid after the property was sold: nothing.
example : laterCost 1000000_00 true = 0 := by decide

-- (12), (14): a 25% partner's share of a $40,000,000 partnership credit; a tax shelter: none.
example : memberShare 40000000_00 25 100 = 10000000_00 ∧ creditAllowed true 1 = 0 := by decide

-- (20): expected 0.70 (40%), actual 1.10 (25%): within 0.5, no recovery; actual 1.30: recovered.
def plant : Property := { capitalCost := 90000000_00, intensity := 70, year := 2027 }
example : plant.credit = 36000000_00 ∧ recovery plant 110 = 0 := by decide
example : recovery plant 130 = 13500000_00 := by decide
-- (30): property after the compliance period at an average actual 1.30.
example : laterExpected 70 130 = 130 := by decide

-- (22): the plant (credit $36,000,000, $13,500,000 already recovered) sold at arm's length for $45,000,000:
-- $22,500,000 × 45/90 = $11,250,000; to a related party worth $120,000,000: capped at D, all $22,500,000.
def sale : Disposal where
  credit := 36000000_00
  recovered := 13500000_00
  capitalCost := 90000000_00
  armsLength := true
  proceeds := 45000000_00
  fairMarketValue := 120000000_00
example : sale.recapture = 11250000_00 := by decide
example : { sale with armsLength := false }.recapture = 22500000_00 := by decide
-- (23): sold with the project on a joint election: none; acquired over 20 years ago: none.
example : { sale with projectElection := true }.recapture = 0 ∧ { sale with within20 := false }.recapture = 0 := by
  decide

-- (28.1): a former member that got $2,000,000 of credits is liable for at most that of $5,000,000 unpaid.
example : formerMemberLimit 5000000_00 2000000_00 = 2000000_00 := by decide

example : (explain sale).conclusion = true := by decide

end Canteen.Tests.HydrogenRules
