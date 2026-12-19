import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The tax on excess employees profit sharing plan amounts (207.8, 8(1)(o.2))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-207.8-8-1-o.2.txt`):

**207.8(1)** A specified employee's (a specified shareholder of the employer, or not at arm's length with it) excess
EPSP amount for a year is A − 20% × B, where A is the part of the employer's (or a non-arm's length corporation's) EPSP
contributions allocated to them for the year and B is their employment income from the employer, computed without
6(1)(d), section 7 and section 8. **(2)** The tax is (A + B) × C, where A is the highest federal individual rate; B is
0% for a Quebec resident at year end, the province's highest rate (with surtaxes, not capped taxes) for a resident of
another province, and otherwise A times the 120(1) surtax rate of 48%, rounded to the nearest half percent (halves up);
and C is the excess EPSP amounts. **(3)** The Minister may waive or cancel it where just and equitable. **(4)** The
return and payment are due on the filing-due date and balance-due day. **8(1)(o.2)** The employee deducts the excess
EPSP amount, except any part for which the tax is waived or cancelled.

Rates are given in basis points (hundredths of a percent).
-/

namespace Canteen.ITA.ExcessEpsp

open Canteen

/-- 207.8(1): the excess EPSP amount. -/
def excess (allocated employmentIncome : Cents) : Cents := allocated - employmentIncome * 20 / 100

inductive Residence where
  | quebec
  /-- Another province, with its top rate in basis points. -/
  | province (topRate : Nat)
  /-- Not resident in a province at year end. -/
  | none
  deriving Repr, DecidableEq, Inhabited

/-- 207.8(2) B, in basis points, given A in basis points. -/
def provincialRate (federal : Nat) : Residence → Nat
  | .quebec => 0
  | .province r => r
  | .none => (federal * 48 / 100 + 25) / 50 * 50

/-- 207.8(2): the tax, reduced by any waived part under (3). -/
def tax (federal : Nat) (r : Residence) (excessAmount waived : Cents) : Cents :=
  (excessAmount - waived) * (federal + provincialRate federal r) / 10000

/-- 8(1)(o.2): the deduction, the excess not waived. -/
def deduction (excessAmount waived : Cents) : Cents := excessAmount - waived

def explain (allocated income : Cents) (federal : Nat) (r : Residence) : Finding :=
  let c := formatCents
  let e := excess allocated income
  ⟨e > 0,
    [⟨s!"Allocated {c allocated} against 20% of employment income {c income}: excess {c e}.", "ITA 207.8(1)"⟩,
     ⟨s!"Tax {c (tax federal r e 0)}; deducted from income {c (deduction e 0)}.", "ITA 207.8(2), 8(1)(o.2)"⟩],
    ["the allocations", "employment income from the employer", "the top rates"]⟩

/-! ## Truths -/

/-- Allocations up to 20% of employment income are never excess. -/
theorem within_20 (a i : Cents) (h : a ≤ i * 20 / 100) : excess a i = 0 := Nat.sub_eq_zero_of_le h

/-- A waiver removes both the tax and the deduction for the waived part. -/
theorem waived_all (f : Nat) (r : Residence) (e : Cents) : tax f r e e = 0 ∧ deduction e e = 0 := by
  simp [tax, deduction]

/-- The rate outside the provinces is the federal rate's 48% surtax rounded to a half percent. -/
theorem outside_33 : provincialRate 3300 .none = 1600 := by decide

/-- `explain` concludes an excess exactly when there is one. -/
theorem explain_sound (a i : Cents) (f : Nat) (r : Residence) :
    (explain a i f r).conclusion = decide (excess a i > 0) := rfl

end Canteen.ITA.ExcessEpsp
