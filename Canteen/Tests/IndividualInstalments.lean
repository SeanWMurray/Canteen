import Canteen.ITA.S156.IndividualInstalments

/-!
# Tests: 155, 156, 156.1

Constructed examples.
-/

namespace Canteen.Tests.IndividualInstalments

open Canteen Canteen.ITA Canteen.ITA.IndividualInstalments

-- 156.1(1): an Ontario consultant with $30,000 of federal and $15,000 of provincial tax, $20,000 and $10,000 withheld
-- from a part-time salary: $15,000 of net tax owing; a Quebec consultant with $30,000 of federal tax, $20,000 withheld
-- and a $4,950 abatement: $5,050.
example : ({ federal := 30000_00, provincial := 15000_00, federalWithheld := 20000_00, provincialWithheld := 10000_00 } : Taxes).netTaxOwing false = 15000_00 := by decide
example : ({ federal := 30000_00, federalWithheld := 20000_00, abatement := 4950_00 } : Taxes).netTaxOwing true = 5050_00 := by decide
example : threshold true = 1800_00 ∧ threshold false = 3000_00 := by decide

-- (2)(b): $15,000 owing this year, $2,500 last year but $4,000 the year before: instalments; $2,500 and $2,000: none.
example : required false false 3000_00 15000_00 2500_00 4000_00 = true := by decide
example : required false false 3000_00 15000_00 2500_00 2000_00 = false := by decide
-- (2)(a): a farmer with $2,500 owing last year: none.
example : required true false 3000_00 15000_00 2500_00 8000_00 = false := by decide
-- (2)(c): a graduated rate estate: none.
example : required false true 3000_00 15000_00 9000_00 9000_00 = false := by decide

-- 156(1)(a): an estimated $16,000: $4,000 each quarter; a $12,000 prior base: $3,000.
example : (Method.estimate 16000_00).payments = [4000_00, 4000_00, 4000_00, 4000_00] := by decide
example : (Method.priorYear 12000_00).payments.sum = 12000_00 := by decide
-- (1)(b): bases of $12,000 (last year) and $10,000 (the year before): $2,500, $2,500, $3,500, $3,500.
example : (Method.noCalculation 12000_00 10000_00).payments = [2500_00, 2500_00, 3500_00, 3500_00] := by decide
-- The least of $16,000, $12,000 and $12,000: $12,000.
example : leastTotal 16000_00 12000_00 10000_00 = 12000_00 := by decide
-- 156(2): a mutual fund trust with a $2,000 capital gains refund: $500 less each quarter.
example : mftPayments (.priorYear 12000_00) 2000_00 = [2500_00, 2500_00, 2500_00, 2500_00] := by decide
-- 155: a farmer's $9,000 estimate: $6,000 by December 31.
example : farmerPayment 9000_00 = 6000_00 := by decide

-- 156.1(3): a proprietor dying July 1, 2025: only the March and June instalments were due.
example : dueBeforeDeath ⟨2025, 7, 1⟩ (quarterDays 2025) [3000_00, 3000_00, 3000_00, 3000_00] = [3000_00, 3000_00] := by decide
-- (4): $45,000 of tax, $30,000 withheld, $12,000 of instalments: $3,000 on the balance-due day.
example : balance 45000_00 30000_00 12000_00 = 3000_00 := by decide

example : (explain false 3000_00 15000_00 2500_00 4000_00).conclusion = true := by decide

end Canteen.Tests.IndividualInstalments
