import Canteen.ITA.S80.DebtForgiveness

/-!
# Tests: debt forgiveness (section 80)

An operating company owes its bank $1,000,000 on an interest-bearing loan and settles it for $300,000. It has
non-capital losses of $200,000 (two years ago) and $100,000 (last year), a $100,000 net capital loss, $50,000 of
undepreciated capital cost, $30,000 of adjusted cost base in land, and $100,000 in shares of a related subsidiary.
Constructed examples.
-/

namespace Canteen.Tests.DebtForgiveness

open Canteen Canteen.ITA Canteen.ITA.DebtForgiveness

def loan : Facts :=
  { issuedFor := 100000000, principal := 100000000, paid := 30000000, nonCapital := [20000000, 10000000], netCapital := [10000000],
    depreciableRoom := 5000000, room9 := 3000000, room11 := 10000000 }

-- $700,000 forgiven: $300,000 of non-capital losses, $100,000 of net capital loss (using $200,000), $50,000 of UCC,
-- $30,000 of land, $100,000 of the subsidiary's shares: $20,000 remains, half of it included, $10,000.
example : run loan = ⟨70000000, 30000000, 10000000, 5000000, 0, 3000000, 0, 10000000, 0, 2000000, true, true⟩ ∧ inclusion loan = 1000000 := by
  decide
-- (11) designations come back in under B where the directed persons have tax attributes: a $60,000 residual balance.
example : inclusion { loan with residualBalance := 6000000 } = 4000000 := by decide
-- Not designating the UCC: (9) to (12) are not available, and $200,000 remains: $100,000 included.
example : inclusion { loan with designated5 := some 0 } = 10000000 := by decide
-- (12): no related shares, but $15,000 of capital losses this year: a $15,000 gain uses that much; $105,000 remains.
example : (run { loan with room11 := 0, capitalLosses := 1500000 }).s12 = 1500000 ∧ inclusion { loan with room11 := 0, capitalLosses := 1500000 } = 5250000 := by
  decide
-- (3): settled for $850,000, the $150,000 reduces the older loss first: $50,000 and $100,000 left; nothing included.
example : nonCapitalLeft { loan with paid := 85000000 } = [5000000, 10000000] ∧ inclusion { loan with paid := 85000000 } = 0 := by decide
-- A partnership includes all of what remains (E = 1), and has no (12) gain.
example : inclusion { loan with partnership := true, room11 := 0, capitalLosses := 1500000 } = 12000000 := by decide
-- Without the related shares, $120,000 remains: $60,000 included. 80.04: $20,000 of it transferred to a related
-- corporation: $50,000.
example : inclusion { loan with room11 := 0 } = 6000000 ∧ inclusion { loan with room11 := 0, transferred := 2000000 } = 5000000 := by decide
-- D: $40,000 of unrecognized losses on debts (40(2)(g)(ii)): $40,000 included.
example : inclusion { loan with room11 := 0, unrecognizedLosses := 4000000 } = 4000000 := by decide
-- A debt with no interest (not a commercial obligation), or a bankrupt debtor: nothing forgiven.
example : forgiven { loan with commercial := false } = 0 ∧ forgiven { loan with bankrupt := true } = 0 := by decide
-- Issued at a discount: A is the $950,000 issue price.
example : forgiven { loan with issuedFor := 95000000 } = 65000000 := by decide

end Canteen.Tests.DebtForgiveness
