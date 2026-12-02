import Canteen.ITA.S143_3.ExpenditureLimits

/-!
# Tests: expenditures paid with options or shares, and contingent amounts, 143.3, 143.4

Constructed examples.
-/

namespace Canteen.Tests.ExpenditureLimits

open Canteen Canteen.ITA Canteen.ITA.ExpenditureLimits

-- 143.3(3)(a): a corporation pays a consultant with shares worth $100,000 for services worth $60,000: $60,000 deductible.
example : ({ expenditure := 10000000, shareValue := 10000000, consideration := 6000000 } : Issued).amount = 6000000 := by decide
-- Services worth the shares' value: the whole $100,000.
example : ({ expenditure := 10000000, shareValue := 10000000, consideration := 10000000 } : Issued).amount = 10000000 := by decide
-- (3)(b): shares worth $100,000 issued on an option exercised at $30,000: $30,000.
example : ({ expenditure := 10000000, shareValue := 10000000, onExercise := true, exercisePrice := 3000000 } : Issued).amount = 3000000 := by
  decide
-- (2): $20,000 of an expenditure attributable to warrants granted is not an expenditure.
example : ({ expenditure := 5000000, optionPart := 2000000 } : Issued).amount = 3000000 := by decide
-- (5)(c): a section 85 cost is not reduced.
example : ({ expenditure := 10000000, shareValue := 10000000, consideration := 6000000, excluded := true } : Issued).amount = 10000000 := by decide

-- 143.4(2): a $500,000 expense the taxpayer may reduce by $200,000 (a rebate it expects): $300,000.
example : ({ expenditure := 50000000, contingent := 20000000 } : Contingent).amount = 30000000 := by decide
-- Paid $50,000 for that right: $350,000.
example : ({ expenditure := 50000000, contingent := 20000000, paidForRight := 5000000 } : Contingent).amount = 35000000 := by decide
-- (3): $120,000 of the contingent amount later paid, all for earning income.
example : laterPayment 12000000 10000 = 12000000 := by decide
-- (4), (5): a right to reduce by $80,000 arising in a later year, $10,000 paid for it: $70,000 under 12(1)(x).
example : subsequent 8000000 1000000 = 7000000 := by decide

end Canteen.Tests.ExpenditureLimits
