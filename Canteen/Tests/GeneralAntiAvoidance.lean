import Canteen.ITA.S245.GeneralAntiAvoidance

/-!
# Tests: the general anti-avoidance rule, 245

A series of transactions that saves $300,000 of tax on a $1,000,000 benefit, with circular funds and no real change in
risk. Constructed examples.
-/

namespace Canteen.Tests.GeneralAntiAvoidance

open Canteen Canteen.ITA Canteen.ITA.GeneralAntiAvoidance

def series : Facts := { taxBenefit := 100000000, unchangedRisk := true, entirelyTaxPurpose := true, lacksSubstance := .judged "J-GAAR-ES" true, misuseOrAbuse := .judged "J-GAAR-4" true, extraTax := 30000000 }

-- An avoidance transaction, a misuse (judged): the benefit is denied, and a 25% penalty on the $300,000.
example : applies series = true ∧ denied series = 100000000 ∧ penalty series = 7500000 := by decide
example : substanceFactors series = 2 := by decide
example : (explain series).reliesOn = ["J-GAAR-ES", "J-GAAR-4"] := by decide
-- (5.1) C: a $20,000 gross negligence penalty for the same transaction comes off.
example : penalty { series with grossNegligencePenalty := 2000000 } = 5500000 := by decide
-- Disclosed under 237.3 or 237.4, or (5.2) reliance on guidance (judged): no penalty, though the benefit is denied.
example : penalty { series with disclosed := true } = 0 ∧ denied { series with disclosed := true } = 100000000 := by decide
example : penalty { series with reliance := .judged "J-GAAR-52" true } = 0 := by decide
-- (3): not a main purpose (judged); (4): no misuse or abuse (judged).
example : applies { series with notMainPurpose := .judged "J-GAAR-3" true } = false := by decide
example : denied { series with misuseOrAbuse := .judged "J-GAAR-4" false } = 0 := by decide
-- No tax benefit, no avoidance transaction.
example : applies { series with taxBenefit := 0 } = false := by decide

end Canteen.Tests.GeneralAntiAvoidance
