import Canteen.ITA.S146.RRSPDeath

/-!
# Tests: the RRSP on death, and withdrawing undeducted premiums (146(8.2), (8.8) to (8.92))

Constructed examples.
-/

namespace Canteen.Tests.RRSPDeath

open Canteen Canteen.ITA Canteen.ITA.RRSPDeath

-- Omar dies with $200,000 in his RRSP, payable to his estate: all of it is in his final return.
example : finalReturn { fmvAtDeath := 20000000, paidOut := 20000000 } = 20000000 := by decide

-- Paid instead as a refund of premiums to his wife, with no change in value: nothing is left in his final return.
example : finalReturn { fmvAtDeath := 20000000, refunds := 20000000, paidOut := 20000000 } = 0 := by decide

-- If the plan grows to $210,000 before the refund is paid, 200/210 of it comes off: $190,476.19, leaving $9,523.81.
def grew : Death := { fmvAtDeath := 20000000, refunds := 20000000, paidOut := 21000000 }
example : refundDeduction grew = 19047619 ∧ finalReturn grew = 952381 := by decide

-- A matured RRSP annuity continuing to his wife is not deemed received at all.
example : deemed { fmvAtDeath := 20000000, matured := true, spousePortion := 20000000 } = 0 := by decide

-- His unmatured RRSP falls to $170,000 before the estate is paid: a $30,000 deduction in the final return.
example : postDeathLoss { fmvAtDeath := 20000000 } 0 0 17000000 = 3000000 := by decide

-- Withdrawing a $5,000 over-contribution the year after it was paid: deducted to offset the inclusion. Paid on purpose
-- to be withdrawn, it is not.
example : undeductedDeduction { amount := 500000, undeducted := 500000 } = 500000 := by decide
example : undeductedDeduction { amount := 500000, undeducted := 500000, abusive := true } = 0 := by decide
-- Withdrawn three years later: too late.
example : undeductedDeduction { amount := 500000, undeducted := 500000, inTime := false } = 0 := by decide

#guard !(explain { fmvAtDeath := 20000000, paidOut := 20000000 }).conclusion

end Canteen.Tests.RRSPDeath
