import Canteen.ITA.S8.GstAndForfeitures

/-!
# Tests: sales tax in benefits, employee GST rebates and forfeited employee securities (6(7), (8), 8(11), (12))

Constructed examples.
-/

namespace Canteen.Tests.GstAndForfeitures

open Canteen Canteen.ITA Canteen.ITA.GstAndForfeitures

-- An employer gives Zoe a $1,000 television, paying $130 of HST: the benefit is $1,130.
example : benefitCost 100000 13000 = 113000 := by decide

-- Zoe claims a $260 GST/HST rebate on her employment expenses, $200 on deducted expenses and $60 on her car: $200 is
-- income when received, and her car's capital cost of $30,000 becomes $29,940. Her $4,000 of expenses, with $500
-- reimbursed, are still deductible at $3,500.
def zoeRebate : Rebate := { onExpenses := 20000, onCapital := 6000 }
example : rebateIncome zoeRebate = 20000 := by decide
example : capitalCostAfter 3000000 zoeRebate = 2994000 := by decide
example : section8Deduction 400000 50000 zoeRebate = 350000 := by decide

-- Yan was taxed on a $10,000 stock option benefit for shares held in trust, deducting $5,000 under 110(1)(d); he leaves
-- before vesting and the trust returns the shares to the company for what was paid: he deducts $5,000.
def yan : Forfeiture := { conditions := true, benefit := 1000000, optionDeduction := 500000 }
example : forfeitureDeduction yan = 500000 := by decide

-- If the company paid more than it received, the conditions fail: nothing.
def yanFails : Forfeiture := { yan with conditions := false }
example : forfeitureDeduction yanFails = 0 := by decide

example : (explain yan).conclusion = true := by decide
