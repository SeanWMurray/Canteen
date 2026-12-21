import Canteen.ITA.S147.DpspRemnants

/-!
# Tests: DPSPs, definitions, registration date, deductions, connected beneficiaries, appropriations and revocation

Constructed examples.
-/

namespace Canteen.Tests.DpspRemnants

open Canteen Canteen.ITA Canteen.ITA.DpspRemnants

-- A plan funded "out of profits" is a profit sharing plan.
example : profitSharing false true true = true := by decide

-- Applied for on day 100 with a commencement date of day 180.
example : registeredFrom 100 (some 180) = 180 := by decide
example : registeredFrom 100 none = 100 := by decide

-- Paid in February 2026 for 2025: counts for 2025.
example : paymentYear 2026 2 true = 2025 := by decide
example : paymentYear 2026 3 true = 2026 := by decide

-- A $6,000 contribution within the limits is deductible.
def ok : Payment := { amount := 600000, limitsMet := true }
example : employerDeduction ok = 600000 := by decide
-- Over the limits, with $2,000 permitted.
def over : Payment := { ok with limitsMet := false, permitted := 200000 }
example : employerDeduction over = 200000 := by decide
-- For the owner's daughter who holds 15% of the shares: nothing.
def connected : Payment := { ok with connectedBeneficiary := true }
example : employerDeduction connected = 0 := by decide
example : (explain connected).conclusion = false := by decide
-- And the $6,000 allocated to that beneficiary, plus $1,000 of forfeitures, is that beneficiary's income.
example : connectedInclusion true 600000 100000 = 700000 := by decide

-- Shares received at $50,000 fair market value with a $20,000 cost, sold later: $30,000.
example : electedShareInclusion 5000000 2000000 = 3000000 := by decide

-- The trust lends $100,000 to the employer, repaid within a year, not a series: not income.
example : appropriationIncluded 10000000 false true false = 0 := by decide
example : appropriationIncluded 10000000 false true true = 10000000 := by decide

example : reRegistrable 6 = false := by decide
example : trustExempt true = false := by decide
example : offMarketReceived 5000000 3000000 true = 2000000 := by decide
