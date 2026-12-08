import Canteen.ITA.S67_7.RentalRelief2024

/-!
# Tests: 67.7(3), (4)

Constructed examples.
-/

namespace Canteen.Tests.RentalRelief2024

open Canteen Canteen.ITA Canteen.ITA.RentalRelief2024

-- A cottage rented short-term all of 2024 in a municipality requiring a licence, licensed only in October: relieved,
-- so none of its $30,000 of expenses is denied.
def cottage : Rental :=
  { requiresRegistration := true, compliantByYearEnd := true, shortTermDays := 366,
    nonCompliantDays := 280 }
example : cottage.relieved = true ∧ cottage.denied 30000_00 = 0 := by decide
-- Never licensed: 280 of 366 days, $22,950.81 denied.
example : ({ cottage with compliantByYearEnd := false } : Rental).denied 30000_00 = 22950_81 := by decide
-- Prohibited outright (no registration scheme to meet): no relief.
example : ({ cottage with requiresRegistration := false } : Rental).relieved = false := by decide

-- 67.7(4): reassessable outside the normal period.
example : reassessable false = true := by decide

example : (explain cottage 30000_00).conclusion = true := by decide

end Canteen.Tests.RentalRelief2024
