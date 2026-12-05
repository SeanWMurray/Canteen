import Canteen.ITA.S123_6.BankSurtax

/-!
# Tests: section 123.6 and 191.5

Constructed examples.
-/

namespace Canteen.Tests.BankSurtax

open Canteen Canteen.ITA Canteen.ITA.BankSurtax

example : member true false false = true ∧ member false false false = false := by decide

-- 123.6: a stand-alone bank with $500,000,000 of taxable income: 1.5% × $400,000,000 = $6,000,000.
example : surtax 500000000_00 false 365 [] = 6000000_00 := by decide
-- A 73-day short year: B = $20,000,000.
example : deduction false 73 [] = 20000000_00 := by decide
-- A related group allocating $60,000,000 to this member: 1.5% × $440,000,000.
example : surtax 500000000_00 true 365 [60000000_00] = 6600000_00 := by decide
-- No allocation filed: B is nil.
example : surtax 500000000_00 true 365 [] = 7500000_00 := by decide
-- An allocation over $100,000,000 in total is not valid.
example : validAllocation [60000000_00, 50000000_00] = false ∧ validAllocation [60000000_00, 40000000_00] = true := by
  decide
-- (6): a $20,000,000 fee paid to a related non-member to reduce the tax is added back: $300,000 more.
example : surtax (surtaxBase 500000000_00 20000000_00) false 365 [] = 6300000_00 := by decide

-- 191.5: a stand-alone life insurer with $3,000,000,000 in 2020 and $3,400,000,000 in 2021: 15% × ($3.2B − $1B) =
-- $330,000,000, paid $66,000,000 a year for five years.
def y20 : List Year := [⟨3000000000_00, 366⟩]
def y21 : List Year := [⟨3400000000_00, 365⟩]
example : recoveryDividend y20 y21 false [] = 330000000_00 := by decide
example : instalment 330000000_00 0 = 66000000_00 ∧ instalment 330000000_00 4 = 66000000_00 := by decide
-- (4): two 2021 years totalling 730 days: halved; a single 366-day 2020 year is not prorated.
example : yearIncome [⟨3400000000_00, 365⟩, ⟨3400000000_00, 365⟩] = 3400000000_00 := by decide

example : (explain 500000000_00 false 365 []).conclusion = true := by decide

end Canteen.Tests.BankSurtax
