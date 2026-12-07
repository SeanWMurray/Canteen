import Canteen.ITA.S144.ProfitSharing

/-!
# Tests: 144

Constructed examples.
-/

namespace Canteen.Tests.ProfitSharing

open Canteen Canteen.ITA Canteen.ITA.ProfitSharing

-- 144(1), (10): a plan paying 10% of profits, allocating everything: qualifies; "out of profits" without the election:
-- not; failing to allocate a year's income: not, and the trust pays tax.
example : ({} : Plan).qualifies = true ∧ ({ profitBased := false } : Plan).qualifies = false := by decide
example : ({ profitBased := false, outOfProfitsElected := true } : Plan).qualifies = true := by decide
example : trustTax {} 12000_00 = 0 ∧ trustTax { allocatesAll := false } 12000_00 = 12000_00 := by decide

-- (5): a December year-end employer paying $50,000 in the year and $30,000 on April 15 (105 days): $80,000; $20,000
-- on May 15 (135 days): next year.
def payments : List Payment := [{ amount := 50000_00 }, { amount := 30000_00, daysAfter := 105 }, { amount := 20000_00, daysAfter := 135 }]
example : employerDeduction payments = 80000_00 := by decide
-- Already deducted last year: not again.
example : employerDeduction [{ amount := 30000_00, daysAfter := 105, deductedBefore := true }] = 0 := by decide

-- (3), (4), (8): an employee allocated $6,000 of contributions and interest, a $2,000 capital gain, and $1,500 of
-- Canadian dividends (all for (8)): includes $6,000, has the $2,000 gain, and a $1,500 taxable dividend.
def alloc : Allocation := { other := 6000_00, capitalGains := 2000_00, dividends := 1500_00, dividendsFor8 := 1500_00 }
example : alloc.included = 6000_00 ∧ alloc.gainsAndLosses = (2000_00, 0) ∧ alloc.deemedDividend = 1500_00 := by decide
example : validFor8 1500_00 [alloc] = true ∧ validFor8 1000_00 [alloc] = false := by decide

-- (8.1): $900 of US tax on $6,000 of US dividends, $2,000 designated to the employee: $300.
example : foreignTaxShare 900_00 2000_00 6000_00 = 300_00 := by decide
-- (4.2): shares worth $80,000 costing $50,000: $60,000 may be designated; $90,000 may not.
example : electedProceeds 80000_00 50000_00 60000_00 = some 60000_00 ∧ electedProceeds 80000_00 50000_00 90000_00 = none := by decide

-- (6), (7): a $20,000 payout, of which $12,000 was included before, $3,000 was the employee's and $2,000 allocated gains,
-- less $1,000 of allocated losses: $4,000 included.
def shown : Shown := { ownPayments := 3000_00, previouslyIncluded := 12000_00, allocatedGains := 2000_00, allocatedLosses := 1000_00 }
example : shown.total = 16000_00 ∧ receiptIncluded 20000_00 shown = 4000_00 := by decide

-- (7.1): shares costing the trust $30,000 and $10,000 distributed, $32,000 shown: costs $24,000 and $8,000; the trust's
-- proceeds $40,000.
example : distributedCosts 32000_00 [30000_00, 10000_00] = [24000_00, 8000_00] ∧ trustProceeds [30000_00, 10000_00] = 40000_00 := by decide

-- (9): leaving with $10,000 of contingent allocations included, $400 of it 82(1)(b) gross-up, and $1,600 of (8)
-- dividends: $9,200.
example : ceasingDeduction 10000_00 400_00 1600_00 0 = 9200_00 := by decide

example : (explain alloc).conclusion = true := by decide

end Canteen.Tests.ProfitSharing
