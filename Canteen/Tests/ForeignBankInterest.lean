import Canteen.ITA.S20_2.ForeignBankInterest

/-!
# Tests: 20.2

Constructed examples.
-/

namespace Canteen.Tests.ForeignBankInterest

open Canteen Canteen.ITA Canteen.ITA.ForeignBankInterest

-- 20.2(1): a 365-day year in monthly periods: valid; a 45-day period: not.
example : validPeriods 365 [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31] = true := by decide
example : validPeriods 365 [45, 320] = false ∧ branchAdvance true true = true := by decide

-- (3)(a)(i): assets $1,000M, deposits $800M, advances $200M; $3M of deposit interest and $1M of notional interest:
-- $3M + $1M × $150M/$200M = $3.75M.
def p1 : Period :=
  { assets := 1000000000_00, liabilities := 800000000_00, branchAdvances := 200000000_00,
    interestOnLiabilities := 3000000_00, notionalInterest := 1000000_00 }
example : p1.fullyFunded = true ∧ p1.liabilitiesSuffice = false ∧ p1.deduction = 3750000_00 := by decide

-- (3)(a)(ii): deposits of $1,000M on $1,000M of assets, $4M of interest: $3.8M.
def p2 : Period := { p1 with liabilities := 1000000000_00, interestOnLiabilities := 4000000_00 }
example : p2.liabilitiesSuffice = true ∧ p2.deduction = 3800000_00 := by decide

-- (3)(b): deposits $700M and advances $150M (85%): IL + IBA, plus a $100M claim (room $100M) at 0.4% for the period.
def p3 : Period :=
  { p1 with liabilities := 700000000_00, branchAdvances := 150000000_00,
            claimed := 120000000_00, bankRateBp := 40 }
example : p3.fullyFunded = false ∧ p3.deduction = 4400000_00 := by decide

-- The year: the three periods.
example : yearDeduction [p1, p2, p3] = 11950000_00 := by decide
-- (4): an amount booked outside the branch statements: not counted.
example : counts true false = false := by decide

example : (explain [p1]).conclusion = true := by decide

end Canteen.Tests.ForeignBankInterest
