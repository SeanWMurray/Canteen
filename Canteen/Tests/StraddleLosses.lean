import Canteen.ITA.S18.StraddleLosses

/-!
# Tests: straddle losses

Constructed examples.
-/

namespace Canteen.Tests.StraddleLosses

open Canteen Canteen.ITA Canteen.ITA.StraddleLosses

-- (17): a long and short gold forward held together: a position; land: not.
example : isPosition [.derivative, .commodity] = true ∧ isPosition [.other] = false := by decide

-- An offsetting short forward held by an affiliate for that purpose; one held by an unrelated person: n/a.
example : ({ eliminatesRisk := true, connected := true } : Offset).holds = true ∧
    ({ eliminatesRisk := true, connected := true, forThatPurpose := false } : Offset).holds = false := by decide
-- (21)(c): highly correlated, held mainly for tax: offsetting.
example : ({ eliminatesRisk := false, correlatedForTax := true } : Offset).holds = true := by decide

-- Successor: entered 10 days after the second position was closed out: a successor; 45 days after: not.
example : successor true true 110 100 = true ∧ successor true true 145 100 = false := by decide

-- (18)-(20): a trader closes the losing leg of a straddle in December, keeping the winning leg.
def straddle : Disposition := {}
example : straddle.deferred = true := by decide
-- A farmer hedging their own wheat: (20)(a).
example : { straddle with productionHedge := true }.deferred = false := by decide

-- (19): a $100,000 loss in 2026; $80,000 of unrecognized profit on the winning leg at the year end: $20,000 deducted,
-- $80,000 deferred. The winning leg is closed in 2027 (nil unrecognized profit): $80,000 deducted.
example : schedule 100000_00 [{ d := 80000_00 }, { d := 0 }] = [20000_00, 80000_00] := by decide
-- Unrecognized profit of $150,000: the whole loss deferred; then half the profit remains: $25,000 more deferred until 2028.
example : schedule 100000_00 [{ d := 150000_00 }, { d := 75000_00 }, { d := 0 }] = [0, 25000_00, 75000_00] := by decide
-- E: a $30,000 unrecognized loss on another offsetting leg: $50,000 deferred.
example : schedule 100000_00 [{ d := 80000_00, e := 30000_00 }] = [50000_00] := by decide

-- (22), (23): an affiliate with a June year end sells the gain position in December for a $120,000 profit; 181 of its
-- 365 days are after the transferor's December year end: $59,506.84 stays unrecognized.
example : stillUnrecognized 120000_00 181 365 = 5950684 := by decide

example : (explain straddle 100000_00 { d := 80000_00 }).conclusion = true := by decide

end Canteen.Tests.StraddleLosses
