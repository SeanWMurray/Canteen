import Canteen.ITA.S149.ExemptStatus

/-!
# Tests: 149(5) to (7.1), (10), (12)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.ExemptStatus

open Canteen Canteen.ITA Canteen.ITA.ExemptStatus

-- 149(5): a golf club with $30,000 of interest, a $10,000 taxable gain on investment land, a $200,000 gain on part of
-- the course and $80,000 of member surplus: $38,000 taxable.
def golf : Club := { propertyIncome := 30000_00, otherGains := 10000_00, facilityGains := 200000_00,
                     memberSurplus := 80000_00 }
example : golf.taxable = 38000_00 := by decide
-- Under $2,000 of property income: nil.
example : ({ propertyIncome := 1500_00 } : Club).taxable = 0 := by decide

-- (6): $365,000 of taxable income, 73 days of the year exempt: $73,000 for that period.
example : periodTaxable 365000_00 73 365 = 73000_00 := by decide

-- (7.1): a research corporation with $100,000 of taxable income filing its form three months late: $6,000; with $10,000,
-- the $500 floor; two years late: capped at 12 months.
example : monthsLate ⟨2026, 6, 30⟩ ⟨2026, 9, 15⟩ = 3 := by decide
example : formPenalty 100000_00 ⟨2026, 6, 30⟩ ⟨2026, 9, 15⟩ = 6000_00 := by decide
example : formPenalty 10000_00 ⟨2026, 6, 30⟩ ⟨2026, 9, 15⟩ = 1500_00 := by decide
example : formPenalty 100000_00 ⟨2026, 6, 30⟩ ⟨2028, 7, 1⟩ = 24000_00 := by decide
example : formPenalty 100000_00 ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = 0 := by decide

-- (10): a municipal corporation privatized on 2026-04-01: its year ends on 2026-03-31; land costing $100,000 worth
-- $250,000 and equipment costing $50,000 worth $30,000 give $150,000 of gains and $20,000 of losses, at new costs.
def privatized : Change := { properties := [(100000_00, 250000_00), (50000_00, 30000_00)], carryforwards := 90000_00 }
example : yearEnd ⟨2026, 4, 1⟩ = ⟨2026, 3, 31⟩ := by decide
example : privatized.gains = 150000_00 ∧ privatized.losses = 20000_00 := by decide
example : privatized.newCosts = [250000_00, 30000_00] ∧ privatized.carried = 0 := by decide

-- (12): a non-profit association with $12,000 of interest: an information return within 6 months of its December
-- year-end; $8,000 and $150,000 of assets, never filed: none.
example : infoReturnRequired 12000_00 0 false = true ∧ infoReturnRequired 8000_00 150000_00 false = false := by decide
example : infoReturnDue ⟨2025, 12, 31⟩ = ⟨2026, 6, 30⟩ := by decide

example : (explain golf).conclusion = true := by decide

end Canteen.Tests.ExemptStatus
