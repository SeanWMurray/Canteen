import Canteen.ITA.S129.DividendRefundRules

/-!
# Tests: conditions on the dividend refund, and associated corporations (129(1) to (1.2), (4.2), (6))

Constructed examples.
-/

namespace Canteen.Tests.DividendRefundRules

open Canteen Canteen.ITA Canteen.ITA.DividendRefundRules

-- Holdco pays $60,000 of non-eligible dividends: $40,000 to its owner, $20,000 on shares an investor bought mainly to
-- trigger a refund (judged): only $40,000 counts; and $10,000 of eligible dividends.
def paid : List Paid := [{ amount := 4000000 }, { amount := 2000000, refundPurpose := .judged "J-129-1.2" true }, { amount := 1000000, eligible := true }]
example : counted paid = (1000000, 4000000) ∧ (explain paid).reliesOn = ["J-129-1.2"] := by decide
-- (1.1): a dividend to a bankrupt controlling corporation does not count.
example : counted [{ amount := 4000000, toBankruptController := true }] = (0, 0) := by decide
-- Paid after the corporation went public: does not count.
example : counted [{ amount := 4000000, whilePrivate := false }] = (0, 0) := by decide
-- 129(1): a $15,333 refund, but the return was filed four years late: none.
example : refund true 1533333 = 1533333 ∧ refund false 1533333 = 0 := by decide

-- 129(4.2): $30,000 of Part IV tax on eligible dividends, $10,000 on non-eligible; $60,000 of losses claimed (38⅓%,
-- $23,000): $10,000 absorbed by the non-eligible tax, $13,000 by the eligible: $17,000 left for the eligible account.
example : eligiblePartIV 3000000 0 6000000 1000000 0 = 1700000 := by decide
-- $20,000 of losses ($7,666) within the $10,000: the eligible part untouched.
example : eligiblePartIV 3000000 0 2000000 1000000 0 = 3000000 := by decide

-- 129(6): Opco pays its associated Rentco $120,000 of rent, deducted against Opco's active business income; Rentco's
-- related expenses are $30,000: $90,000 is Rentco's active business income, eligible for the small business deduction.
def rent : AssociatedPayment := { amount := 12000000, deductiblePortion := 12000000, expenses := 3000000 }
example : rent.activeIncome = 9000000 ∧ rent.propertyIncome = 0 := by decide
-- Only $80,000 deductible against active income (the rest against Opco's investment income): $40,000 stays property income.
example : ({ rent with deductiblePortion := 8000000 } : AssociatedPayment).propertyIncome = 4000000 := by decide

end Canteen.Tests.DividendRefundRules
