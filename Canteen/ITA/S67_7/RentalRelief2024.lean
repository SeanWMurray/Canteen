import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Short-term rentals: 2024 compliance relief and reassessment: 67.7(3), (4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-67.7-3-4.txt`):

**67.7(3)** For 67.7(1), a short-term rental is deemed not non-compliant for the 2024 taxation year if it is in a
province or municipality requiring registration, a licence or a permit to operate one, and it complies with all of
them by December 31, 2024. **(4)** Despite the normal reassessment period, the Minister may assess or reassess any
year to give effect to 67.7(2).

The local requirement, the compliance date and the days are given; the denied amount is A × B ÷ C as in 67.7(1),
rounded down to the cent.
-/

namespace Canteen.ITA.RentalRelief2024

open Canteen

structure Rental where
  /-- The province or municipality requires registration, a licence or a permit (not an outright prohibition). -/
  requiresRegistration : Bool
  /-- It complies with every such requirement by December 31, 2024. -/
  compliantByYearEnd : Bool
  /-- Days in 2024 it was a short-term rental, and days it was otherwise non-compliant. -/
  shortTermDays : Nat
  nonCompliantDays : Nat
  deriving Repr, DecidableEq, Inhabited

/-- 67.7(3). -/
def Rental.relieved (r : Rental) : Bool := r.requiresRegistration && r.compliantByYearEnd

/-- The non-compliant days for 2024, after the relief. -/
def Rental.days2024 (r : Rental) : Nat := if r.relieved then 0 else r.nonCompliantDays

/-- 67.7(1) "non-compliant amount" for 2024: A × B ÷ C. -/
def Rental.denied (r : Rental) (expenses : Cents) : Cents :=
  if r.shortTermDays = 0 then 0 else expenses * min r.days2024 r.shortTermDays / r.shortTermDays

/-- 67.7(4): an assessment to give effect to 67.7(2) may be made for any year. -/
def reassessable (_withinNormalPeriod : Bool) : Bool := true

theorem relieved_nil (r : Rental) (e : Cents) (h : r.relieved = true) : r.denied e = 0 := by
  simp [Rental.denied, Rental.days2024, h]

theorem denied_le (r : Rental) (e : Cents) : r.denied e ≤ e := by
  unfold Rental.denied
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul
      (by rw [Nat.mul_comm r.shortTermDays e]; exact Nat.mul_le_mul_left e (Nat.min_le_right _ _))

def explain (r : Rental) (e : Cents) : Finding :=
  ⟨r.relieved,
    [⟨if r.relieved then "Compliant by December 31, 2024: no 2024 expenses denied."
      else s!"Denied for 2024: {formatCents (r.denied e)}.", "ITA 67.7(1) to (3)"⟩], []⟩

end Canteen.ITA.RentalRelief2024
