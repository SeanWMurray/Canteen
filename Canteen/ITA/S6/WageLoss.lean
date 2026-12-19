import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Wage loss replacement plans (6(1)(e.1), (f))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-6-1-e.1-f.txt`):

**6(1)(e.1)** An employee's income includes the employer's contributions in the year for the employee to a group
sickness or accident insurance plan, except to the extent they are attributable to benefits that would be taxable under
(f) if (f) were read without subparagraph (v). **(f)** It includes periodic amounts received in the year for the loss of
employment income under a sickness or accident, disability or income maintenance insurance plan (or one administered by
an employee life and health trust) to which the employer has contributed, but only to the excess of (iv) the total so
received under the plan since the last year in which such an amount was included (or since 1971) over (v) the
employee's own contributions to the plan since that year (or since 1967).

Which plans the employer funded, and the part of its contributions attributable to taxable benefits, are given.
-/

namespace Canteen.ITA.WageLoss

open Canteen

structure Plan where
  /-- The employer has contributed to the plan. -/
  employerFunded : Bool
  /-- (iv): periodic wage-loss amounts received under the plan before the end of the year, since the last inclusion year. -/
  received : Cents
  /-- (v): the employee's own contributions to the plan, since the last inclusion year. -/
  employeeContributions : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 6(1)(f): the inclusion for one plan. -/
def wageLossInclusion (p : Plan) : Cents :=
  if p.employerFunded then p.received - p.employeeContributions else 0

structure GroupPlanContribution where
  /-- The employer's contributions in the year for the employee to a group sickness or accident insurance plan. -/
  amount : Cents
  /-- The part attributable to benefits that would be taxable under (f) read without (v). -/
  toTaxableBenefits : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 6(1)(e.1): the inclusion for the employer's contributions. -/
def contributionInclusion (g : GroupPlanContribution) : Cents := g.amount - g.toTaxableBenefits

def explain (p : Plan) : Finding :=
  let c := formatCents
  ⟨wageLossInclusion p > 0,
    [⟨if p.employerFunded then
        s!"The employer contributed: {c p.received} received less the employee's {c p.employeeContributions} of contributions."
      else "The employer did not contribute: the benefits are not employment income.", "ITA 6(1)(f)"⟩,
     ⟨s!"Included {c (wageLossInclusion p)}.", "ITA 6(1)(f)"⟩],
    ["whether the employer contributed", "the employee's contributions since the last inclusion year"]⟩

/-! ## Truths -/

/-- Never more than what was received. -/
theorem inclusion_le (p : Plan) : wageLossInclusion p ≤ p.received := by
  unfold wageLossInclusion; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- A plan funded only by the employee is never taxed. -/
theorem employee_paid (p : Plan) (h : p.employerFunded = false) : wageLossInclusion p = 0 := by
  simp [wageLossInclusion, h]

/-- Benefits up to the employee's own contributions are recovered tax-free. -/
theorem contributions_first (p : Plan) (h : p.received ≤ p.employeeContributions) : wageLossInclusion p = 0 := by
  unfold wageLossInclusion; split
  · exact Nat.sub_eq_zero_of_le h
  · rfl

/-- Contributions funding taxable wage-loss benefits are not taxed again. -/
theorem no_double (g : GroupPlanContribution) (h : g.amount ≤ g.toTaxableBenefits) : contributionInclusion g = 0 :=
  Nat.sub_eq_zero_of_le h

/-- `explain` concludes an inclusion exactly when there is one. -/
theorem explain_sound (p : Plan) : (explain p).conclusion = decide (wageLossInclusion p > 0) := rfl

end Canteen.ITA.WageLoss
