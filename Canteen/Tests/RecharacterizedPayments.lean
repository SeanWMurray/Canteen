import Canteen.ITA.Reg5900.RecharacterizedPayments

/-!
# Tests: recharacterized payments between affiliates, 95(2)(d.1) dispositions and currency (Regulations 5907(2.7),
# (5.01), (9.1))

Constructed examples.
-/

namespace Canteen.Tests.RecharacterizedPayments

open Canteen Canteen.ITA Canteen.ITA.RecharacterizedPayments

-- A Dutch financing affiliate lends to its German sister, which runs an active business. Interest of $400,000 accrues
-- (payable) in the sister's 2026 year and is paid in 2027.
def interest : Payment := ⟨40000000, 2026, 2027, false, false⟩
example : interest.earliest = 2026 := by decide
-- The sister deducts it against its 2026 active business earnings, and not again in 2027.
example : interest.deductionIn 2026 = 40000000 ∧ interest.deductionIn 2027 = 0 := by decide
example : interest.totalOver [2025, 2026, 2027] = 40000000 := by decide
-- The Dutch affiliate's interest income, fully deductible against the sister's active business earnings, is active.
example : inclusion (.property 40000000 (.fact false) 10000) = 40000000 := by decide
-- Already deducted under 5907(2)(j): not deducted again.
example : ({ interest with deducted2j := true } : Payment).deductionIn 2026 = 0 := by decide
-- Clause (D): a second affiliate paying interest on money borrowed to buy the first affiliate's shares deducts it in
-- its earliest year and is deemed to carry on an active business there that year.
def clauseD : Payment := ⟨25000000, 2027, 2027, true, false⟩
example : clauseD.deductionIn 2027 = 25000000 ∧ clauseD.deemedActive 2027 = true := by decide
example : clauseD.deemedActive 2028 = false := by decide

-- 5907(5.01): a $1,000,000 Canadian-currency gain converted to euros at 0.68 on the disposition date.
example : convert 100000000 680000 = 68000000 := by decide
-- 5907(9.1): a 95(2)(d.1) disposition's earnings follow that paragraph.
example : underD1 true 0 5000000 = 0 ∧ underD1 false 0 5000000 = 5000000 := by decide

#guard (explain interest).conclusion
#guard !(explain { interest with deducted2j := true }).conclusion
