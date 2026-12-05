import Canteen.ITA.S127_49.ManufacturingRules

/-!
# Tests: section 127.49, the rest

Constructed examples.
-/

namespace Canteen.Tests.ManufacturingRules

open Canteen Canteen.ITA Canteen.ITA.ManufacturingRules

-- (2.1), (2.2): a mine expected to produce 1,000 t of nickel (a qualifying material) and 2,000 t of iron ore. At fair
-- market value, nickel $20,000/t and iron $120/t: $20,000,000 of $20,240,000, primarily qualifying. Under safe harbour
-- prices of $15,000 and $8,000: $15,000,000 of $31,000,000, not.
def outs : List Output := [⟨1000, 20000_00, 15000_00, true⟩, ⟨2000, 120_00, 8000_00, false⟩]
example : primarilyTargets outs .specifiedFmv = true ∧ primarilyTargets outs .safeHarbour = false := by decide
example : miningCredit 3000000_00 true true outs .specifiedFmv = 3000000_00 := by decide
-- Uncertified: nil.
example : miningCredit 3000000_00 false true outs .specifiedFmv = 0 := by decide

-- (3), (4).
example : formTimely 545 180 400 = true ∧ acquiredAt 10 90 = 90 := by decide

-- (5): $10,000,000 of equipment with $1,000,000 of assistance: $9,000,000; part credited under CCUS: nil.
example : capitalCost 10000000_00 0 1000000_00 false = 9000000_00 ∧ capitalCost 10000000_00 0 0 true = 0 := by decide
example : laterCost 1000000_00 false = 1000000_00 := by decide

-- (8), (13).
example : memberShare 3000000_00 30 100 = 900000_00 := by decide
example : recaptureApplies true true = false ∧ recaptureApplies true false = true := by decide

-- (16), (17): $900,000 included at 30%, sold at arm's length for $1,000,000: $300,000; to a related buyer worth
-- $5,000,000: all $900,000.
example : partnershipAmount 900000_00 30 true 1000000_00 0 true = 300000_00 := by decide
example : partnershipAmount 900000_00 30 false 0 5000000_00 true = 900000_00 := by decide
example : formerMemberLimit 300000_00 100000_00 = 100000_00 := by decide

example : (explain outs .specifiedFmv).conclusion = true := by decide

end Canteen.Tests.ManufacturingRules
