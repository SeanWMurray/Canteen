import Canteen.ITA.S95.AffiliateIncomeCharacter

/-!
# Tests: a foreign affiliate's active and passive income, 95(1), 95(2)(a)

A foreign finance affiliate earning $1,000,000 of interest from lending. Constructed examples.
-/

namespace Canteen.Tests.AffiliateIncomeCharacter

open Canteen Canteen.ITA Canteen.ITA.AffiliateIncomeCharacter

-- (c): a regulated lender with six full-time employees: an active business.
example : (Item.business 100000000 true true true 60).active = 100000000 := by decide
-- Five: an investment business, so all FAPI; five and a half (the equivalent): active.
example : (Item.business 100000000 true true true 50).passive = 100000000 := by decide
example : (Item.business 100000000 true true true 55).active = 100000000 := by decide
-- A holding company collecting dividends and rents with ten employees, not a listed activity: an investment business.
example : (Item.business 100000000 true false true 100).passive = 100000000 := by decide
-- A manufacturer with two employees: active, whatever its size.
example : (Item.business 100000000 false false true 20).active = 100000000 := by decide

-- 95(2)(a)(ii): interest from a sister affiliate, wholly deductible against its active business earnings: active; 60%: 60%.
example : (Item.property 100000000 (.fact false) 10000).active = 100000000 := by decide
example : (Item.property 100000000 (.fact false) 6000).active = 60000000 ∧ (Item.property 100000000 (.fact false) 6000).passive = 40000000 := by
  decide
-- (2)(a)(i): directly related to a sister affiliate's active business (judged).
example : (Item.property 100000000 (.judged "J-95-2-a-i" true) 0).active = 100000000 := by decide

-- An affiliate with both: $1,000,000 of active lending and $300,000 of portfolio interest.
def affiliate : List Item := [.business 100000000 true true true 60, .property 30000000 (.fact false) 0]
example : active affiliate = 100000000 ∧ passive affiliate = 30000000 := by decide

end Canteen.Tests.AffiliateIncomeCharacter
