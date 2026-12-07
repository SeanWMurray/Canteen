import Canteen.ITA.S79.SurrenderDefinitions

/-!
# Tests: 79(1), (5) to (7), 79.1(1), (2.1), (3), (4)

Constructed examples.
-/

namespace Canteen.Tests.SurrenderDefinitions

open Canteen Canteen.ITA Canteen.ITA.SurrenderDefinitions

-- 79(1): money and Treasury bills are not "property"; a mortgage of $400,000 with $12,000 of accrued interest has a
-- specified amount of $412,000; a conditional seller is a creditor.
example : isProperty .money = false ∧ isProperty .governmentDebt = false ∧ isProperty .other = true := by decide
example : specifiedAmount 400000_00 12000_00 = 412000_00 := by decide
example : creditor false false true = true := by decide

-- 79.1(1): a trade receivable with a $50,000 cost amount, $10,000 of it deductible as a doubtful debt: $40,000.
example : specifiedCost false 0 50000_00 10000_00 = 40000_00 ∧ specifiedCost true 45000_00 0 0 = 45000_00 := by decide

-- 79(7): US$300,000 borrowed at 1.25: $375,000 whatever the rate on surrender.
example : atIssueRate 300000_00 1250000 = 375000_00 := by decide
-- 79(5): a shareholder's $60,000 15(1) benefit for the company later paying the surrendered mortgage: repayment of
-- assistance.
example : repaymentOfAssistance 60000_00 60000_00 true = 60000_00 ∧ repaymentOfAssistance 60000_00 60000_00 false = 0 := by decide
-- 79(6): no payment by the debtor through the creditor's acquisition.
example : paidByAcquisition true 412000_00 = 0 := by decide

-- 79.1(2.1): foreign resource property taken from a non-resident is not seized.
example : seized true true true = false ∧ seized true false true = true := by decide
-- 79.1(3), (4): a $30,000 capital gains reserve, reduced by $30,000 on seizure: nothing comes back.
example : reserveAfterSeizure 30000_00 30000_00 = 0 ∧ reserveAfterSeizure 30000_00 10000_00 = 20000_00 := by decide

example : (explain 30000_00 10000_00).conclusion = true := by decide

end Canteen.Tests.SurrenderDefinitions
