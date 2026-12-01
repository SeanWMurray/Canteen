import Canteen.ITA.S80.DeemedSettlements

/-!
# Tests: deemed settlements (80.01)

Constructed examples.
-/

namespace Canteen.Tests.DeemedSettlements

open Canteen Canteen.ITA Canteen.ITA.DeemedSettlements

def owed : DebtForgiveness.Facts := { issuedFor := 100000000, principal := 100000000 }

-- (2)(b): 30% of the value of the shares is a significant interest; 20% of votes and value is not.
example : significantInterest 1000 3000 = true ∧ significantInterest 2000 2000 = false := by decide

-- (3): Holdco bought Opco's $1,000,000 debt for $600,000 and they amalgamate: settled by a $600,000 payment, $400,000
-- forgiven.
example : DebtForgiveness.forgiven (onAmalgamation owed 60000000 0) = 40000000 := by decide
-- With $50,000 of unpaid interest Holdco included in income: $350,000 forgiven.
example : DebtForgiveness.forgiven (onAmalgamation owed 60000000 5000000) = 35000000 := by decide

-- (4): Subco owes Parentco $1,000,000 (its cost) and is wound up under 88(1) without payment: on the election, settled
-- at cost, nothing forgiven; without it, $1,000,000.
example : DebtForgiveness.forgiven (onWindingUp owed 100000000 0 true) = 0 ∧ DebtForgiveness.forgiven (onWindingUp owed 100000000 0 false) = 100000000 := by
  decide
-- (5): a distress preferred share with a $700,000 adjusted cost base: settled at it.
example : DebtForgiveness.forgiven (preferredOnWindingUp owed 70000000) = 30000000 := by decide

-- (6) to (8): the shareholder's holding company buys Opco's $1,000,000 bank loan for $600,000: parked below 80%, settled,
-- $400,000 forgiven.
def bought : Holding := { principal := 100000000, specifiedCost := 60000000, everArmsLength := true, holderNotArmsLength := true }
example : bought.parked = true ∧ bought.settles = true ∧ (bought.settlement owed).map DebtForgiveness.forgiven = some 40000000 := by decide
-- Bought for $850,000 (85%): not settled.
example : ({ bought with specifiedCost := 85000000 } : Holding).settles = false := by decide
-- A shareholder loan never held at arm's length: never parked.
example : ({ bought with everArmsLength := false } : Holding).parked = false := by decide
-- Bought by a stranger: not parked.
example : ({ bought with holderNotArmsLength := false } : Holding).parked = false := by decide

-- (9): a trade debt to an unrelated supplier becomes statute-barred: all of it forgiven; to a related one, not.
example : (statuteBarred owed false).map DebtForgiveness.forgiven = some 100000000 ∧ statuteBarred owed true = none := by decide

-- (10): Opco later repays the $1,000,000 in full: $600,000 of principal was left after the $400,000 forgiven; half of
-- the $400,000 beyond it, $200,000, is deducted.
def repaid : LaterPayment := { payment := 100000000, principal := 100000000, forgivenSince := 40000000 }
example : repaid.b = 60000000 ∧ repaid.deduction = 20000000 := by decide
-- Paying only $600,000: nothing deducted.
example : ({ repaid with payment := 60000000 } : LaterPayment).deduction = 0 := by decide
-- Parked in order to deduct later: nothing.
example : ({ repaid with planned := true } : LaterPayment).deduction = 0 := by decide

end Canteen.Tests.DeemedSettlements
