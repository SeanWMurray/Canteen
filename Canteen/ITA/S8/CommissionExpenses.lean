import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Commissioned salespeople and employees' vehicles and aircraft (8(1)(f), (j))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-8-1-f-j.txt`):

**8(1)(f)** An employee selling property or negotiating contracts for the employer who (i) must pay their own
expenses, (ii) ordinarily works away from the employer's place of business, (iii) is paid at least in part by
commissions fixed by the volume of sales or contracts, and (iv) received no travel allowance excluded by 6(1)(b)(v),
deducts expenses incurred to earn the employment income, up to the commissions received in the year, other than (v)
capital outlays (except under (j)), (vi) outlays 18(1)(l) would deny a business, and (vii) payments that reduced the
6(1)(e) standby charge. **(j)** An employee who can deduct under (f), (h) or (h.1) also deducts interest on money
borrowed to buy, and the capital cost allowance the regulations allow on, a motor vehicle used, or an aircraft required,
in the duties. Under 8(1)(h) and (h.1) (see `EmploymentExpenses`), an employee who claims under (f) deducts nothing for
travel or motor vehicles, so the employee claims whichever is larger; 8(10) requires the employer's form for both.

The conditions, the expenses and the (j) amounts are given.
-/

namespace Canteen.ITA.CommissionExpenses

open Canteen

structure Salesperson where
  /-- (f)(iii): commissions received in the year. -/
  commissions : Cents
  /-- (f)(i): required to pay own expenses. -/
  paysOwn : Bool
  /-- (f)(ii): ordinarily required to work away from the employer's place of business. -/
  away : Bool
  /-- (f)(iii): remunerated at least in part by commissions on sales or contracts. -/
  onCommission : Bool := true
  /-- (f)(iv), (h)(iii): received a travel allowance excluded by 6(1)(b). -/
  taxFreeAllowance : Bool := false
  /-- 8(10): the employer's prescribed form is filed. -/
  certified : Bool := true
  /-- Expenses to earn the income, other than capital, 18(1)(l) and standby charge reducing payments. -/
  expenses : Cents
  /-- The part of `expenses` that is travel and motor vehicle expenses deductible under (h) and (h.1). -/
  travelAndVehicle : Cents
  /-- (j): interest and capital cost allowance on a motor vehicle or aircraft. -/
  financing : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- Eligible to claim under 8(1)(f). -/
def eligibleF (s : Salesperson) : Bool :=
  s.paysOwn && s.away && s.onCommission && !s.taxFreeAllowance && s.certified

/-- Eligible to claim under 8(1)(h) and (h.1). -/
def eligibleH (s : Salesperson) : Bool := s.paysOwn && s.away && !s.taxFreeAllowance && s.certified

/-- 8(1)(f): limited to commissions. -/
def commissionClaim (s : Salesperson) : Cents := if eligibleF s then min s.commissions s.expenses else 0

/-- 8(1)(h), (h.1) instead. -/
def travelClaim (s : Salesperson) : Cents := if eligibleH s then s.travelAndVehicle else 0

/-- 8(1)(j): available with either claim. -/
def financingClaim (s : Salesperson) : Cents := if eligibleF s || eligibleH s then s.financing else 0

/-- The better of the two claims, plus (j). -/
def deduction (s : Salesperson) : Cents := max (commissionClaim s) (travelClaim s) + financingClaim s

def explain (s : Salesperson) : Finding :=
  let c := formatCents
  ⟨deduction s > 0,
    [⟨s!"Under 8(1)(f): {c (commissionClaim s)} (expenses {c s.expenses}, limited to commissions {c s.commissions}).",
      "ITA 8(1)(f)"⟩,
     ⟨s!"Under 8(1)(h) and (h.1) instead: {c (travelClaim s)}.", "ITA 8(1)(h), (h.1)"⟩,
     ⟨s!"Interest and capital cost allowance {c (financingClaim s)}; deducted {c (deduction s)}.", "ITA 8(1)(j)"⟩],
    ["the conditions of employment", "the expenses", "interest and capital cost allowance"]⟩

/-! ## Truths -/

/-- The 8(1)(f) claim never exceeds commissions. -/
theorem commission_le (s : Salesperson) : commissionClaim s ≤ s.commissions := by
  unfold commissionClaim; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- The employee is never worse off than claiming travel alone. -/
theorem at_least_travel (s : Salesperson) : travelClaim s ≤ deduction s :=
  Nat.le_trans (Nat.le_max_right _ _) (Nat.le_add_right _ _)

/-- Nor than claiming under (f) alone. -/
theorem at_least_commission (s : Salesperson) : commissionClaim s ≤ deduction s :=
  Nat.le_trans (Nat.le_max_left _ _) (Nat.le_add_right _ _)

/-- Without the employer's form, nothing is deductible. -/
theorem uncertified (s : Salesperson) (h : s.certified = false) : deduction s = 0 := by
  simp [deduction, commissionClaim, travelClaim, financingClaim, eligibleF, eligibleH, h]

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (s : Salesperson) : (explain s).conclusion = decide (deduction s > 0) := rfl

end Canteen.ITA.CommissionExpenses
