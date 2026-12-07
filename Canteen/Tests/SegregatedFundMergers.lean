import Canteen.ITA.S138_1.SegregatedFundMergers

/-!
# Tests: 138.2

Constructed examples.
-/

namespace Canteen.Tests.SegregatedFundMergers

open Canteen Canteen.ITA Canteen.ITA.SegregatedFundMergers

-- 138.2(1), (6): an insurer merges two segregated funds on March 31, 2025 and elects on September 15: qualifying; on
-- October 15: late, unless the Minister allowed until then.
def merger : Transfer := { transferDay := ⟨2025, 3, 31⟩, electionFiled := ⟨2025, 9, 15⟩ }
example : merger.due = ⟨2025, 9, 30⟩ ∧ merger.qualifying = true := by decide
example : ({ merger with electionFiled := ⟨2025, 10, 15⟩ } : Transfer).qualifying = false := by decide
example : ({ merger with electionFiled := ⟨2025, 10, 15⟩, ministerDay := some ⟨2025, 11, 1⟩ } : Transfer).qualifying = true := by decide
-- A beneficiary paid cash as well: not qualifying.
example : ({ merger with beneficiariesOnlyGetTransfereeInterests := false } : Transfer).qualifying = false := by decide

-- (3): a bond fund property worth $1,000,000 with a $900,000 cost amount, nothing designated: transferred at $900,000;
-- designated at $960,000: a $60,000 gain; a property worth $500,000 costing $600,000: $500,000, a $100,000 loss.
example : transferAmount 1000000_00 900000_00 0 = 900000_00 ∧ result 1000000_00 900000_00 960000_00 = (60000_00, 0) := by decide
example : result 500000_00 600000_00 0 = (0, 100000_00) := by decide
-- (5): $100,000 of losses against $60,000 of gains: only $60,000 flows out to policyholders.
example : lossesFlowingOut 60000_00 100000_00 = 60000_00 := by decide

-- (2)(c): a policyholder's interest with a $25,000 cost amount: proceeds and new cost of $25,000.
example : beneficiaryRollover 25000_00 = (25000_00, 25000_00) := by decide
-- (2)(b): the transferor's $40,000 of losses: not deductible afterwards.
example : lossesCarriedOver true 40000_00 = 0 := by decide

example : (explain merger).conclusion = true := by decide

end Canteen.Tests.SegregatedFundMergers
