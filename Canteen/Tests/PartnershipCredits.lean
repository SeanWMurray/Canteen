import Canteen.ITA.S127.PartnershipCredits

/-!
# Tests: investment tax credits through trusts and partnerships, 127(7), (8) to (8.5), (12) to (12.3)

Constructed examples.
-/

namespace Canteen.Tests.PartnershipCredits

open Canteen Canteen.ITA Canteen.ITA.PartnershipCredits

-- (7): an estate with $30,000 of credits designates $10,000 and $15,000: valid, $5,000 left; $35,000: not valid.
example : designationsValid 30000_00 [10000_00, 15000_00] = true ∧ trustAfter 30000_00 [10000_00, 15000_00] = 5000_00 :=
  by decide
example : designationsValid 30000_00 [20000_00, 15000_00] = false := by decide

-- (8): $200,000 of general credits and $50,000 of restricted ones; a 25% member: $62,500, or $50,000 if specified.
def credits : Credits := { general := 200000_00, restricted := 50000_00 }
example : memberShare credits 2500 false = 62500_00 ∧ memberShare credits 2500 true = 50000_00 := by decide

-- (8.31), (8.3): $42,500 left after shares of $50,000, $62,500 and $95,000; a member with $300,000 of the $1,000,000
-- invested by full-period non-specified members gets $12,750.
example : unallocated credits [50000_00, 62500_00, 95000_00] = 42500_00 := by decide
example : reallocated 42500_00 300000_00 1000000_00 = 12750_00 := by decide
-- (8.4): electing to renounce $20,000 of $62,500.
example : afterElection 62500_00 20000_00 = 42500_00 := by decide

-- (8.1), (8.2): a limited partner in at $1,000,000, with $100,000 of income and $300,000 of losses since, and $50,000
-- distributed: (a) $950,000. The partnership spent $3,000,000 and its limited partners' (a) amounts total $2,000,000:
-- (b) $950,000. Its (8) amount of $150,000 arose on $1,500,000 of spending: capped at $95,000.
def lp : LimitedPartner :=
  { atRiskAtEntry := 1000000_00, incomeShares := 100000_00, lossShares := 300000_00, distributions := 50000_00,
    atRisk := 900000_00 }
example : lp.paraA = 950000_00 ∧ lp.base 3000000_00 2000000_00 = 950000_00 := by decide
example : lp.credit 150000_00 1500000_00 3000000_00 2000000_00 = 95000_00 := by decide
-- With an at-risk amount of $100,000 and $40,000 of clean economy credits: $60,000.
def thin : LimitedPartner := { lp with atRisk := 100000_00, cleanEconomy := 40000_00 }
example : thin.credit 150000_00 1500000_00 3000000_00 2000000_00 = 60000_00 := by decide
-- A partnership that spent only $500,000: the base is the partner's proportion, $237,500, so $23,750.
example : lp.base 500000_00 2000000_00 = 237500_00 := by decide
example : lp.credit 150000_00 1500000_00 500000_00 2000000_00 = 23750_00 := by decide

-- (12), (12.1), (12.3): $40,000 of credits allocated for depreciable property reduce its $400,000 capital cost.
example : reduced 400000_00 40000_00 = 360000_00 := by decide
-- (12.2): a 2025 deduction of credits on 2026 property is made in 2026.
example : deductionYear 2025 2026 = 2026 ∧ deductionYear 2026 2025 = 2026 := by decide

example : (explain lp 150000_00 1500000_00 3000000_00 2000000_00).conclusion = true := by decide

end Canteen.Tests.PartnershipCredits
