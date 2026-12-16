import Canteen.ITA.S20.IncomeAndDeductionItems

/-!
# Tests: remaining business inclusions and deductions, 12(1)(d.2), (f), (r), (v), (x.1), (x.2); 20(1)(e.2), (g), (ii),
# (kk), (ll), (m.2), (m.3), (bb), (dd), (ee), (vv)

Constructed examples.
-/

namespace Canteen.Tests.IncomeAndDeductionItems

open Canteen Canteen.ITA Canteen.ITA.IncomeAndDeductionItems
open Canteen.ITA.ScientificResearch (Pool)

-- 12(1)(f): $80,000 of insurance for a damaged warehouse roof, $60,000 spent on repairs in the year: $60,000.
example : insuranceSpent 80000_00 60000_00 true = 60000_00 := by decide

-- 12(1)(v): $500,000 of expenditures, but $350,000 of assistance arrives after $300,000 was deducted: $150,000.
def pool : Pool := { current := 500000_00, assistance := 350000_00, priorDeductions := 300000_00 }
example : negativePool pool = 150000_00 ∧ pool.balance = 0 := by decide

-- 12(1)(x.1): $2,000 of 68.4(2) rebates, $200 repaid, $10,000 already taken out of losses: 10 × 1,800 − 10,000.
example : ({ received := 2000_00, repaid := 200_00, lossReduction := 10000_00 } : FuelRebates).inclusion = 8000_00 :=
  by decide

-- 20(1)(m.3): a $1,000,000 premium on a ten-year re-opening (3,650 days), 365 days in: $900,000 reserved; it comes
-- back next year under 12(1)(d.2) against an $800,000 reserve, a net $100,000 inclusion.
def reopen : Reopening := { premium := 1000000_00, termDays := 3650, elapsedDays := 365 }
example : reopen.reserve = 900000_00 := by decide
example : reserveNet reopen.reserve ({ reopen with elapsedDays := 730 } : Reopening).reserve = 100000_00 := by decide
-- An unreasonable premium: no reserve.
example : ({ reopen with premiumReasonable := false } : Reopening).reserve = 0 := by decide

-- 20(1)(e.2): $12,000 of premiums, $4,000 net cost of pure insurance, a $1,000,000 policy assigned for a loan averaging
-- $500,000: $2,000.
def policy : Collateral := { premiums := 12000_00, netCostOfPureInsurance := 4000_00, averageOwing := 500000_00,
                             faceAssigned := 1000000_00 }
example : policy.deduction = 2000_00 := by decide
-- Not required by the lender: nothing.
example : ({ policy with requiredCollateral := false } : Collateral).deduction = 0 := by decide

-- 20(1)(g), (ee), (vv): listing fees, a hook-up paid to the utility, and an anti-dumping duty on inventory; a duty on a
-- machine is capital.
example : deductions [(.corporateFees true, 50000_00), (.serviceConnection true false, 15000_00),
    (.duty false, 7000_00), (.duty true, 9000_00)] = 72000_00 := by decide

example : (explain pool).conclusion = true := by decide

end Canteen.Tests.IncomeAndDeductionItems
