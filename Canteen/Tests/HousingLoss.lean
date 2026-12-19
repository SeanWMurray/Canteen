import Canteen.ITA.S6.HousingLoss

/-!
# Tests: employer reimbursement of a housing loss (6(19) to (23))

Constructed examples.
-/

namespace Canteen.Tests.HousingLoss

open Canteen Canteen.ITA Canteen.ITA.HousingLoss

-- Priya bought for $500,000; it was worth $520,000 four months ago and $460,000 now, and sells for $455,000 within the
-- year: the loss is $520,000 less $455,000.
def priyaHome : Residence := { acb := 50000000, highestRecentValue := 52000000, value := 46000000, soldFor := some 45500000 }
example : housingLoss priyaHome = 6500000 := by decide

-- Unsold, the loss is measured against today's value.
def priyaKept : Residence := { acb := 50000000, highestRecentValue := 52000000, value := 46000000 }
example : housingLoss priyaKept = 6000000 := by decide

-- A residence that has risen in value has no loss.
example : housingLoss { acb := 30000000, highestRecentValue := 35000000, value := 36000000 } = 0 := by decide

-- On an eligible relocation, her employer pays her $65,000 loss: half of $50,000 over $15,000 is taxed.
def priyaPaid : Reimbursement := { eligible := true, paidNow := 6500000 }
example : benefit priyaPaid = 2500000 := by decide

-- Paid instead $40,000 this year and $25,000 next: $12,500, then $25,000 less $12,500.
example : benefit { eligible := true, paidNow := 4000000 } = 1250000 := by decide
example : benefit { eligible := true, paidBefore := 4000000, paidNow := 2500000, includedBefore := 1250000 } = 1250000 := by decide

-- A move that is not an eligible relocation: all $65,000 is a benefit.
example : benefit { eligible := false, paidNow := 6500000 } = 6500000 := by decide

-- A $12,000 reimbursement on an eligible relocation: nothing.
example : benefit { eligible := true, paidNow := 1200000 } = 0 := by decide

example : (explain priyaPaid).conclusion = true := by decide
