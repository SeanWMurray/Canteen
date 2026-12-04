import Canteen.ITA.S53.ForgivenBaseCarryover

/-!
# Tests: carrying debt-forgiveness reductions over

Constructed examples.
-/

namespace Canteen.Tests.ForgivenBaseCarryover

open Canteen Canteen.ITA Canteen.ITA.ForgivenBaseCarryover

-- 53(1.1): a 1972 section 85 transfer for a note: agreed amount $100,000, note worth $70,000: $30,000 contributed.
example : contribution true true false 100000_00 70000_00 = 30000_00 ∧ contribution true true true 100000_00 70000_00 = 0 := by
  decide

-- 53(1.2): three flow-through entity units all worth nil: $1 each.
example : valueEach [0, 0, 0] = [100, 100, 100] ∧ valueEach [0, 500_00] = [0, 500_00] := by decide

-- 53(4): shares whose cost was reduced by $40,000 under 53(2)(g.1), rolled under 85(1) at a $10,000 gain: $30,000 carried
-- to the corporation, deducted and added back.
def rollover : Transfer := { route := .listed, vendorReductions := 40000_00, vendorGain := 10000_00 }
example : rollover.carried = 30000_00 ∧ rollover.transfereeBase 90000_00 = (90000_00, 30000_00) := by decide
-- 53(5): a sale to a sister corporation (not at arm's length even ignoring an option): $30,000; only because of an
-- option: nothing.
example : { rollover with route := .nonArmsLength true }.carried = 30000_00 ∧
    { rollover with route := .nonArmsLength false }.carried = 0 := by decide
-- 53(6): an amalgamation: the predecessor's $40,000.
example : { rollover with route := .amalgamation, vendorGain := 0 }.carried = 40000_00 := by decide
-- An arm's length sale: nothing.
example : { rollover with route := .armsLength }.carried = 0 := by decide

example : (explain rollover).conclusion = true := by decide

end Canteen.Tests.ForgivenBaseCarryover
