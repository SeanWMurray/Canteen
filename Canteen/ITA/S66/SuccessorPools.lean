import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 66.7(3) to (5) and (10): successor resource pools, and pools after an acquisition of control

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66.7-3-5-10.txt`):

**66.7(3), (4), (5)** A corporation that acquires Canadian resource property (by purchase, amalgamation, winding-up or
otherwise) may deduct, for each original owner, the lesser of (a) the original owner's cumulative exploration expense
(all of it), development expense (30% of it) or oil and gas property expense (10% of it) left after the disposition (less
what was deducted or designated since, and 80(8) reductions), and (b) its income attributable to the acquired property
(production, dispositions and reserves), less the other successor deductions taken against that income. So the pools
follow the properties, and shelter only their income.

**66.7(10)** After an acquisition of control, the corporation is treated as a successor that acquired all its properties
from an original owner at that time, the pools it had becoming the original owner's: they may then be deducted only
against income from the properties it held then.

The pools, the income attributable to the properties and the other successor deductions are given. Percentages are
rounded down to the cent.
-/

namespace Canteen.ITA.SuccessorPools

inductive Pool where
  | exploration
  | development
  | oilAndGas
  deriving Repr, DecidableEq, Inhabited

/-- The rate the successor may claim of the remaining pool. -/
def Pool.rate : Pool → Nat
  | .exploration => 100
  | .development => 30
  | .oilAndGas => 10

structure Successor where
  pool : Pool
  /-- (a): the original owner's pool after the disposition, less what was deducted or designated since and 80(8)
  reductions. -/
  remaining : Cents
  /-- (b)(i): the successor's income for the year attributable to the acquired properties. -/
  attributableIncome : Cents
  /-- (b)(ii), (iii): other successor deductions against that income, and 80(13) amounts. -/
  otherDeductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (a). -/
def Successor.paraA (s : Successor) : Cents := s.pool.rate * s.remaining / 100

/-- (b). -/
def Successor.paraB (s : Successor) : Cents := s.attributableIncome - s.otherDeductions

/-- 66.7(3), (4), (5): the deduction. -/
def Successor.deduction (s : Successor) : Cents := min s.paraA s.paraB

/-- 66.7(10): after an acquisition of control, the corporation's own pool is a successor pool, limited to the income
from the properties it held then. -/
def afterControl (pool : Pool) (ownPool incomeFromOldProperties otherDeductions : Cents) : Cents :=
  ({ pool := pool, remaining := ownPool, attributableIncome := incomeFromOldProperties, otherDeductions := otherDeductions } : Successor).deduction

def explain (s : Successor) : Finding :=
  let c := formatCents
  ⟨s.deduction > 0, [⟨s!"{s.pool.rate}% of the remaining {c s.remaining} is {c s.paraA}; income from the properties allows " ++
    s!"{c s.paraB}: {c s.deduction}.", "ITA 66.7(3)-(5)"⟩], []⟩

/-! ## Truths -/

/-- Never more than the income from the properties. -/
theorem deduction_le_income (s : Successor) : s.deduction ≤ s.attributableIncome :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

/-- Never more than the remaining pool. -/
theorem deduction_le_pool (s : Successor) : s.deduction ≤ s.remaining := by
  unfold Successor.deduction Successor.paraA
  refine Nat.le_trans (Nat.min_le_left _ _) (Nat.div_le_of_le_mul ?_)
  have : s.pool.rate ≤ 100 := by cases s.pool <;> decide
  exact Nat.le_trans (Nat.mul_le_mul_right _ this) (Nat.le_refl _)

/-- 66.7(10): with no income from the old properties, the old pools shelter nothing. -/
theorem no_old_income (p : Pool) (pool other : Cents) : afterControl p pool 0 other = 0 := by
  simp [afterControl, Successor.deduction, Successor.paraB]

end Canteen.ITA.SuccessorPools
