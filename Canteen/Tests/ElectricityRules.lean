import Canteen.ITA.S127_491.ElectricityRules

/-!
# Tests: section 127.491, the rest

Constructed examples.
-/

namespace Canteen.Tests.ElectricityRules

open Canteen Canteen.ITA Canteen.ITA.ElectricityRules

-- (4): a $2,000,000,000 leasehold in a reactor; ended when worth $1,500,000,000.
def lease : Leasehold := { leaseholdCost := 2000000000_00, acquiredAt := 100 }
example : lease.capitalCost = 2000000000_00 ∧ lease.proceeds = none := by decide
example : { lease with ceasedAt := some 9000, fairMarketValue := 1500000000_00 }.proceeds = some 1500000000_00 := by
  decide

-- (6), (7).
example : formTimely 500 180 400 = true ∧ formTimely 600 180 400 = false ∧ acquiredAt 50 20 = 50 := by decide

-- (9): a $500,000,000 wind farm with $50,000,000 of federal assistance and $20,000,000 of preliminary work:
-- $430,000,000; part of it got the clean hydrogen credit: none.
def wind : Cost := { cost := 500000000_00, excluded := 20000000_00, assistance := 50000000_00 }
example : wind.net = 430000000_00 ∧ { wind with otherCredit := true }.net = 0 := by decide
-- (14): $30,000,000 unpaid after 180 days: out now, in when paid.
example : { wind with unpaid := 30000000_00 }.net = 400000000_00 ∧ laterCost 30000000_00 false = 30000000_00 := by
  decide
-- (32): environmental non-compliance when it became available for use: not clean electricity property.
example : { wind with nonCompliant := true }.net = 0 := by decide

-- (12): a 40% partner's share of a $60,000,000 credit.
example : memberShare 60000000_00 40 100 = 24000000_00 := by decide

-- (21): $30,000,000 of credits on a gas plant, report 73 days late: $240,000.
example : reportPenalty 30000000_00 73 = 240000_00 ∧ reportDue 20 = true ∧ reportDue 21 = false := by decide

-- (17) with (22) and (33): a $15,000,000 credit on $100,000,000 sold for $60,000,000: $9,000,000; to a related
-- qualifying entity: none; unabated running during a pipeline failure: none.
def sale : Event := { credit := 15000000_00, capitalCost := 100000000_00, value := 60000000_00 }
example : sale.recapture = 9000000_00 := by decide
example : { sale with relatedTransfer := true }.recapture = 0 ∧ { sale with temporaryFailure := true }.recapture = 0 := by
  decide

example : formerMemberLimit 5000000_00 7000000_00 = 5000000_00 := by decide

example : (explain sale).conclusion = true := by decide

end Canteen.Tests.ElectricityRules
