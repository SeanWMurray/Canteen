import Canteen.ITA.S125.PassiveGrindAssociation

/-!
# Tests: 125(3.1), (5.2)

Constructed examples.
-/

namespace Canteen.Tests.PassiveGrindAssociation

open Canteen Canteen.ITA Canteen.ITA.PassiveGrindAssociation

-- 125(3.1): a $500,000 limit with $200,000 assigned to a related corporation: $300,000.
example : limitAfterAssignments 500000_00 [200000_00] = 300000_00 := by decide

-- 125(5.2): an operating company moves its $2,000,000 portfolio (earning $90,000) to a sister company owned by the
-- owner's brother (related, not associated) to keep it out of E: deemed associated, so E is $100,000 with its own
-- $10,000, and the grind is $250,000.
def sister : Related := { aaii := 90000_00, loanOrTransfer := true, toReduceE := true }
example : sister.deemedAssociated = true ∧ e 10000_00 [sister] = 100000_00 ∧ grind 100000_00 = 250000_00 := by decide
-- Without the purpose: not counted; E $10,000 and no grind.
example : e 10000_00 [{ sister with toReduceE := false }] = 10000_00 ∧ grind 10000_00 = 0 := by decide
-- An associated corporation counts regardless.
example : e 10000_00 [{ aaii := 90000_00, associated := true }] = 100000_00 := by decide
-- E of $150,000 or more grinds the whole limit.
example : grind 200000_00 = 500000_00 := by decide

example : (explain 10000_00 [sister]).conclusion = true := by decide

end Canteen.Tests.PassiveGrindAssociation
