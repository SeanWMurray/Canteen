import Canteen.ITA.S59.ResourceDisposals

/-!
# Tests: 59(1), (1.1), (3.2)

Constructed examples.
-/

namespace Canteen.Tests.ResourceDisposals

open Canteen Canteen.ITA Canteen.ITA.ResourceDisposals

-- 59(1): an Alberta producer sells its Colombian concession for $12,000,000 ($9,000,000 receivable this year), with
-- $300,000 of legal costs, designating $5,000,000 against its Colombian foreign resource pool: $3,700,000.
example : inclusion 9000000_00 300000_00 5000000_00 = 3700000_00 := by decide
-- The rest, receivable next year: included then.
example : inclusion 3000000_00 0 0 = 3000000_00 := by decide

-- (1.1): a 40% partner in a partnership selling a North Sea licence for $5,000,000 with $100,000 of costs: deemed
-- proceeds of $1,960,000, against which it designates $1,000,000: $960,000.
example : partnerProceeds 5000000_00 100000_00 4000 = 1960000_00 := by decide
example : partnerInclusion 5000000_00 100000_00 4000 1000000_00 = 960000_00 := by decide

-- (3.2): a $200,000 negative CCDE and a $50,000 negative CFRE: $250,000.
example : ({ ccde := 200000_00, cfre := 50000_00 } : Negative).total = 250000_00 := by decide

example : (explain 9000000_00 300000_00 5000000_00).conclusion = true := by decide

end Canteen.Tests.ResourceDisposals
