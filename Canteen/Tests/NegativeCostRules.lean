import Canteen.ITA.S40.NegativeCostRules

/-!
# Tests: 40(3.111), (3.13), (3.131), (3.15), (3.19), (3.2), (12)

Constructed examples.
-/

namespace Canteen.Tests.NegativeCostRules

open Canteen Canteen.ITA Canteen.ITA.NegativeCostRules

-- 40(3.111): a law firm: a professional partnership.
example : professionalPartnership true = true := by decide

-- 40(3.131): a member who worked in the business for one month, then stopped, to avoid 40(3.1): a specified member.
example : specifiedMember false true = true ∧ specifiedMember false false = false := by decide
-- (3.15): a partnership running the same hotel since 1993, with no new capital: excluded.
example : excludedInterest true false = true ∧ excludedInterest true true = false := by decide

-- 40(3.1), (3.13): a limited partner whose cost is $50,000 of contributions and $20,000 of income against $150,000 of
-- losses and distributions; it contributes $80,000 on December 30 and the partnership lends it back on January 2 in the
-- series: the contribution is ignored, and its $80,000 gain remains.
def contributions : List Contribution := [⟨50000_00, false⟩, ⟨80000_00, true⟩]
example : countedContributions contributions = 50000_00 := by decide
example : gain (gainApplies true false false false) 20000_00 contributions 150000_00 = 80000_00 := by decide
-- A genuine contribution: no gain.
example : gain true 20000_00 [⟨50000_00, false⟩, ⟨80000_00, false⟩] 150000_00 = 0 := by decide
-- (3.2): on a 98(1)(c) cessation, 40(3.1) gives way; (3.19): 40(3) applies only without 40(3.1).
example : gainApplies true false false true = false ∧ ordinaryRuleApplies true = false := by decide

-- 40(12): flow-through shares costing $100,000 (the exemption threshold), deducted to nil and given to a charity when
-- worth $120,000: the $120,000 gain is exempt under 38(a.1), but $100,000 is a further capital gain.
example : flowThroughGain 100000_00 120000_00 = 100000_00 ∧ flowThroughGain 100000_00 60000_00 = 60000_00 := by decide

example : (explain true 20000_00 contributions 150000_00).conclusion = true := by decide

end Canteen.Tests.NegativeCostRules
