import Canteen.ITA.S80.ForgivenAmountTransfers

/-!
# Tests: the deferred gain on surrender (80.03) and transferring a forgiven amount (80.04)

Constructed examples.
-/

namespace Canteen.Tests.ForgivenAmountTransfers

open Canteen Canteen.ITA Canteen.ITA.ForgivenAmountTransfers

-- 80.03: Parentco's adjusted cost base of Subco's shares was cut by $300,000 of forgiven amounts (53(2)(g.1)); on the
-- 88(1) winding-up, its gain on them is $100,000: a $200,000 deemed gain.
def windUp : Surrender := { g1 := 30000000, gain := 10000000 }
example : windUp.deemedGain = 20000000 := by decide
-- Sold to a stranger instead (not a surrender): none.
example : ({ windUp with surrendered := false } : Surrender).deemedGain = 0 := by decide
-- (7): $150,000 designated is treated as forgiven debt; $50,000 stays a gain. With $100,000 of non-capital losses the
-- forgiven amount uses them and $25,000 is income.
def designated : Surrender := { windUp with designated := 15000000 }
example : designated.deemedGain = 5000000 ∧ designated.forgiven = 15000000 := by decide
example : DebtForgiveness.inclusion (designated.settlement { issuedFor := 0, principal := 0, nonCapital := [10000000] }) = 2500000 := by decide
-- (8): Subco's shares were qualified small business corporation shares: so is the deemed property.
example : ({ windUp with qualified := true } : Surrender).deemedQualified = true := by decide

-- 80.04: Opco has used its losses and pools to the maximum and transfers $200,000 of a forgiven amount to its sister
-- Holdco, which has $300,000 of non-capital losses: Opco's C is $200,000, and Holdco absorbs it in its losses.
def toSister : Agreement := { specified := 20000000 }
example : toSister.c = 20000000 ∧ DebtForgiveness.forgiven (toSister.transferee { issuedFor := 0, principal := 0 }) = 20000000 := by decide
example : DebtForgiveness.inclusion (toSister.transferee { issuedFor := 0, principal := 0, nonCapital := [30000000] }) = 0 := by decide
-- Opco is liable for up to $60,000 of Holdco's taxes for four years.
example : toSister.liabilityCap = 6000000 := by decide
-- (8): they became related mainly to file (judged): C is nil.
example : ({ toSister with relatedToFile := .judged "J-80.04-8" true } : Agreement).c = 0 := by decide
-- Filed late, or before using Opco's own pools to the maximum: no effect.
example : ({ toSister with filed := false } : Agreement).c = 0 ∧ ({ toSister with debtorMaxed := false } : Agreement).liabilityCap = 0 := by decide

end Canteen.Tests.ForgivenAmountTransfers
