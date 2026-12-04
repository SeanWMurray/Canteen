import Canteen.ITA.S96.PartnershipRules

/-!
# Tests: section 96, the rest: leaving members, income rights, inclusion rates, at-risk anti-avoidance, elections

Constructed examples.
-/

namespace Canteen.Tests.PartnershipRules

open Canteen Canteen.ITA Canteen.ITA.PartnershipRules

-- (1.01): a member leaving on day 200 of a period ending on day 365: its period ends on day 199.
example : periodEndFor 365 200 true = 199 ∧ periodEndFor 365 200 false = 365 := by decide

-- (1.2), (1.3): a retired partner sells its income right for $300,000; the right cost $100,000, $40,000 deducted
-- earlier: $60,000 deductible, $240,000 income.
example : rightDeduction 300000_00 100000_00 40000_00 = 60000_00 ∧ rightIncome 300000_00 100000_00 40000_00 = 240000_00 :=
  by decide

-- (1.7): a $30,000 taxable capital gain at the partnership's 2/3, the member's fraction 1/2: $22,500.
example : rescale 30000_00 (1, 2) (2, 3) = 22500_00 := by decide
-- Same fraction: unchanged. (1.71): an undeterminable fraction from early 2000 is 3/4.
example : rescale 30000_00 (1, 2) (1, 2) = 30000_00 ∧ Era.before2000.fraction = (3, 4) := by decide

-- (1.8): a specified member's $12,000 share on an interest gifted by a parent is attributed.
example : attributed 12000_00 true true = 12000_00 ∧ attributed 12000_00 false true = 0 := by decide
-- (2.11)
example : costAddBack 50000_00 30000_00 = 30000_00 := by decide

-- (2.7): a $500,000 contribution, $400,000 lent back to the partner in a series: $100,000 counts.
example : effectiveContribution 500000_00 400000_00 true = 100000_00 ∧
    effectiveContribution 500000_00 400000_00 false = 500000_00 := by decide
-- (2.6): $200,000 owing to the partnership, repaid in a series of loans and repayments: still owing.
example : stillOwing 200000_00 200000_00 true = 200000_00 ∧ stillOwing 200000_00 200000_00 false = 0 := by decide

-- (3)
example : electionValid true true = true ∧ electionValid false true = false := by decide

-- (5), (6): a 97(2) election 10 months late, property worth $900,000 agreed at $100,000: the lesser of $20,000 and
-- $1,000; a 98(3) election, $50,000 over the proceeds, 4 months late: $500 (1/4% × 4 × $50,000) against $400.
example : penalty (excess97 900000_00 100000_00) 10 = 1000_00 := by decide
example : penalty (excess98 350000_00 300000_00) 4 = 400_00 := by decide
example : penalty 100000_00 2 = 200_00 := by decide
example : lateValid 30 false = true ∧ lateValid 40 false = false ∧ lateValid 40 true = true := by decide

-- (8): a foreign partnership's equipment costing $400,000, worth $250,000, when a Canadian joins: $250,000; an earlier
-- $30,000 loss on foreign property: nil.
example : resetCost 400000_00 250000_00 = 250000_00 ∧ earlierLoss 30000_00 true = 0 := by decide
-- (9): a member resident to avoid (8): ignored.
example : becomesCanadian true true false = true ∧ becomesCanadian true true true = false := by decide

example : (explain 800000_00 10).conclusion = true := by decide

end Canteen.Tests.PartnershipRules
