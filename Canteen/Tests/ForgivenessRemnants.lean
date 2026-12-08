import Canteen.ITA.S80.ForgivenessRemnants

/-!
# Tests: 80(14), (14.1), (15), (16), (18), 80.01(5.1), 80.04(12) to (14)

Constructed examples.
-/

namespace Canteen.Tests.ForgivenessRemnants

open Canteen Canteen.ITA Canteen.ITA.ForgivenessRemnants

-- 80(14.1): $500,000 forgiven in the year; the parent has $800,000 of losses and pools, a sister $150,000: $650,000.
example : grossTaxAttributes 500000_00 [800000_00, 150000_00] = 650000_00 := by decide
-- (14): less $200,000 of A now, $100,000 earlier and $50,000 transferred under 80.04: $300,000.
example : residualBalance 650000_00 200000_00 100000_00 50000_00 0 = 300000_00 := by decide

-- 80(15): a member's 80(13) share would be $120,000; it claims $90,000: $90,000, its own forgiven amount.
example : memberDeduction 90000_00 120000_00 = 90000_00 ∧ memberForgiven 90000_00 = 90000_00 := by decide
example : memberDeduction 150000_00 120000_00 = 120000_00 := by decide

-- 80(16): claiming 61.3 with $40,000 designated of $100,000 possible: the Minister designates $100,000.
example : designations 40000_00 100000_00 true = 100000_00 ∧ designations 40000_00 100000_00 false = 40000_00 := by decide

-- 80(18): a partnership wants to grind $300,000 from land with an adjusted cost base of $1,000,000 worth $800,000:
-- $200,000.
example : partnershipCapitalDesignation 300000_00 1000000_00 800000_00 = 200000_00 := by decide

-- 80.01(5.1): a $10,000,000 note from the subsidiary trust settled for nothing on the wind-up, adjusted cost base
-- $10,000,000 with $400,000 of interest included: on election, $10,400,000 paid; without, nil.
example : siftDebtPayment 0 10000000_00 400000_00 true = 10400000_00 ∧ siftDebtPayment 0 10000000_00 400000_00 false = 0 := by decide

-- 80.04(12)(b): a member who joined on day 400, the settlement on day 100: years ending on day 380 are not
-- assessable against it, day 450 are.
example : memberAssessable 380 100 400 = false ∧ memberAssessable 450 100 400 = true := by decide

example : (explain 650000_00 200000_00 100000_00 50000_00 0).conclusion = true := by decide

end Canteen.Tests.ForgivenessRemnants
