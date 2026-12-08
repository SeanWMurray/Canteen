import Canteen.ITA.S88.WindUpPartnerships

/-!
# Tests: 88(1)(a)(i), (a.1) to (a.3), (c)(i), (d)(ii.1), (e)

Constructed examples.
-/

namespace Canteen.Tests.WindUpPartnerships

open Canteen Canteen.ITA Canteen.ITA.WindUpPartnerships

-- 88(1)(a): oil and gas rights go up for nil; land at its $300,000 cost amount; a partnership interest and, between
-- two banks, a specified debt obligation are not disposed of.
example : proceeds .resourceProperty 900000_00 = some 0 := by decide
example : proceeds .other 300000_00 = some 300000_00 := by decide
example : proceeds .partnershipInterest 500000_00 = none ∧ proceeds .institutionDebt 100_00 = none := by decide
example : disposedFor88_2_1 .other = false := by decide

-- 88(1)(c): the land's cost to the parent is $300,000 less a $50,000 section 80 reduction, plus a $200,000 bump:
-- $450,000. The partnership interest keeps its $500,000 cost, plus a $100,000 bump.
example : parentCost .other 300000_00 0 50000_00 200000_00 = 450000_00 := by decide
example : parentCost .partnershipInterest 0 500000_00 0 100000_00 = 600000_00 := by decide

-- 88(1)(d)(ii.1): an interest worth $2,000,000, cost $500,000, the partnership holding equipment $400,000 over cost and
-- inventory $300,000 over cost: deemed worth $1,300,000, so $800,000 of bump room.
def lp : Interest :=
  { fairMarketValue := 2000000_00, costAmount := 500000_00, depreciableGain := 400000_00,
    resourceValue := 0, inventoryGain := 300000_00 }
example : lp.excluded = 700000_00 ∧ lp.bumpValue = 1300000_00 ∧ lp.bumpRoom 500000_00 = 800000_00 := by decide
-- A resource partnership: $3,000,000 of reserves exceeds the $1,500,000 accrued gain, so only the cost is left.
example : ({ lp with resourceValue := 3000000_00 } : Interest).bumpRoom 500000_00 = 0 := by decide
-- (e): $600,000 of land dropped in under 97(2) in the series also comes out: $700,000 deemed value, $200,000 room.
example : ({ lp with droppedInValue := 600000_00 } : Interest).bumpRoom 500000_00 = 200000_00 := by decide
-- If the partnership held no (A) to (C) property, the drop-in stays in A.
example : ({ lp with droppedInValue := 600000_00, holdsIneligible := false } : Interest).valueA = 2000000_00 := by
  decide

example : (explain lp 500000_00).conclusion = true := by decide

end Canteen.Tests.WindUpPartnerships
