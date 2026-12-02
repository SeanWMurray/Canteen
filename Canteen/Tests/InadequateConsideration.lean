import Canteen.ITA.S69.InadequateConsideration

/-!
# Tests: inadequate consideration, 69(1), (1.1), (1.2), (4), (5)

A parent sells land worth $500,000 to their child for $100,000. Constructed examples.
-/

namespace Canteen.Tests.InadequateConsideration

open Canteen Canteen.ITA Canteen.ITA.InadequateConsideration

def land : Transfer := { price := 10000000, fairMarketValue := 50000000 }

-- 69(1)(b)(i): the parent has $500,000 of proceeds; the child's cost stays $100,000: $400,000 counted on one side only.
example : proceeds land = 50000000 ∧ cost land = 10000000 ∧ mismatch land = 40000000 := by decide
-- 69(1)(a): buying at $700,000: the purchaser's cost is $500,000, the vendor's proceeds $700,000.
example : proceeds { land with price := 70000000 } = 70000000 ∧ cost { land with price := 70000000 } = 50000000 := by decide
-- At arm's length (judged), the price stands.
example : proceeds { land with notArmsLength := .judged "J-69" false } = 10000000 ∧ (explain { land with notArmsLength := .judged "J-69" false }).reliesOn = ["J-69"] := by
  decide
-- (b)(ii), (c): a gift, at value both ways.
example : proceeds { land with how := .gift, price := 0 } = 50000000 ∧ cost { land with how := .gift, price := 0 } = 50000000 := by decide
-- (c), (1.1): an inheritance at value; a 70(3) right or thing at the deceased's undeducted cost plus the heir's outlay.
example : cost { land with how := .inheritance false } = 50000000 := by decide
example : cost { land with how := .inheritance true, deceasedCost := 0, ownExpenditures := 100000 } = 100000 := by decide
-- (1.2): sold at its $500,000 value but leased back cheaply to a related person: proceeds at $650,000, its value
-- without the lease.
example : proceeds { land with price := 50000000, underpricedUse := true, valueWithoutAgreement := 65000000 } = 65000000 := by decide

-- 69(4): a corporation's equipment worth $80,000 to a shareholder for $20,000; 69(5): on a winding-up.
example : appropriation 2000000 8000000 true false = 8000000 ∧ appropriation 2000000 8000000 false true = 8000000 := by decide
example : appropriation 2000000 8000000 false false = 2000000 := by decide

end Canteen.Tests.InadequateConsideration
