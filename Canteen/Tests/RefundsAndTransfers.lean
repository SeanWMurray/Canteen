import Canteen.ITA.S160_4.RefundsAndTransfers

/-!
# Tests: 160.4, 160.1(1), (3), (4)

Constructed examples.
-/

set_option maxRecDepth 4000

namespace Canteen.Tests.RefundsAndTransfers

open Canteen Canteen.ITA Canteen.ITA.RefundsAndTransfers

-- 160.4(1): an insolvent company, after a debt forgiveness, transfers a $400,000 building to its shareholder for
-- $100,000, losing its 61.3 deduction; its tax for the year is $180,000: the shareholder is liable for $180,000; if
-- its tax were $500,000: $300,000.
def building : Transfer := { value := 400000_00, consideration := 100000_00 }
example : firstLiability building true 180000_00 = 180000_00 := by decide
example : firstLiability building true 500000_00 = 300000_00 := by decide
-- No 61.3(3) denial, or an arm's length buyer: nothing.
example : firstLiability building false 180000_00 = 0 := by decide
example : firstLiability { building with nonArmsLength := false } true 180000_00 = 0 := by decide

-- (2): the shareholder gives the building to their spouse to keep it from the CRA: the spouse is liable for $180,000.
example : onwardLiability { value := 400000_00, consideration := 0 } true 180000_00 = 180000_00 := by decide

-- (4): the shareholder pays $30,000 ($150,000 left); the corporation then pays its liability down to $100,000: $100,000
-- remains for the shareholder; down to $200,000: still $150,000.
example : remainingJoint 180000_00 30000_00 100000_00 = 100000_00 := by decide
example : remainingJoint 180000_00 30000_00 200000_00 = 150000_00 := by decide

-- 160.1(1): a $25,000 excess SR&ED refund paid on 2026-04-01 and repaid on 2026-06-30: payable from April 1, with 90
-- days of interest; an excess carbon rebate: no interest.
def srEd : Excess := { amount := 25000_00, refunded := ⟨2026, 4, 1⟩ }
example : srEd.payableFrom = ⟨2026, 4, 1⟩ ∧ srEd.interestDays ⟨2026, 6, 30⟩ = 90 := by decide
example : ({ srEd with source := .benefitOrRebate } : Excess).interestDays ⟨2026, 6, 30⟩ = 0 := by decide

example : (explain building true 180000_00).conclusion = true := by decide

end Canteen.Tests.RefundsAndTransfers
