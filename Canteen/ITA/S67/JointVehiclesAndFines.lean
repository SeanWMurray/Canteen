import Canteen.ITA.S13.PassengerVehicles

/-!
# Jointly owned or leased passenger vehicles (67.4, 67.41) and fines and penalties (67.6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-67.4-67.41-67.6.txt`):

**67.4** Where a person owns or leases a motor vehicle jointly with others, the amounts in 13(7)(g) (the capital cost
limit), 67.2 (the monthly interest limit) and 67.3 (the monthly lease limit, the cost limit and its 100/85, or the
prescribed amounts) are read as the proportion of each that the fair market value of the person's interest is of the
fair market value of all the persons' interests. **67.41** Likewise for a zero-emission passenger vehicle: the
13(7)(i) prescribed amount and the 67.2 amount. **67.6** No deduction is made in computing income for a fine or
penalty (other than a prescribed one) imposed under the law of a country or a political subdivision by a person or
public body with authority to impose it.

The interests' values are given. Each prorated limit is computed with its sales taxes and then prorated, rounded down
to the cent; the lease's list price is not prorated. Whether a fine is prescribed is given. The
limits themselves are `PassengerVehicles`.
-/

namespace Canteen.ITA.JointVehiclesAndFines

open Canteen Canteen.ITA PassengerVehicles

/-- 67.4, 67.41: the share of an amount by the person's interest. -/
def share (amount : Cents) (mine all : Cents) : Cents := if all = 0 then amount else amount * min mine all / all

/-- 13(7)(g), (i) with 67.4, 67.41: the capital cost of the person's interest. -/
def capitalCost (cost : Cents) (year taxBp : Nat) (zeroEmission : Bool) (mine all : Cents) : Cents :=
  min cost (share (withTax (if zeroEmission then zevA year else costA year) taxBp) mine all)

/-- 67.2 with 67.4, 67.41: the interest deductible on the person's borrowing. -/
def interest (actual : Cents) (year days : Nat) (mine all : Cents) : Cents :=
  min actual (share (interestA year) mine all * days / 30)

/-- 67.3 with 67.4: a joint lessee's deductible lease charges (its own charges, deductions and reimbursements). -/
def leaseDeductible (l : Lease) (mine all : Cents) : Cents :=
  let a := share (withTax (leaseA l.year) l.taxBp) mine all
  let c := a * l.daysToDate / 30 - l.deductedBefore - l.depositInterestToDate - l.reimbursementsToDate
  let b := share (withTax (costA l.year) l.taxBp) mine all
  let cc := max (b * 100 / 85) l.listPrice
  let d := (if cc = 0 then 0 else l.charges * b * 100 / (85 * cc)) - l.depositInterestYear - l.reimbursementsYear
  min l.charges (min c d)

/-- 67.6: an expense, a fine or penalty, or a prescribed fine or penalty. -/
inductive Expense
  | ordinary (amount : Cents)
  | fine (amount : Cents) (prescribed : Bool)
  deriving Repr, DecidableEq, Inhabited

def Expense.amount : Expense → Cents
  | .ordinary a => a
  | .fine a _ => a

def Expense.deductible : Expense → Cents
  | .ordinary a => a
  | .fine a p => if p then a else 0

def deductible (es : List Expense) : Cents := (es.map Expense.deductible).sum

def explain (cost : Cents) (year taxBp : Nat) (zeroEmission : Bool) (mine all : Cents) : Finding :=
  let c := formatCents
  ⟨capitalCost cost year taxBp zeroEmission mine all < cost, [
    ⟨s!"An interest worth {c mine} of {c all} in the vehicle: the capital cost limit is prorated, and the capital " ++
      s!"cost of the interest is {c (capitalCost cost year taxBp zeroEmission mine all)}.",
      "ITA 13(7)(g), (i); 67.4; 67.41"⟩], []⟩

/-! ## Truths -/

theorem share_le (amount mine all : Cents) : share amount mine all ≤ amount := by
  unfold share; split
  · exact Nat.le_refl _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm all]; exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _))

/-- A sole owner's limit is the full limit. -/
theorem share_sole (amount all : Cents) (h : 0 < all) : share amount all all = amount := by
  simp [share, Nat.ne_of_gt h, Nat.mul_div_cancel _ h]

/-- A joint owner's capital cost is never more than a sole owner's. -/
theorem joint_le (cost : Cents) (year taxBp : Nat) (z : Bool) (mine all : Cents) :
    capitalCost cost year taxBp z mine all ≤ PassengerVehicles.capitalCost cost year taxBp z := by
  unfold capitalCost PassengerVehicles.capitalCost
  exact Nat.le_min.mpr ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _) (share_le _ _ _)⟩

theorem fines_le (es : List Expense) : deductible es ≤ (es.map Expense.amount).sum := by
  induction es with
  | nil => exact Nat.le_refl _
  | cons e es ih =>
    simp only [deductible, List.map_cons, List.sum_cons] at *
    apply Nat.add_le_add _ ih
    cases e with
    | ordinary a => exact Nat.le_refl _
    | fine a p => cases p <;> simp [Expense.deductible, Expense.amount]

end Canteen.ITA.JointVehiclesAndFines
