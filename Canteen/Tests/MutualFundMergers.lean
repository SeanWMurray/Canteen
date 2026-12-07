import Canteen.ITA.S132_2.MutualFundMergers

/-!
# Tests: 132.2

Constructed examples.
-/

namespace Canteen.Tests.MutualFundMergers

open Canteen Canteen.ITA Canteen.ITA.MutualFundMergers

-- 132.2(1): a corporate-class fund merging each class into its own trust, elected in time: qualifying; a SIFT
-- wind-up corporation: not; cash paid to some investors: not.
def merger : Exchange := { transferor := .mutualFundCorporation false, transferees := 3 }
example : merger.qualifying = true := by decide
example : ({ merger with transferor := .mutualFundCorporation true } : Exchange).qualifying = false := by decide
example : ({ merger with onlyUnits := false } : Exchange).qualifying = false := by decide
example : ({ merger with classesMatched := false } : Exchange).qualifying = false := by decide
-- (6): a transfer in September 2025: due in March 2026.
example : dueMonth 2025 9 = (2026, 3) ∧ dueMonth 2025 4 = (2025, 10) := by decide

-- (3)(a): the transferee's own shares worth $1,000,000, cost $700,000: reset at $700,000 (or a designated $900,000);
-- shares with an accrued loss (worth $500,000, cost $800,000): realized at $500,000.
example : retainedAmount 1000000_00 700000_00 0 = 700000_00 ∧ retainedAmount 1000000_00 700000_00 900000_00 = 900000_00 := by decide
example : retainedAmount 500000_00 800000_00 0 = 500000_00 := by decide
-- (3)(d): a class with $50,000 of UCC worth $30,000: $20,000 deducted.
example : classDeduction 50000_00 30000_00 = 20000_00 := by decide

-- (4): a $10,000,000 portfolio with a $6,000,000 cost transferred for units: $6,000,000, or an agreed $7,000,000.
example : transferAmount 10000000_00 6000000_00 0 0 = 6000000_00 ∧ transferAmount 10000000_00 6000000_00 7000000_00 0 = 7000000_00 := by decide
-- $8,000,000 of cash consideration as well: at least $8,000,000.
example : transferAmount 10000000_00 6000000_00 0 8000000_00 = 8000000_00 := by decide
-- (5)(d): equipment with a $200,000 capital cost transferred at $120,000: the transferee keeps $200,000, $80,000 claimed.
example : transfereeCapital 200000_00 120000_00 = (200000_00, 80000_00) := by decide

-- (3)(e), (f), (g): the transferor's units cost nil; an investor's shares with a $40,000 ACB become units costing
-- $40,000; an affiliated investor later selling units worth $30,000 costing $40,000: proceeds $40,000, no loss.
example : considerationCost true 10000000_00 = 0 ∧ investorRollover 40000_00 = (40000_00, 40000_00) := by decide
example : affiliatedProceeds false 30000_00 40000_00 = 40000_00 ∧ affiliatedProceeds false 50000_00 40000_00 = 50000_00 := by decide

-- (3)(i): $900,000 of RCGTOH less a $300,000 refund, a third of the net property to this transferee: $200,000.
example : rcgtohAddition 900000_00 300000_00 1000000_00 3000000_00 = 200000_00 := by decide
-- (3)(j): pre-merger losses expire.
example : lossesAfter true 500000_00 = 0 := by decide

example : (explain merger).conclusion = true := by decide

end Canteen.Tests.MutualFundMergers
