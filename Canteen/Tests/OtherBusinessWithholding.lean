import Canteen.ITA.S212.OtherBusinessWithholding

/-!
# Tests: 212(1)(e), (g), (i)

Constructed examples.
-/

namespace Canteen.Tests.OtherBusinessWithholding

open Canteen Canteen.ITA Canteen.ITA.OtherBusinessWithholding

-- A non-resident owner of a timber limit is paid $8 a cubic metre: $40,000 for the year, 25% withheld.
example : (Payment.timber 40000_00 true).tax = 10000_00 := by decide
-- A fixed $40,000 for the right to cut, whatever is cut: not a timber royalty.
example : (Payment.timber 40000_00 false).tax = 0 := by decide

-- A co-operative pays a non-resident member a $3,000 patronage dividend; a treaty limits the rate to 15%.
example : (Payment.patronage 3000_00).tax 15 = 450_00 := by decide

-- A Canadian buyer pays a non-resident vendor $200,000 for a non-compete covenant: $50,000.
example : (Payment.covenant 200000_00 false).tax = 50000_00 := by decide
-- An amount 214(15) deems interest is not taxed under (i).
example : (Payment.covenant 200000_00 true).tax = 0 := by decide

example : (explain (Payment.covenant 200000_00 false)).conclusion = true := by decide

end Canteen.Tests.OtherBusinessWithholding
