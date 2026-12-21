import Canteen.ITA.S146_2.TfsaCessation

/-!
# Tests: TFSAs, the issuer's capped liability, ceasing contracts and deposits, and exclusivity

Constructed examples.
-/

namespace Canteen.Tests.TfsaCessation

open Canteen Canteen.ITA Canteen.ITA.TfsaCessation

-- A day-trading TFSA owes $20,000 of business tax; the trust has $8,000 left and paid out $5,000 after the assessment.
example : issuerLiability 2000000 800000 500000 = 1300000 := by decide
example : holderLiability 2000000 = 2000000 := by decide
example : (explain 2000000 800000 500000).conclusion = true := by decide

-- If the trust still holds $30,000, the issuer bears all $20,000.
example : issuerLiability 2000000 3000000 0 = 2000000 := by decide

-- A TFSA annuity contract worth $15,000 ceases to qualify: a separate contract costing $15,000.
example : cease .annuityContract 1500000 = { proceeds := 1500000, newCost := 1500000, separateContract := true } := by
  decide
example : (cease .deposit 1500000).separateContract = false := by decide

example : canBe true .resp = false := by decide
example : canBe true .tfsa = true := by decide
