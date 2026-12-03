import Canteen.ITA.S78.UnpaidAmounts

/-!
# Tests: unpaid amounts, section 78

Constructed examples.
-/

namespace Canteen.Tests.UnpaidAmounts

open Canteen Canteen.ITA Canteen.ITA.UnpaidAmounts

-- 78(1)(a): $50,000 of management fees accrued to the owner's holding company, $20,000 paid within two years: $30,000
-- included in year 3.
example : ({ amount := 5000000, nonArmsLength := true, paidByYear2 := 2000000 } : Expense).outcome = { inclusion := 3000000 } := by decide
-- 78(1)(b): with a timely agreement, deemed paid and lent back instead.
example : ({ amount := 5000000, nonArmsLength := true, paidByYear2 := 2000000, agreement := .timely } : Expense).outcome =
    { deemedPaid := 3000000, deemedLoan := 3000000 } := by decide
-- With $3,000 withheld under 153, the loan is $27,000.
example : ({ amount := 5000000, nonArmsLength := true, paidByYear2 := 2000000, agreement := .timely, withheld := 300000 } : Expense).outcome.deemedLoan = 2700000 := by
  decide
-- 78(3): a late agreement: 25% included, and deemed paid.
example : ({ amount := 5000000, nonArmsLength := true, paidByYear2 := 2000000, agreement := .late } : Expense).outcome =
    { inclusion := 750000, deemedPaid := 3000000, deemedLoan := 3000000 } := by decide
-- Owed at arm's length, or paid in time: nothing.
example : ({ amount := 5000000, nonArmsLength := false } : Expense).outcome = {} := by decide
example : ({ amount := 5000000, nonArmsLength := true, paidByYear2 := 5000000 } : Expense).outcome.inclusion = 0 := by decide
-- 78(2): wound up in year 1 owing $40,000: included in year 1.
example : ({ amount := 5000000, nonArmsLength := true, woundUpInYear := some 1, paidByWindingUp := 1000000 } : Expense).outcome =
    { inclusion := 4000000, inclusionYear := 1 } := by decide
-- 78(5): a bonus to the owner-manager is left to 78(4).
example : ({ amount := 5000000, nonArmsLength := true, remuneration := true } : Expense).outcome = {} := by decide
-- 78(4): a $100,000 bonus, $60,000 paid within 180 days of year end: $60,000 deductible now, $40,000 when paid.
example : remunerationSplit 10000000 6000000 = (6000000, 4000000) := by decide

end Canteen.Tests.UnpaidAmounts
