import Canteen.ITA.S13.GoodwillClass

/-!
# Tests: goodwill and class 14.1, 13(34) to (39), 20(1)(b)

A proprietor had $75,000 of cumulative eligible capital at the end of 2016, $30,000 of it for a licence. Constructed
examples.
-/

namespace Canteen.Tests.GoodwillClass

open Canteen Canteen.ITA Canteen.ITA.GoodwillClass

def opening : Transition := { cec := 7500000, others := [3000000] }

-- 13(38): a capital cost of $100,000 (4/3 × $75,000), $25,000 deemed claimed, so the undepreciated capital cost stays
-- $75,000; the licence takes $30,000 of it, goodwill $70,000.
example : opening.capitalCost = 10000000 ∧ opening.deemedAllowance = 2500000 ∧ opening.ucc = 7500000 := by decide
example : opening.goodwillCost = 7000000 := by decide
-- 13(39): selling the goodwill for $200,000: a quarter of its $70,000 capital cost, $17,500, is added back to the class
-- so it is not recaptured.
example : deemedAddition 20000000 7000000 (goodwillLimit 7000000 0) = 1750000 := by decide
-- A second sale after that has no room left.
example : deemedAddition 20000000 7000000 (goodwillLimit 7000000 1750000) = 0 := by decide

-- 13(34)(c): part of the business sold with $30,000 for goodwill: $30,000 of its $70,000 cost goes.
example : disposedCost 7000000 3000000 = 3000000 ∧ costAfter 7000000 3000000 = 4000000 := by decide
-- 13(35): a capital outlay that buys no property, and is not deductible: goodwill; to a shareholder, or for shares: not.
example : ({ amount := 1000000 } : Outlay).goodwill = 1000000 := by decide
example : ({ amount := 1000000, toMember := true } : Outlay).goodwill = 0 ∧ ({ amount := 1000000, forShares := true } : Outlay).goodwill = 0 := by
  decide
-- 13(37): a $50,000 capital receipt, $5,000 spent to get it.
example : receiptProceeds 5000000 500000 false = 4500000 := by decide

-- 20(1)(b): $4,000 of incorporation costs: $3,000; $1,000 already claimed by another: $2,000.
example : incorporation 400000 0 = 300000 ∧ incorporation 400000 100000 = 200000 := by decide

end Canteen.Tests.GoodwillClass
