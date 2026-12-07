import Canteen.ITA.S161.InstalmentInterest

/-!
# Tests: 157(2) to (4), 161(4), (4.01), (6) to (11), 161.1

Constructed examples.
-/

namespace Canteen.Tests.InstalmentInterest

open Canteen Canteen.ITA Canteen.ITA.InstalmentInterest

-- 157(3): a $10,000 monthly instalment, a $24,000 dividend refund and $36,000 of refundable film credits: $5,000.
example : monthly 10000_00 24000_00 36000_00 = 5000_00 := by decide
-- (3.1): a quarterly CCPC: $30,000 less $6,000 and $9,000.
example : quarterly 30000_00 24000_00 36000_00 = 15000_00 := by decide

-- 161(4.01): a sole proprietor's instalments by current year $8,000, prior year $12,000, notice $10,000: $8,000.
example : leastMethod [8000_00, 12000_00, 10000_00] = 8000_00 := by decide

-- (6): interest from day 120 to 485, postponed from day 200 to 400 for blocked income: 165 days.
example : interestDays 120 485 200 400 = 165 ∧ interestDays 120 485 600 700 = 365 := by decide
-- (6.1): a foreign reassessment notified on day 500: interest from day 590.
example : foreignAdjustmentStart 90 500 = 590 := by decide

-- (7): a 2024 loss carried back to 2022 reducing its tax by $40,000: interest on 2022 runs on the full tax until 30
-- days after the latest of January 1, 2025 (day 1000), the 2024 return (day 1150) and the request (day 1160).
example : taxForInterest 60000_00 40000_00 = 100000_00 ∧ carrybackPaidOn 1000 1150 0 1160 = 1190 := by decide

-- (11): a late-filing penalty's interest from the return's due date.
example : penaltyInterestFrom .returnPenalty 180 90 0 400 = 180 ∧ penaltyInterestFrom .other 180 90 0 400 = 400 := by decide

-- 161.1: a $50,000 accumulated overpayment for 2023 against a $30,000 accumulated underpayment for 2021: up to
-- $30,000, effective once both accrue, applied within 90 days.
def offset : Reallocation :=
  { overpayment := 50000_00, underpayment := 30000_00, requested := 30000_00, effective := 800,
    refundInterestFrom := 700, arrearsInterestFrom := 500, applied := 950, latestNotice := 900 }
example : offset.valid = true ∧ offset.after = (20000_00, 0) := by decide
-- Too much, too early, or too late: not valid.
example : ({ offset with requested := 40000_00 } : Reallocation).valid = false := by decide
example : ({ offset with effective := 600 } : Reallocation).valid = false := by decide
example : ({ offset with applied := 1000 } : Reallocation).valid = false := by decide
-- (5): $10,000 of it already refunded with $300 of interest: $10,300 payable again.
example : repayable 10000_00 300_00 = 10300_00 := by decide

example : (explain offset).conclusion = true := by decide

end Canteen.Tests.InstalmentInterest
