import Canteen.ITA.S147_3.PensionTransfers

/-!
# Tests: transfers out of a registered pension plan (147.3)

Constructed examples.
-/

namespace Canteen.Tests.PensionTransfers

open Canteen Canteen.ITA Canteen.ITA.PensionTransfers

-- Kim leaves her employer at 45 and takes the $600,000 commuted value of her defined benefit pension. Regulation 8517
-- allows $420,000 to her locked-in RRSP; the other $180,000 is income, and if paid into her RRSP is an RRSP premium.
def kim : Transfer := { amount := 60000000, provision := .definedBenefit, dest := .rrsp, prescribed := 42000000 }
example : sheltered kim = 42000000 := by decide
example : excess kim = 18000000 := by decide
example : rrspPremium kim = 18000000 := by decide

-- A $95,000 money purchase account moved directly to her RRSP or RRIF, or to buy an ALDA, is wholly sheltered.
example : excess { amount := 9500000, provision := .moneyPurchase, dest := .rrif } = 0 := by decide
example : excess { amount := 9500000, provision := .moneyPurchase, dest := .alda } = 0 := by decide
-- Paid to her first and then contributed, it is income.
example : excess { amount := 9500000, provision := .moneyPurchase, dest := .rrsp, singleDirect := false } = 9500000 := by
  decide

-- Her former spouse's $150,000 share under the separation agreement goes to his RRSP tax-free; without an order or
-- written agreement it would not.
def division : Transfer := { amount := 15000000, provision := .spouseDivision, dest := .rrsp }
example : excess division = 0 := by decide
example : excess { division with entitled := false } = 15000000 := by decide

-- Surplus moved with a defined benefit transfer taints it.
example : sheltered { kim with surplus := true } = 0 := by decide

-- Kim cannot deduct the $180,000 premium (no room) and withdraws $180,000 from the RRSP the next year: she deducts
-- $180,000, so it is not taxed twice. Withdrawing only $50,000, she deducts $50,000.
example : deduction 18000000 0 18000000 0 = 18000000 := by decide
example : deduction 5000000 0 18000000 0 = 5000000 := by decide

#guard !(explain kim).conclusion

end Canteen.Tests.PensionTransfers
