import Canteen.ITA.S211.LifeInvestmentIncome

/-!
# Tests: the tax on life insurers' investment income, Part XII.3

Constructed examples.
-/

namespace Canteen.Tests.LifeInvestmentIncome

open Canteen Canteen.ITA Canteen.ITA.LifeInvestmentIncome

-- "net interest rate": long bonds averaging 5%: 55% of it, 2.75%; for a benefit guaranteed at 3% in 1988, 65% of 1%.
example : netInterestRate 500 none = 275 ∧ netInterestRate 500 (some 300) = 65 ∧ netInterestRate 350 (some 300) = 0 := by
  decide

-- A life insurer with $1,000,000 and $900,000 of reserves on a taxable policy, $500,000 of (c.1) amounts each year, and
-- $10,000 of accrued income reported to the policyholder.
def year : Year :=
  { bondYield := 500, liabilities := [{ reserve := 100000000, priorReserve := 90000000 }],
    policies := [{ c1 := 50000000, priorC1 := 50000000, accrued := 1000000 }] }
example : year.a = 2612500 ∧ year.d = 2500000 ∧ year.c = 1000000 ∧ year.income = 4112500 := by decide
-- 15%; a $10,000 loss the next year is deducted the year after.
example : run [] [4112500, -1000000, 3000000] = [616875, 0, 300000] := by decide
-- The loss expires after 20 years.
example : (run [] ([-1000000] ++ List.replicate 19 0 ++ [3000000])).getLast? = some 300000 := by decide
example : (run [] ([-1000000] ++ List.replicate 20 0 ++ [3000000])).getLast? = some 450000 := by decide
-- C's phase-in: 15% three years in, 50% from the tenth step.
example : phaseIn 3 = 1500 ∧ phaseIn 12 = 5000 := by decide
-- (4): a 182-day year: A and D halved, roughly.
example : ({ year with days := 182 } : Year).a = 1302671 := by decide
-- 211.3: instalments of 1/12 of the lesser of this year's estimate and last year's annualized tax.
example : annualized 182 100000 = 200549 ∧ instalment 1200000 1000000 = 83333 := by decide

example : (explain year).conclusion = true := by decide

end Canteen.Tests.LifeInvestmentIncome
