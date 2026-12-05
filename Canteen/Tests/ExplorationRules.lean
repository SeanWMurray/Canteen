import Canteen.ITA.S66.ExplorationRules

/-!
# Tests: 66(1), (3), (4.1) to (4.3), (5), (10.4), (11.5), (11.6) and (15.1)

Constructed examples.
-/

namespace Canteen.Tests.ExplorationRules

open Canteen Canteen.ITA Canteen.ITA.ExplorationRules

-- (1): $500,000 of old expenses, $300,000 of income with $50,000 of intercorporate dividends: $250,000.
example : principalBusiness 500000_00 300000_00 50000_00 = 250000_00 := by decide
example : other 500000_00 100000_00 = 100000_00 := by decide
-- (5): a dealer in mining claims: no resource deductions.
example : resourceDeductionsAllowed false true = false ∧ resourceDeductionsAllowed true true = true := by decide

-- (4.2): $900,000 allocated by expenses of 2 and 1 between two countries.
example : allocate 900000_00 [2, 1] = [600000_00, 300000_00] := by decide

-- (10.4)(a): $100,000 paid for shares of a joint exploration corporation that renounces $120,000: cost nil, $20,000 gain.
example : renounce ⟨120000_00, 0⟩ (.capital 100000_00) = (0, 20000_00) := by decide
-- $80,000 renounced: cost $20,000, no gain.
example : renounce ⟨80000_00, 0⟩ (.capital 100000_00) = (20000_00, 0) := by decide
-- (c): no property received, $30,000 already taken off share cost under 53(2)(f.1): $50,000 into 59(3.2)(e).
example : renounce ⟨80000_00, 30000_00⟩ .nothing = (0, 50000_00) := by decide

-- (11.6): a trust with a 25% wind-up share of a partnership's $4,000,000 of resource property: $1,000,000; its
-- production income the lesser of $300,000 actual and $250,000 at 25%.
example : deemedHolding 4000000_00 25 100 = 1000000_00 ∧ productionIncome 300000_00 250000_00 = 250000_00 := by decide
example : laterSuccessor true = false ∧ counted true 1 = 0 ∧ affiliatedThroughout true true = true := by decide

example : (explain ⟨120000_00, 0⟩ (.capital 100000_00)).conclusion = true := by decide

end Canteen.Tests.ExplorationRules
