import Canteen.ITA.S89.GripAdditions

/-!
# Tests: additions to the general rate income pool (89(4) to (6))

Constructed examples.
-/

namespace Canteen.Tests.GripAdditions

open Canteen Canteen.ITA Canteen.ITA.GripAdditions

-- 89(4): a public company taken private by Canadians: cost amounts $5,000,000, money $500,000, less debts $2,000,000,
-- paid-up capital $1,000,000, capital dividend account $300,000, low rate income pool $400,000: $1,800,000.
def pubco : NetWorth := { costAmounts := 500000000, money := 50000000, debts := 200000000, paidUpCapital := 100000000, capitalDividendAccount := 30000000, lowRateIncomePool := 40000000 }
example : pubco.addition = 180000000 := by decide
-- Heavily indebted: nil, not negative.
example : ({ pubco with debts := 600000000 } : NetWorth).addition = 0 := by decide

-- 89(5): an amalgamation of a CCPC with a $300,000 pool that paid $100,000 of eligible dividends (none excessive), a CCPC
-- with a −$50,000 pool, and the former public company: $200,000 − $50,000 + $1,800,000.
example : total [.ccpc 30000000 10000000 0, .ccpc (-5000000) 0 0, .other pubco] = 195000000 := by decide
-- 89(6): a CCPC subsidiary wound up into its parent brings its $300,000 pool, less the $100,000.
example : total [.ccpc 30000000 10000000 0] = 20000000 := by decide

end Canteen.Tests.GripAdditions
