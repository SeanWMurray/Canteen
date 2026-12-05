import Canteen.ITA.S135.PatronageRules

/-!
# Tests: 135(1.1), (4), (6) and (8)

Constructed examples.
-/

namespace Canteen.Tests.PatronageRules

open Canteen Canteen.ITA Canteen.ITA.PatronageRules

example : nonArmsCounts true false = true ∧ nonArmsCounts false false = false := by decide

-- (4): a grain co-op credits 2% of purchases: $1,000 on $50,000 and $2,000 on $100,000: allocations; $2,500 on
-- $100,000 breaks the rate.
def fair : List Credit := [⟨50000_00, 1000_00, true, true⟩, ⟨100000_00, 2000_00, true, true⟩]
example : allocations fair true = true := by decide
example : allocations [⟨50000_00, 1000_00, true, true⟩, ⟨100000_00, 2500_00, true, true⟩] true = false := by decide
-- Not held out: none.
example : allocations fair false = false := by decide
-- Member income: $600,000 of income, $3,000,000 of $4,000,000 of business with members: $450,000.
example : memberIncome 600000_00 3000000_00 4000000_00 = 450000_00 := by decide

-- Payments: $10,000 in shares with $6,000 redeemed: $6,000; applied to a member's loan obligation under a by-law: all.
example : paid 10000_00 (.paper 6000_00) = 6000_00 ∧ paid 10000_00 (.appliedToLiability true) = 10000_00 := by decide
-- (6): $850 paid after $150 withheld: a $1,000 payment.
example : gross 850_00 150_00 = 1000_00 := by decide
-- (8): 500 t sold to the wheat board, 500 t delivered to the co-op, credited on 500 t.
example : throughBoard 500 500 500 = 500 := by decide

example : (explain fair true).conclusion = true := by decide

end Canteen.Tests.PatronageRules
