import Canteen.ITA.S122_5.GstSpecial

/-!
# Tests: the GST/HST credit's special rules (122.5)

Constructed examples.
-/

namespace Canteen.Tests.GstSpecial

open Canteen Canteen.ITA Canteen.ITA.GstCredit Canteen.ITA.GstSpecial

-- Lena, single with no children and $30,000 of income in 2024: the regular credit is $349 + $184 = $533 a year, $133.25 a
-- quarter. Her January 2026 top-up is ¼ of $1,599 less $133.25: $266.50, half the annual credit.
def lena : Facts := { taxationYear := 2024, income := 3000000, adjustedIncome := 3000000 }
example : quarterly lena = 13325 := by decide
example : annualWith topUpAmounts lena = 159900 := by decide
example : topUp lena = 26650 := by decide

-- On her 2025 return, paid from July 2026 under the enhanced credit: ($445 + $234) / 4 = $169.75 a quarter.
def lena25 : Facts := { lena with taxationYear := 2025 }
example : payment enhancedAmounts lena25 = 16975 := by decide
example : topUp lena25 = 0 := by decide

-- Sam and Alex share custody of their two children; Sam, single, claims the eligible dependant amount for one. Sam's
-- payment averages the payment with both children ($445 × 2 + $234 × 2 = $1,358, a quarter $339.50) and without them
-- ($445 + $234 = $679, a quarter $169.75): $254.62.
def sam : Facts :=
  { taxationYear := 2025, dependants := 2, eligibleDependantClaimed := true, income := 3000000,
    adjustedIncome := 3000000 }
example : payment enhancedAmounts sam = 33950 := by decide
example : payment enhancedAmounts (without sam 2) = 16975 := by decide
example : sharedPayment enhancedAmounts sam 2 = 25462 := by decide

-- Raj's 2023 income leaves a $30 quarterly credit: the four are paid at once in July.
example : lump [3000, 3000, 3000, 3000] = [12000, 0, 0, 0] := by decide
-- A credit cut to $40 from January after a change in status: January and April are paid together.
example : lump [9000, 9000, 4000, 4000] = [9000, 9000, 8000, 0] := by decide
-- Payments of $50 or more are not lumped.
example : lump [5000, 5000, 5000, 5000] = [5000, 5000, 5000, 5000] := by decide

-- A child of separated parents who agree goes to the mother; failing agreement, to both if both receive the child
-- benefit; otherwise to the one the Minister picks.
example : dependantOf (some "mother") ["mother", "father"] "father" = ["mother"] := by decide
example : dependantOf none ["mother", "father"] "father" = ["mother", "father"] := by decide
example : dependantOf none [] "father" = ["father"] := by decide

#guard (explain enhancedAmounts lena).conclusion

end Canteen.Tests.GstSpecial
