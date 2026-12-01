import Canteen.ITA.S127_5.MinimumTax

/-!
# Tests: moving expenses (62(1), 248(1) "eligible relocation")

Constructed examples.
-/

namespace Canteen.Tests.MovingExpenses

open Canteen Canteen.ITA Canteen.ITA.MovingExpenses

/-- A move 300 km closer to a new job, $12,000 of expenses, $20,000 earned there by year end. -/
def move : Facts := { oldResidenceKm := 320, newResidenceKm := 20, paid := 1200000, limitIncome := 2000000 }

example : eligible.holds move = true ∧ deduction move = 1200000 ∧ unused move = 0 := by decide
-- Only $8,000 earned there by year end: $8,000 now, $4,000 the next year.
example : deduction { move with limitIncome := 800000 } = 800000 ∧ unused { move with limitIncome := 800000 } = 400000 := by decide
example : deduction { move with paid := 0, carried := 400000, limitIncome := 6000000 } = 400000 := by decide
-- 39 km closer is not enough; exactly 40 is.
example : deduction { move with oldResidenceKm := 59 } = 0 ∧ deduction { move with oldResidenceKm := 60 } = 1200000 := by decide
-- Not ordinarily resident at both, outside Canada, or reimbursements left out of income: nothing.
example : deduction { move with ordinarilyResided := false } = 0 ∧ deduction { move with inCanada := false } = 0 ∧
    deduction { move with reimbursementsIncluded := false } = 0 := by decide
-- A student, against $5,000 of scholarships.
example : deduction { move with toWork := false, limitIncome := 500000 } = 500000 := by decide
-- The explanation says which condition fails.
example : (eligible.explain { move with oldResidenceKm := 59 }).conclusion = false := by decide

/-! ## 62(2): a student, one residence abroad -/

/-- A student moving from Boston to a university in Toronto, against $5,000 of scholarships. -/
def student : Facts := { move with toWork := false, inCanada := false, limitIncome := 500000 }

-- Not an eligible relocation under 62(1), but 62(2) allows it.
example : deduction student = 0 ∧ allowed student = 500000 ∧ allowedUnused student = 700000 := by decide
example : (explain student).conclusion = true ∧ (explain student).steps.length = 4 := by decide
-- Neither residence in Canada: nothing.
example : allowed { student with eitherInCanada := false } = 0 := by decide
-- A worker moving from abroad gets nothing under 62(2).
example : allowed { student with toWork := true } = 0 := by decide
-- Both residences in Canada: the same as 62(1).
example : allowed { student with inCanada := true } = deduction { student with inCanada := true } := by decide

/-! ## 62(3): what the moving expenses are -/

/-- A family's move: $2,500 of travel, $6,000 of movers, 20 nights in a hotel at $150, $9,000 of commission on the old
home, $2,000 of legal fees and land transfer tax on the new one, $7,000 of carrying costs on the vacant old home, $300
of licences, and $4,000 of other costs of buying the new home. -/
def costs : Costs :=
  { travel := 250000, effects := 600000, temporaryLodging := List.replicate 20 15000, sellingCosts := 900000,
    oldResidenceSold := true, purchaseCosts := 200000, vacantCarrying := 700000, documents := 30000, acquisition := 400000 }

-- 15 nights count ($2,250), carrying costs $5,000, the $4,000 never: $27,050.
example : costs.lodging = 225000 ∧ costs.carrying = 500000 ∧ costs.total = 2705000 := by decide
-- The old home kept: no legal fees or land transfer tax.
example : { costs with oldResidenceSold := false }.total = 2505000 := by decide
-- Into the 62(1) deduction, against $20,000 of income at the new job.
example : deduction (move.withCosts costs) = 2000000 ∧ unused (move.withCosts costs) = 705000 := by decide

/-! ## In the individual's year -/

def mover : IndividualYear.Facts :=
  { taxationYear := 2025, employmentAndBusiness := 6000000, claimsPersonal := true, moving := some move }

example : IndividualYear.movingDeduction mover = 1200000 ∧ IndividualYear.income mover = 2 * 4800000 := by decide
example : MinimumTax.adjustedTaxableIncome mover = 2 * 4800000 := by decide

end Canteen.Tests.MovingExpenses
