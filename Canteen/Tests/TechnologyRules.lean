import Canteen.ITA.S127_45.TechnologyRules

/-!
# Tests: section 127.45, the rest

Constructed examples.
-/

namespace Canteen.Tests.TechnologyRules

open Canteen Canteen.ITA Canteen.ITA.TechnologyRules

-- (1.1): a $300,000,000 leasehold in a small modular reactor, ended when worth $250,000,000.
example : leaseholdCost 300000000_00 = 300000000_00 ∧ leaseholdProceeds true 250000000_00 = 250000000_00 := by decide

-- (3): filing-due day 180, the 2026 date day 400.
example : formTimely 545 180 400 = true ∧ formTimely 546 180 400 = false := by decide

-- (5.1), (5.2).
example : qualifies true true = false ∧ qualifies true false = true := by decide
example : nonCleanUse true true true = false ∧ nonCleanUse true false true = true := by decide

-- (9), (7): $2,000,000 of a $10,000,000 heat pump system unpaid: $8,000,000 now, $2,000,000 when paid.
example : costNow 10000000_00 2000000_00 = 8000000_00 ∧ laterCost 2000000_00 false = 2000000_00 := by decide

-- (8): a 50% member's share of a $3,000,000 partnership credit.
example : memberShare 3000000_00 1 2 = 1500000_00 := by decide

-- (16), (17): a partnership's solar array, $3,000,000 of credit included at 30%, sold at arm's length for $4,000,000:
-- the lesser of $3,000,000 and $1,200,000; a 50% member adds $600,000.
def solar : PartnershipEvent := { included := 3000000_00, pct := 30, armsLength := true, proceeds := 4000000_00, fairMarketValue := 0 }
example : solar.amount = 1200000_00 ∧ memberShare solar.amount 1 2 = 600000_00 := by decide
-- To a related buyer, worth $12,000,000: the whole $3,000,000.
example : { solar with armsLength := false, fairMarketValue := 12000000_00 }.amount = 3000000_00 := by decide
-- Bought 11 years ago: none.
example : { solar with within10 := false }.amount = 0 := by decide

example : formerMemberLimit 600000_00 1500000_00 = 600000_00 := by decide

example : (explain solar).conclusion = true := by decide

end Canteen.Tests.TechnologyRules
