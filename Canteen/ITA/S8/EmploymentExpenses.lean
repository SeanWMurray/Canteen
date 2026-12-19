import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Employment expenses: travel, motor vehicles, dues, supplies and the home work space (8(1)(h), (h.1), (i), 8(2), (4), (10), (13))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-8-1-h-h.1-i-2-4-10-13.txt`):

**8(2)** Only the deductions section 8 permits are made in computing employment income. **8(1)(h)** An employee
ordinarily required to work away from the employer's place of business or in different places, and required by the
contract to pay travel expenses, deducts travel expenses other than motor vehicle expenses, unless the employee
received a travel allowance excluded from income by 6(1)(b)(v), (vi) or (vii), or claims under 8(1)(e), (f) or (g).
**(h.1)** On the same conditions for motor vehicle expenses, the employee deducts them unless a motor vehicle allowance
was excluded by 6(1)(b) or the employee claims under 8(1)(f). **(i)** The employee deducts, to the extent not reimbursed
or reimbursable, (i) professional dues needed to keep a statutory status, (ii) office rent or an assistant's or
substitute's salary the contract required, (iii) supplies consumed directly in the work that the contract required the
employee to supply and pay for, (iv) to (vii) union, public servants' association, parity committee and professions
board dues. **8(4)** A meal counts under (f) or (h) only if eaten while the duties required the employee to be away for
at least twelve hours from the municipality and metropolitan area of the establishment where the employee ordinarily
reported. **(10)** Deductions under (c), (f), (h), (h.1) and (i)(ii) and (iii) need the employer's prescribed form
certifying the conditions. **(13)** Nothing is deductible for a work space in the employee's home unless it is (a)(i)
where the employee principally performs the duties, or (ii) used exclusively to earn the employment income and
regularly and continuously for meeting customers or others; (b) the deduction is limited to the employment income
computed without it; and (c) the part denied only by (b) carries forward to the next year.

The employee's circumstances and expenses are given; meals are given after the 67.1 limit.
-/

namespace Canteen.ITA.EmploymentExpenses

open Canteen

structure WorkSpace where
  /-- (13)(a)(i): the place where the employee principally performs the duties. -/
  principal : Bool
  /-- (13)(a)(ii): used exclusively for the employment and regularly for meeting customers. -/
  meetings : Bool := false
  /-- Its share of rent and supplies such as utilities for the year. -/
  expenses : Cents
  /-- (13)(c): the amount carried forward from the previous year. -/
  carriedForward : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Employee where
  /-- Employment income before any section 8 deduction. -/
  income : Cents
  /-- (h)(i), (h.1)(i): ordinarily required to work away from the employer's place of business or in different places. -/
  away : Bool := false
  /-- (h)(ii): required by the contract to pay travel expenses. -/
  paysTravel : Bool := false
  /-- (h.1)(ii): required by the contract to pay motor vehicle expenses. -/
  paysVehicle : Bool := false
  /-- (h)(iii): received a travel allowance excluded by 6(1)(b)(v), (vi) or (vii). -/
  travelAllowance : Bool := false
  /-- (h.1)(iii): received a motor vehicle allowance excluded by 6(1)(b). -/
  vehicleAllowance : Bool := false
  /-- (h)(iv), (h.1)(iv): claims under 8(1)(e), (f) or (g). -/
  claimsOther : Bool := false
  /-- (10): the employer's prescribed form is filed. -/
  certified : Bool := false
  /-- Travel expenses other than motor vehicle expenses and meals. -/
  travel : Cents := 0
  /-- (4): meals eaten while away at least twelve hours, after 67.1. -/
  longTripMeals : Cents := 0
  /-- Other meals. -/
  otherMeals : Cents := 0
  vehicle : Cents := 0
  /-- (i)(i), (iv) to (vii): unreimbursed dues. -/
  dues : Cents := 0
  /-- (i)(ii), (iii): unreimbursed office rent, assistant's salary and supplies, other than for the home work space. -/
  rentAndSupplies : Cents := 0
  workSpace : Option WorkSpace := none
  deriving Repr, DecidableEq, Inhabited

/-- 8(1)(h) with 8(4) and (10). -/
def travelDeduction (e : Employee) : Cents :=
  if e.away && e.paysTravel && !e.travelAllowance && !e.claimsOther && e.certified then e.travel + e.longTripMeals else 0

/-- 8(1)(h.1) with 8(10). -/
def vehicleDeduction (e : Employee) : Cents :=
  if e.away && e.paysVehicle && !e.vehicleAllowance && !e.claimsOther && e.certified then e.vehicle else 0

/-- 8(1)(i), with (10) for (ii) and (iii). -/
def duesAndSupplies (e : Employee) : Cents := e.dues + (if e.certified then e.rentAndSupplies else 0)

/-- Deductions other than for the home work space. -/
def otherDeductions (e : Employee) : Cents := travelDeduction e + vehicleDeduction e + duesAndSupplies e

/-- 8(13)(a), (c): the work space amount otherwise deductible. -/
def workSpaceAvailable (e : Employee) : Cents :=
  match e.workSpace with
  | some w => if e.certified && (w.principal || w.meetings) then w.expenses + w.carriedForward else 0
  | none => 0

/-- 8(13)(b): limited to employment income computed without it. -/
def workSpaceDeduction (e : Employee) : Cents := min (workSpaceAvailable e) (e.income - otherDeductions e)

/-- 8(13)(c): carried to the next year. -/
def carryForward (e : Employee) : Cents := workSpaceAvailable e - workSpaceDeduction e

def total (e : Employee) : Cents := otherDeductions e + workSpaceDeduction e

def explain (e : Employee) : Finding :=
  let c := formatCents
  ⟨total e > 0,
    [⟨s!"Travel {c (travelDeduction e)}; motor vehicle {c (vehicleDeduction e)}.", "ITA 8(1)(h), (h.1), 8(4), (10)"⟩,
     ⟨s!"Dues, rent and supplies {c (duesAndSupplies e)}.", "ITA 8(1)(i), 8(10)"⟩,
     ⟨s!"Home work space {c (workSpaceDeduction e)}; carried forward {c (carryForward e)}.", "ITA 8(13)"⟩,
     ⟨s!"Deducted {c (total e)}.", "ITA 8(1), (2)"⟩],
    ["the conditions of employment", "the expenses and reimbursements", "the use of the work space"]⟩

/-! ## Truths -/

/-- Without the employer's form, only dues are deductible. -/
theorem uncertified (e : Employee) (h : e.certified = false) : total e = e.dues := by
  simp [total, otherDeductions, travelDeduction, vehicleDeduction, duesAndSupplies, workSpaceDeduction,
    workSpaceAvailable, h]
  split <;> simp

/-- A commissioned salesperson claiming under 8(1)(f) deducts nothing under (h) or (h.1). -/
theorem commission_excludes (e : Employee) (h : e.claimsOther = true) :
    travelDeduction e = 0 ∧ vehicleDeduction e = 0 := by
  simp [travelDeduction, vehicleDeduction, h]

/-- The work space deduction never creates or increases an employment loss. -/
theorem work_space_le (e : Employee) : workSpaceDeduction e ≤ e.income - otherDeductions e := Nat.min_le_right _ _

/-- What the work space limit denies is carried forward, not lost. -/
theorem carried (e : Employee) : workSpaceDeduction e + carryForward e = workSpaceAvailable e := by
  have key : ∀ a b : Nat, min a b + (a - min a b) = a := by intro a b; omega
  exact key _ _

/-- Short-trip meals are never deducted. -/
theorem short_meals (e : Employee) (m : Cents) : travelDeduction { e with otherMeals := m } = travelDeduction e := rfl

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (e : Employee) : (explain e).conclusion = decide (total e > 0) := rfl

end Canteen.ITA.EmploymentExpenses
