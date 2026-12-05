import Canteen.ITA.S212.WithholdingRest

/-!
# Tests: 212(2.1), (5), (5.2), (5.3) and (19) to (23)

Constructed examples.
-/

namespace Canteen.Tests.WithholdingRest

open Canteen Canteen.ITA Canteen.ITA.WithholdingRest

-- (2.1): a fully collateralized loan of US shares: no dividend withholding on the compensation payment.
example : dividendExempt true true false true = true ∧ dividendExempt true false false true = false := by decide

-- (5): $400,000 for a film, $300,000 relating to Canadian use: $75,000; a Canadian news program: nil.
example : filmTax 400000_00 300000_00 false = 75000_00 ∧ filmTax 400000_00 300000_00 true = 0 := by decide
-- (5.2): a loan-out corporation taxed on $500,000 pays the actor $450,000: nothing more; $520,000: $20,000 taxable.
example : actorTaxable 450000_00 500000_00 = 0 ∧ actorTaxable 520000_00 500000_00 = 20000_00 := by decide
-- (5.3).
example : withholding 75000_00 (some 30000_00) = 30000_00 ∧ withholding 75000_00 none = 75000_00 := by decide

-- (20): a 90-day repo of Canada bonds by a dealer with 102% cash: designated; one meant for a year: not.
example : designated true true 102 90 = true ∧ designated true true 102 365 = false := by decide
-- (19): $500,000,000 received from non-residents, $50,000,000 provided, capital $20,000,000 (×10 = $200,000,000), at 5%:
-- $250,000,000 × 25% × 5% / 365 = $8,561.64.
def day : Day := { received := 500000000_00, provided := 50000000_00, capitalEmployed := 20000000_00, requiredMargin := 0, rateBp := 500 }
example : day.b = 250000000_00 ∧ day.tax = 856164 := by decide
-- Fully covered: nil.
example : { day with capitalEmployed := 50000000_00 }.tax = 0 := by decide

-- (21), (22): $1,000,000 of interest on a related-party loan paid to a coupon holder taxed at 0% where the creditor
-- would pay 25%: all $1,000,000 deemed paid to the creditor; at 10% to the holder: $600,000.
example : strippedInterest 1000000_00 2500 0 true false = 1000000_00 := by decide
example : strippedInterest 1000000_00 2500 1000 true false = 600000_00 := by decide
-- A prospectus bond: no.
example : strippedInterest 1000000_00 2500 0 true (publiclyOffered true false) = 0 := by decide

example : (explain day).conclusion = true := by decide

end Canteen.Tests.WithholdingRest
