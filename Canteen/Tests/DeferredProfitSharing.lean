import Canteen.ITA.S147.DeferredProfitSharing

/-!
# Tests: deferred profit sharing plans (147)

Constructed examples.
-/

namespace Canteen.Tests.DeferredProfitSharing

open Canteen Canteen.ITA Canteen.ITA.DeferredProfitSharing

-- In 2024 (money purchase limit $32,490) Omar earns $90,000 and his employer allocates $12,000 to his DPSP: within half
-- the limit ($16,245) and 18% of pay ($16,200). He is also in no pension plan.
def omar : Limits :=
  { credits := 1200000, groupCredits := 1200000, groupPa := 1200000, compensation := 9000000,
    groupCompensation := 9000000, moneyPurchaseLimit := 3249000 }
example : withinLimits omar = true := by decide
-- $17,000 would break both caps.
example : withinLimits { omar with credits := 1700000, groupCredits := 1700000, groupPa := 1700000 } = false := by decide

-- The employer pays the $12,000 within 120 days of year end: deductible.
example : employerDeduction 1200000 true false = 1200000 := by decide

-- On retiring Omar takes $40,000 cash and employer shares worth $60,000 that cost the plan $25,000, and elects: $35,000
-- is excluded and $65,000 included; his cost of the shares is $25,000.
def shares : SharePayment := { fmv := 6000000, costAmount := 2500000 }
example : inclusion 10000000 0 (some shares) = 6500000 := by decide
-- Two blocks worth $45,000 and $15,000 share the $25,000 cost three to one.
example : shareCost 2500000 4500000 6000000 = 1875000 := by decide

-- Moving $100,000 directly to his RRSP is sheltered; to a two-member DPSP it is not; nor are periodic payments.
example : sheltered { amount := 10000000, dest := .rrsp } = 10000000 := by decide
example : sheltered { amount := 10000000, dest := .dpsp false } = 0 := by decide
example : sheltered { amount := 10000000, dest := .rrif, periodic := true } = 0 := by decide
-- If $17,000 had been allocated that year, that part and its earnings, say $17,500, do not move tax-free.
example : sheltered { amount := 10000000, dest := .rrsp, tainted := 1750000 } = 8250000 := by decide

#guard (explain { amount := 10000000, dest := .rrsp }).conclusion

end Canteen.Tests.DeferredProfitSharing
