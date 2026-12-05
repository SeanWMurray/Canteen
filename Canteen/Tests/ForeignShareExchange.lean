import Canteen.ITA.S85_1.ForeignShareExchange

/-!
# Tests: section 85.1, the rest

Constructed examples.
-/

namespace Canteen.Tests.ForeignShareExchange

open Canteen Canteen.ITA Canteen.ITA.ForeignShareExchange

-- (2.2), (6.1): a plan of arrangement issuing the buyer's listed shares to a depositary trust.
example : throughTrust true true true = true ∧ throughTrust false true true = false := by decide

-- (4.1): a partnership one of whose members deals at arm's length with the acquirer: at arm's length; all members not
-- at arm's length and the acquirer non-resident: a non-arm's length non-resident.
example : armsLengthMembers [false, true] = true ∧ nonArmsNonResident [false, false] true = true := by decide
example : Particular.successor.counts = true ∧ Particular.none.counts = false := by decide

-- (5): a Canadian holds shares of a US company with a $40,000 cost, worth $100,000, exchanged for shares of a Delaware
-- acquirer: no gain, cost $40,000.
def us : Exchange := { acb := 40000_00, value := 100000_00 }
example : us.gain = 0 ∧ us.newCost = 40000_00 := by decide
-- (6)(c): cash too: $60,000 gain, cost $100,000.
example : { us with boot := true }.gain = 60000_00 ∧ { us with boot := true }.newCost = 100000_00 := by decide
-- (6)(b): the vendor controls the acquirer afterwards: no rollover.
example : { us with controlsAfter := true }.rolls = false := by decide
-- Taxable Canadian property carries over for 60 months.
example : { us with wasTcp := true }.tcpMonths = 60 := by decide

-- (7), (8): a 2011 SIFT conversion over 30 days, a unit with a $10 cost amount worth $25, exchanged for a share worth
-- $25: proceeds and cost $10, no benefit; contributed $20, returned $2: B = $18; the corporation's cost $18.
def unit : SiftUnit := { costAmount := 10_00, unitValue := 25_00, shareValue := 25_00, contributed := 20_00, returned := 2_00 }
example : siftApplies 2011 30 true true true true = true ∧ unit.benefit = 0 ∧ unit.corporationCost = 18_00 := by decide
-- A share worth $27: a $2 section 15 benefit.
example : { unit with shareValue := 27_00 }.benefit = 2_00 := by decide
-- (8)(f): paid-up capital up $25,000,000 (A), B $18,000,000, this class $25,000,000: $7,000,000 ground.
example : siftGrind 25000000_00 18000000_00 25000000_00 = 7000000_00 := by decide

example : (explain us).conclusion = true := by decide

end Canteen.Tests.ForeignShareExchange
