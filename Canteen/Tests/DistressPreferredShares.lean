import Canteen.ITA.S80.DistressPreferredShares

/-!
# Tests: distress preferred shares, 80.02

Constructed examples.
-/

namespace Canteen.Tests.DistressPreferredShares

open Canteen Canteen.ITA Canteen.ITA.DistressPreferredShares

-- (3): a struggling company settles a $1 million bank loan with distress preferred shares, adding $700,000 to the
-- class's paid-up capital, and $100,000 of cash: $800,000 paid; $200,000 forgiven.
example : paidByShare 100000000 70000000 = 70000000 ∧
    DebtForgiveness.forgiven (debtSettlement 100000000 100000000 70000000 10000000) = 20000000 := by decide
-- Paid-up capital of $1.2 million: only the $1 million principal is paid by the share; nothing forgiven.
example : DebtForgiveness.forgiven (debtSettlement 100000000 100000000 120000000 0) = 0 := by decide

-- (2): the share, issued for $700,000, later has $50,000 of paid-up capital added and $150,000 returned: $600,000.
def dps : Share := { issuedFor := 70000000, pucIncreases := 5000000, pucReturned := 15000000 }
example : dps.amount = 60000000 := by decide
-- (4): redeemed for a new $600,000 note: nothing forgiven; for a $450,000 note: $150,000.
example : DebtForgiveness.forgiven (settlement dps [.debt 60000000]) = 0 ∧
    DebtForgiveness.forgiven (settlement dps [.debt 45000000]) = 15000000 := by decide
-- (5): exchanged for another distress preferred share with $600,000 of paid-up capital: nothing.
example : DebtForgiveness.forgiven (settlement dps [.distressShare 60000000]) = 0 := by decide
-- (6): exchanged for common shares worth $100,000 and $200,000 of cash: $300,000 forgiven.
example : DebtForgiveness.forgiven (settlement dps [.other 10000000, .money 20000000]) = 30000000 := by decide
-- (7): the share's terms are amended so it is no longer a distress preferred share, when worth $250,000: $350,000.
example : DebtForgiveness.forgiven (ceases dps 25000000) = 35000000 := by decide
-- Cancelled for nothing: all $600,000.
example : DebtForgiveness.forgiven (settlement dps []) = 60000000 := by decide

example : (explain dps []).conclusion = true := by decide

end Canteen.Tests.DistressPreferredShares
