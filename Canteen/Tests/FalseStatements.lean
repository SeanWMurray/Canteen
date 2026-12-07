import Canteen.ITA.S163.FalseStatements

/-!
# Tests: 163

Constructed examples.
-/

namespace Canteen.Tests.FalseStatements

open Canteen Canteen.ITA Canteen.ITA.FalseStatements

-- 163(2.1): a contractor leaves out $80,000 of cash sales ($10,000 of related expenses unclaimed), and claims $15,000
-- of personal expenses: a $85,000 understatement.
def u : Understatement :=
  { unreported := 80000_00, applicableDeductions := 10000_00, deductionsClaimed := 115000_00,
    deductionsAllowed := 100000_00 }
example : u.total = 85000_00 := by decide
-- (2): $25,000 of tax attributable and $4,000 of SR&ED credits overclaimed: $14,500; a trivial case: $100.
example : creditsOverclaimed [(10000_00, 6000_00)] = 4000_00 ∧ grossNegligencePenalty 25000_00 4000_00 = 14500_00 := by decide
example : grossNegligencePenalty 50_00 0 = 100_00 := by decide

-- (1), (1.1): $3,000 of interest omitted, having omitted $800 two years ago: the lesser of $300 and half of ($900 of
-- tax less $0 withheld).
example : repeatedLiable 3000_00 [0, 800_00] false = true ∧ repeatedPenalty 3000_00 900_00 0 = 300_00 := by decide
-- First time, or under $500 before: not liable.
example : repeatedLiable 3000_00 [0, 400_00] false = false ∧ repeatedLiable 3000_00 [0, 800_00] true = false := by decide

-- (2.2): $1,000,000 renounced, $600,000 of it known to be bad: $150,000.
example : flowThroughPenalty 600000_00 0 = 150000_00 := by decide

-- (2.4): a false T106: $24,000; a T1135 hiding $2,000,000 of foreign property: $100,000; a T1134 for a $300,000
-- affiliate: $24,000; with $5,000,000 held by a CFA (20% counted): $65,000.
example : foreignPenalty .t106 = 24000_00 ∧ foreignPenalty (.t1135 2000000_00) = 100000_00 := by decide
example : foreignPenalty (.t1134 300000_00 0) = 24000_00 ∧ foreignPenalty (.t1134 300000_00 5000000_00) = 65000_00 := by decide
example : foreignPenalty (.t1142 10000_00 0) = 2500_00 := by decide
-- (2.91): a 40% interest worth $400,000 in a $1,000,000 trust: 40 shares costing $10,000 each.
example : trustShares 400000_00 1000000_00 = (40, 10000_00) := by decide

-- (6): a bare trust holding $3,000,000 of property that did not file: $150,000.
example : trustReturnPenalty 3000000_00 = 150000_00 ∧ trustReturnPenalty 10000_00 = 2500_00 := by decide

example : (explain 25000_00 4000_00).conclusion = true := by decide

end Canteen.Tests.FalseStatements
