import Canteen.ITA.S127.RelatedSupplies

/-!
# Tests: SR&ED services and property bought from non-arm's length suppliers, 127(11.5) to (11.8)

Constructed examples.
-/

namespace Canteen.Tests.RelatedSupplies

open Canteen Canteen.ITA Canteen.ITA.RelatedSupplies

-- A subsidiary does SR&ED for its parent at a cost of $80,000 and charges $100,000: the parent's expenditure is $80,000.
example : expenditure 10000000 (.mk 8000000 0 0 0 []) = 8000000 := by decide
-- $5,000 of the subsidiary's cost was bonuses: $75,000.
example : expenditure 10000000 (.mk 8000000 500000 0 0 []) = 7500000 := by decide
-- The subsidiary's $80,000 includes $30,000 paid to a sister corporation whose own cost was $20,000: $70,000.
example : expenditure 10000000 (.mk 8000000 0 0 0 [(3000000, .mk 2000000 0 0 0 [])]) = 7000000 := by decide
-- ... and the sister received $5,000 of provincial assistance for it: $65,000.
example : expenditure 10000000 (.mk 8000000 0 0 0 [(3000000, .mk 2000000 0 500000 0 [])]) = 6500000 := by decide
-- (11.8)(a): $10,000 of the subsidiary's cost would not be a qualified expenditure of the parent: $70,000.
example : expenditure 10000000 (.mk 8000000 0 0 1000000 []) = 7000000 := by decide
-- Charged below cost ($60,000): what was paid.
example : expenditure 6000000 (.mk 8000000 0 0 0 []) = 6000000 := by decide
-- (11.5)(b): shared-use equipment costing $100,000: $25,000 at the end of each period.
example : sharedUse 10000000 = 2500000 := by decide

end Canteen.Tests.RelatedSupplies
