import Canteen.ITA.S60.PensionRepayments

/-!
# Tests: repayments of pension benefits and pre-1988 past service contributions (60(j.02) to (j.04))

Constructed examples.
-/

namespace Canteen.Tests.PensionRepayments

open Canteen Canteen.ITA Canteen.ITA.PensionRepayments

-- Re-hired after retiring, Rita must repay $18,000 of pension she received in 2023 (and included in income), with
-- $1,200 of interest: all $19,200 is deductible.
def rita : Year := { post1989Repayments := 1920000 }
example : total rita = 1920000 := by decide

-- A retired teacher still paying, under a 1987 agreement, $6,000 a year for pre-1990 service, with $30,000 of pension
-- income: $6,000.
example : j02 { grandfathered := 600000, pensionIncome := 3000000 } = 600000 := by decide

-- Repaying $5,000 of a 1985 pension refund while contributing $2,000 currently: $1,500 now, the rest later.
def repay : Year := { pre1990Repayments := 500000, employeeContributions := 200000 }
example : j03 repay = 150000 := by decide

example : (explain rita).conclusion = true := by decide
