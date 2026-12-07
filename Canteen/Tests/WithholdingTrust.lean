import Canteen.ITA.S227.WithholdingTrust

/-!
# Tests: 227(1) to (7.1), (8.1) to (8.6), (9.1) to (16)

Constructed examples.
-/

namespace Canteen.Tests.WithholdingTrust

open Canteen Canteen.ITA Canteen.ITA.WithholdingTrust

-- 227(4.1): a restaurant owing $80,000 of withheld source deductions sells its equipment for $200,000; the bank's
-- secured claim is $150,000: the Crown takes $80,000, the bank $120,000.
example : distribute 80000_00 200000_00 150000_00 = (80000_00, 120000_00, 0) := by decide
-- Proceeds of $50,000: all to the Crown.
example : distribute 80000_00 50000_00 150000_00 = (50000_00, 0, 0) := by decide

-- (5): a receiver-manager that keeps paying wages without remitting is jointly liable; an outside supplier is not.
example : jointlyLiable .receiverManager true true = true ∧ jointlyLiable .other true true = false := by decide

-- (6): $25,000 of Part XIII tax paid in 2024 where $15,000 was owed, applied for in 2026: $10,000 (less $4,000 of
-- other Crown debt); applied for in 2027: nothing.
example : excessRefund 25000_00 15000_00 4000_00 2024 2026 = 6000_00 ∧ excessRefund 25000_00 15000_00 0 2024 2027 = 0 := by decide
-- (6.1): $25,000 withheld on a $100,000 shareholder loan; repaid in 2025 when a dividend would bear $15,000 (treaty):
-- $15,000; part of a series: nothing.
example : loanRefund 25000_00 15000_00 false 2025 2026 = 15000_00 ∧ loanRefund 25000_00 15000_00 true 2025 2026 = 0 := by decide

-- (3): no TD1: the basic amount only.
example : claimAmount false 30000_00 16129_00 = 16129_00 := by decide
-- (8.3): $5,000 not withheld from a resident's March pay (interest from April 15, day 105): paid July 31 (day 212):
-- 107 days at 9%: $131.91; a non-resident paid the next July: to payment.
example : interestDays true 105 212 485 = 107 ∧ interest 5000_00 9 107 = 131_91 := by decide
example : interestDays true 105 600 485 = 380 ∧ interestDays false 105 600 485 = 495 := by decide
-- (8.4): the US consultant's unwithheld $3,000: the payer owes it; a resident's: not as tax.
example : taxLiability true 3000_00 = 3000_00 ∧ taxLiability false 3000_00 = 0 := by decide
-- (8.6): a certified non-resident employer that made reasonable inquiries: no penalty.
example : penaltyApplies true true = false ∧ penaltyApplies true false = true := by decide

-- (9.1): $450 remitted late: no penalty base; $2,000: $1,500; knowingly: the whole $2,000.
example : penaltyBase 450_00 false = 0 ∧ penaltyBase 2000_00 false = 1500_00 ∧ penaltyBase 2000_00 true = 2000_00 := by decide
-- (9.5): a second branch's first failure is not a repeat.
example : repeatFailure 2 [1] = false ∧ repeatFailure 1 [1] = true := by decide

example : (explain 80000_00 200000_00 150000_00).conclusion = true := by decide

end Canteen.Tests.WithholdingTrust
