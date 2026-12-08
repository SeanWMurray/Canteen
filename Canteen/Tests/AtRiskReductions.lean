import Canteen.ITA.S96.AtRiskReductions

/-!
# Tests: 96(2.1)(b)(ii) to (iv), (f), 96(2.3), 111(1)(e)(ii)

Constructed examples.
-/

namespace Canteen.Tests.AtRiskReductions

open Canteen Canteen.ITA Canteen.ITA.AtRiskReductions

-- A limited partner in an exploration partnership has $100,000 at risk and a $90,000 share of business losses. The
-- partnership flows out $15,000 of investment tax credits and $20,000 of Canadian exploration expense: the room is
-- $65,000, so $65,000 is deductible and $25,000 is a limited partnership loss.
def explorer : Period := { atRisk := 100000_00, loss := 90000_00, credits := 15000_00, resourceExpenses := 20000_00 }
example : explorer.room = 65000_00 ∧ explorer.deductible = 65000_00 ∧ explorer.limitedPartnershipLoss = 25000_00 := by
  decide
-- Without the credits and expenses, the whole loss would be deductible.
example : ({ explorer with credits := 0, resourceExpenses := 0 } : Period).deductible = 90000_00 := by decide
-- A $40,000 farming loss also comes off the room for the other losses.
example : ({ explorer with farmLoss := 40000_00 } : Period).deductible = 25000_00 := by decide

-- (f): the limited partner is itself a partnership: its share of the loss is cut to $65,000 and nothing carries.
example : ({ explorer with memberIsPartnership := true } : Period).partnershipShare = 65000_00 ∧
    ({ explorer with memberIsPartnership := true } : Period).limitedPartnershipLoss = 0 := by decide

-- 111(1)(e): next year, $80,000 at risk, a $10,000 share of losses and $5,000 of credits: the $25,000 carried forward
-- is deductible in full (room $65,000). With $60,000 of resource expenses as well, only $5,000.
def nextYear : Period := { atRisk := 80000_00, loss := 10000_00, credits := 5000_00, lossesCarried := 25000_00 }
example : nextYear.carryforwardDeduction = 25000_00 := by decide
example : ({ nextYear with resourceExpenses := 60000_00 } : Period).carryforwardDeduction = 5000_00 := by decide

-- 96(2.3): an interest bought for $50,000 from a partner whose adjusted cost base was $20,000 counts at $20,000; from
-- one whose cost was negative, at nil; where the transferor's cost cannot be determined, at the (c), (d) amounts.
example : transfereeCost 50000_00 (some 20000_00) 0 = 20000_00 := by decide
example : transfereeCost 50000_00 (some (-5000_00)) 0 = 0 := by decide
example : transfereeCost 50000_00 none 30000_00 = 30000_00 := by decide

example : (explain explorer).conclusion = true := by decide

end Canteen.Tests.AtRiskReductions
