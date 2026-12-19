import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Railway and transport employees, RCA contributions, dues and aircraft (8(1)(e), (g), (m.2), 8(5), (9))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-8-1-e-g-m.2-5-9.txt`):

**8(1)(e)** A railway employee deducts unreimbursed meals and lodging while away (i) from home as a relieving
telegrapher or station agent or on maintenance and repair work, or (ii) from the home terminal's municipality and
metropolitan area, too far to return daily to the home where they support a spouse or dependent relative. **(g)** An
employee of a person whose principal business is passenger or goods transport, required regularly to travel away from
the municipality and metropolitan area of their reporting establishment on the employer's vehicles and to pay for meals
and lodging there, deducts those unreimbursed amounts. **(m.2)** An employee deducts contributions for their services
to a prescribed public pension plan, or to an RCA with a resident custodian where (A) the contribution was required by
the employment and the employee's contributions for the year do not exceed everyone else's for them, or (B) the plan is
a revoked RPP contributed to under its last registered terms. **8(5)** Dues under 8(1)(i)(i), (iv), (vi) and (vii) are
not deductible to the extent levied for a pension plan, for annuities or insurance (other than professional liability
insurance needed for the status), or for purposes not directly related to the body's ordinary operating expenses.
**8(9)** Deductions under 8(1)(f), (h) or (j) for travel in an aircraft the employee owns or rents are limited to what is
reasonable given the cost and availability of other transport.

Qualification, reimbursements, the dues' purposes and the reasonable aircraft amount are given; meals are given after
67.1.
-/

namespace Canteen.ITA.TransportAndDues

open Canteen

/-- 8(1)(e) and (g): unreimbursed meals and lodging, if the employee qualifies. -/
def travelDeduction (qualifies : Bool) (spent reimbursed : Cents) : Cents := if qualifies then spent - reimbursed else 0

inductive Plan where
  /-- A prescribed pension plan established by federal or provincial law. -/
  | prescribed
  /-- An RCA; `residentCustodian`, `required` by the employment, the employee's own and others' contributions. -/
  | rca (residentCustodian required : Bool) (own others : Cents)
  /-- An RCA that is a revoked RPP, contributed to under its last registered terms. -/
  | revokedRpp (residentCustodian : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- 8(1)(m.2): the contribution is deductible. -/
def rcaDeductible : Plan → Bool
  | .prescribed => true
  | .rca c r own others => c && r && decide (own ≤ others)
  | .revokedRpp c => c

structure Dues where
  amount : Cents
  /-- 8(5): the part levied for pensions, annuities, insurance other than required professional liability insurance, or
  purposes unrelated to ordinary operating expenses. -/
  nonOperating : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 8(5): the deductible dues. -/
def deductibleDues (d : Dues) : Cents := d.amount - d.nonOperating

/-- 8(9): aircraft travel claimed under (f), (h) or (j), limited to what is reasonable. -/
def aircraftDeduction (claimed reasonable : Cents) : Cents := min claimed reasonable

def explain (d : Dues) : Finding :=
  let f := formatCents
  ⟨deductibleDues d > 0,
    [⟨s!"Dues {f d.amount}, of which {f d.nonOperating} is levied for pensions, insurance or other purposes.", "ITA 8(5)"⟩,
     ⟨s!"Deductible {f (deductibleDues d)}.", "ITA 8(1)(i)"⟩],
    ["what the dues are levied for"]⟩

/-! ## Truths -/

/-- Reimbursed amounts are never deducted. -/
theorem reimbursed (q : Bool) (s : Cents) : travelDeduction q s s = 0 := by
  unfold travelDeduction; split <;> simp

/-- An employee contributing more to an RCA than the employer does deducts nothing. -/
theorem rca_more (r : Bool) (own others : Cents) (h : others < own) : rcaDeductible (.rca true r own others) = false := by
  have : ¬ own ≤ others := Nat.not_le.mpr h
  simp [rcaDeductible, this]

/-- Dues are never deducted beyond what goes to operations. -/
theorem dues_le (d : Dues) : deductibleDues d ≤ d.amount := Nat.sub_le _ _

/-- Aircraft costs never exceed the reasonable amount. -/
theorem aircraft_le (c r : Cents) : aircraftDeduction c r ≤ r := Nat.min_le_right _ _

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (d : Dues) : (explain d).conclusion = decide (deductibleDues d > 0) := rfl

end Canteen.ITA.TransportAndDues
