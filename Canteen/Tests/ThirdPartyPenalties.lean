import Canteen.ITA.S163_2.ThirdPartyPenalties

/-!
# Tests: 163.2

Constructed examples.
-/

namespace Canteen.Tests.ThirdPartyPenalties

open Canteen Canteen.ITA Canteen.ITA.ThirdPartyPenalties

-- 163.2(2), (6), (7): an accountant relying in good faith on a client's numbers: not culpable; a promoter of a tax
-- shelter doing the same: culpable; a clerk typing the return: not liable; the client's own controller (not a specified
-- employee): not liable.
example : liable .maker .goodFaithReliance false true true = false := by decide
example : liable .maker .goodFaithReliance true true true = true := by decide
example : liable .clerical .knowing false true true = false := by decide
example : liable (.clientEmployee false) .indifferent false true true = false := by decide
example : liable .supervisorWhoKnew .wilfulDisregard false true true = true := by decide

-- 163.2(3): a donation-shelter promoter entitled to $2,400,000 of fees: a $2,400,000 penalty; a one-off false appraisal
-- earning $800: $1,000; a non-planning statement: $1,000.
example : plannerPenalty true 2400000_00 0 = 2400000_00 ∧ plannerPenalty true 800_00 0 = 1000_00 := by decide
example : plannerPenalty false 2400000_00 0 = 1000_00 := by decide
-- (12)(b): $2,400,000 already assessed, the fees now $2,600,000: $200,000 more; (12)(a): a separate penalty.
example : plannerPenalty true 2600000_00 2400000_00 = 200000_00 ∧ laterAssessment 2400000_00 2600000_00 = some 200000_00 := by decide

-- 163.2(5): a preparer who inflated a client's expenses, the client's 163(2) penalty being $40,000: $40,000; a $900,000
-- client penalty with $30,000 of fees: $130,000; a $1,500 client penalty: $1,000 floor is below it, so $1,500.
example : preparerPenalty 40000_00 5000_00 0 = 40000_00 ∧ preparerPenalty 900000_00 30000_00 0 = 130000_00 := by decide
example : preparerPenalty 1500_00 0 0 = 1500_00 ∧ preparerPenalty 400_00 0 0 = 1000_00 := by decide
-- (5)(b)(i): a client understating $80,000 of tax: a $40,000 163(2) penalty.
example : otherPenalty 80000_00 0 = 40000_00 := by decide
-- (14): liable under both: the greater total.
example : combined [2400000_00] [130000_00] = 2400000_00 := by decide

-- (8): statements for 300 investors in one shelter (one identification number), and an appraisal of another property:
-- two penalties.
example : statementCount ["shelter-TS123456", "shelter-TS123456", "appraisal-lot7"] = 2 := by decide

-- (10), (11): with prescribed percentages of 90% and 110% (as given), a $150,000 appraisal of art worth $100,000:
-- deemed false; $105,000: not; shown reasonable and in good faith: not.
example : valuationDeemedFalse 150000_00 100000_00 9000 11000 false = true := by decide
example : valuationDeemedFalse 105000_00 100000_00 9000 11000 false = false := by decide
example : valuationDeemedFalse 150000_00 100000_00 9000 11000 true = false := by decide

example : (explain 40000_00 5000_00).conclusion = true := by decide

end Canteen.Tests.ThirdPartyPenalties
