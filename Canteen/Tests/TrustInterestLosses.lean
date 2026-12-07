import Canteen.ITA.S107.TrustInterestLosses

/-!
# Tests: 107(1), (1.1), (6)

Constructed examples.
-/

namespace Canteen.Tests.TrustInterestLosses

open Canteen Canteen.ITA Canteen.ITA.TrustInterestLosses

-- 107(1)(a): an interest in a family trust with an adjusted cost base of $10,000 and a cost amount of $60,000 (less
-- $5,000 of 53(2)(g.1) amounts): $55,000. Bought, with the trust now non-resident: $10,000.
example : acbForGain 10000_00 60000_00 5000_00 true false = 55000_00 := by decide
example : acbForGain 10000_00 60000_00 5000_00 true true = 10000_00 := by decide

-- 107(1)(c): a holding company's $100,000 loss on its trust units, after the trust designated $30,000 of 104(19)
-- dividends ($25,000 deducted under 112) and $10,000 of 104(20) dividends: $65,000.
def ds : Designations := { taxable19 := 30000_00, deductible19 := 25000_00, designated20 := 10000_00 }
example : reducedLoss 100000_00 .corporation ds = 65000_00 := by decide
-- An individual: only the 104(20) amounts, $90,000; a trust, $60,000; a mutual fund trust, untouched.
example : reducedLoss 100000_00 .individual ds = 90000_00 ∧ reducedLoss 100000_00 .trust ds = 60000_00 ∧
    reducedLoss 100000_00 .mutualFundTrust ds = 100000_00 := by decide
-- A later disposition, with $35,000 already used: a $50,000 loss loses nothing.
example : reducedLoss 50000_00 .corporation { ds with alreadyUsed := 35000_00 } = 50000_00 := by decide
-- A $20,000 loss: wiped out, using $20,000.
example : reducedLoss 20000_00 .corporation ds = 0 ∧ usedNow 20000_00 .corporation ds = 20000_00 := by decide

-- 107(1)(e): units held as inventory, cost amount $80,000, with $15,000 of returns of capital payable: $65,000.
example : inventoryCostAmount 80000_00 15000_00 = 65000_00 := by decide

-- 107(1.1): a beneficiary's interest is nil; one bought from the beneficiary for $40,000 costs $40,000.
example : interestCost .none = 0 ∧ interestCost (.bought 40000_00) = 40000_00 := by decide

-- 107(6): land sold at a $200,000 loss, $120,000 of it accrued while an offshore trust held it (not taxable Canadian
-- property): $80,000; while a Canadian trust in which an affiliate had an interest held it: no reduction.
example : vendorLoss 200000_00 [{ accrued := 120000_00, nonResident := true }] = 80000_00 := by decide
example : vendorLoss 200000_00 [{ accrued := 120000_00 }] = 200000_00 := by decide
-- A Canadian trust in which no one in the group had an interest: $80,000.
example : vendorLoss 200000_00 [{ accrued := 120000_00, groupInterest := false }] = 80000_00 := by decide

example : (explain 100000_00 .corporation ds).conclusion = true := by decide

end Canteen.Tests.TrustInterestLosses
