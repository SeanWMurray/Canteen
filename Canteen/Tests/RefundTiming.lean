import Canteen.ITA.S129.RefundTiming

/-!
# Tests: the rest of section 129

Constructed examples.
-/

namespace Canteen.Tests.RefundTiming

open Canteen Canteen.ITA Canteen.ITA.RefundTiming

-- (2): a $40,000 refund and $15,000 of unpaid instalments the Minister applies it to: $15,000 applied, $25,000 paid.
example : applied 40000_00 15000_00 true = 15000_00 ∧ paidOut 40000_00 15000_00 true = 25000_00 := by decide
-- The Minister does not apply it: all paid out.
example : paidOut 40000_00 15000_00 false = 40000_00 := by decide

-- (2.1): year end on day 365, return due day 547, filed on time on day 500: interest from day 485.
example : interestStart 365 500 547 = 485 := by decide
-- Filed late on day 600: from day 630; paid on day 700, 70 days of interest.
example : interestStart 365 600 547 = 630 ∧ interestDays 365 600 547 700 = 70 := by decide
-- Filed late but early in the year's count (day 400, due 390): still 120 days after the year end.
example : interestStart 365 400 390 = 485 := by decide

-- (2.2): $1,200 of interest paid; the right refund would have earned $800: $400 payable.
example : interestOverpaid 1200_00 800_00 = 400_00 := by decide

-- (3.1): a private non-CCPC with an old disposition: CCPC treatment, capped.
def old : Transitional := { beginsAfter := true, privateBefore := true, privateNotCcpc := true, oldDisposition := true }
example : refundable old 5000_00 30000_00 12000_00 = 12000_00 := by decide
-- A disposition after the date: the non-CCPC amount.
example : refundable { old with oldDisposition := false } 5000_00 30000_00 12000_00 = 5000_00 := by decide

-- (5)(a): a CCPC with $100,000 of RDTOH, a $20,000 dividend refund, a $90,000 GRIP, $30,000 of eligible dividends and
-- no excessive designations: (A) $80,000, (B) $60,000 × 115/300 = $23,000; eligible $23,000, non-eligible $57,000.
def ccpc : Prior :=
  { rdtoh := 100000_00, refund := 20000_00, grip := 90000_00, eligiblePaid := 30000_00, excessive := 0,
    ccpcThroughout := true, election8911 := false }
example : openingEligible ccpc = 23000_00 ∧ openingNonEligible ccpc = some 57000_00 := by decide
-- A large GRIP: the eligible balance is capped at A − B, and the non-eligible is nil.
example : openingEligible { ccpc with grip := 1000000_00 } = 80000_00 ∧
    openingNonEligible { ccpc with grip := 1000000_00 } = some 0 := by decide
-- (5)(b): a corporation that became a CCPC during the preceding year: everything eligible.
example : openingEligible { ccpc with ccpcThroughout := false } = 80000_00 ∧
    openingNonEligible { ccpc with ccpcThroughout := false } = none := by decide
-- An 89(11) election: also (5)(b).
example : openingEligible { ccpc with election8911 := true } = 80000_00 := by decide

-- (5.1): a predecessor with RDTOH, new corporation's first year under the new accounts.
example : amalgamationApplies true true true = true ∧ amalgamationApplies true false true = false := by decide

-- (7): a $10,000 taxable dividend and a $5,000 capital gains dividend: $10,000 counted.
def ordinary : Dividend := { amount := 10000_00 }
def cgd : Dividend := { amount := 5000_00, capitalGains := true }
example : counted [ordinary, cgd] = 10000_00 := by decide

example : (explain ccpc).conclusion = true := by decide

end Canteen.Tests.RefundTiming
