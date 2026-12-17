import Canteen.ITA.Reg5900.AccrualLossCarryover

/-!
# Tests: a controlled foreign affiliate's foreign accrual property and capital losses, and their carryover (Regulations
# 5903, 5903.1)

Constructed examples.
-/

namespace Canteen.Tests.AccrualLossCarryover

open Canteen Canteen.ITA Canteen.ITA.ForeignAccrualPropertyIncome Canteen.ITA.AccrualLossCarryover

-- Forco, a controlled foreign affiliate of Canco, has $100,000 of interest income and $300,000 of losses from property:
-- a $200,000 foreign accrual property loss. Its $50,000 of allowable capital losses against $20,000 of taxable capital
-- gains leave a $30,000 foreign accrual capital loss.
def y1 : Affiliate :=
  { propertyIncome := 10000000, losses := 30000000, taxableGains := 2000000, allowableCapitalLosses := 5000000 }
example : propertyLoss y1 true = 20000000 ∧ capitalLoss y1 true = 3000000 := by decide
-- Had Forco not been a controlled foreign affiliate that year: nil.
example : propertyLoss y1 false = 0 := by decide
-- $50,000 of its property losses was compensated by a 5907(1.3) payment from a sister affiliate: $150,000.
example : propertyLoss y1 true 5000000 = 15000000 := by decide

-- Losses of $200,000 in year 10 and $80,000 in year 12; in year 15 Canco claims $250,000: $200,000 from year 10, then
-- $50,000 from year 12.
def ls : List LossYear := [⟨10, 20000000, 0, []⟩, ⟨12, 8000000, 0, []⟩]
example : designate 15 25000000 ls = [(10, 20000000), (12, 5000000)] ∧ prescribed 15 25000000 ls = 25000000 := by decide
-- A sister corporation (a relevant person) already designated $150,000 of the year-10 loss: only $50,000 remains of it.
example : prescribed 15 25000000 [⟨10, 20000000, 0, [15000000]⟩, ⟨12, 8000000, 0, []⟩] = 13000000 := by decide
-- In year 31, the year-10 loss is more than 20 years old: only the year-12 loss is available.
example : prescribed 31 25000000 ls = 8000000 := by decide
-- A carryback: in year 9 the year-10 and year-12 losses (within 3 years after) are available.
example : prescribed 9 1000000 ls = 1000000 ∧ (explain 9 1000000 ls).conclusion = true := by decide

end Canteen.Tests.AccrualLossCarryover
