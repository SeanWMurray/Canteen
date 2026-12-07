import Canteen.ITA.S137_1.DepositInsurers

/-!
# Tests: 137.1, 141

Constructed examples.
-/

namespace Canteen.Tests.DepositInsurers

open Canteen Canteen.ITA Canteen.ITA.DepositInsurers

-- 137.1(5): a provincial credit union stabilization fund holding $60,000,000 of provincial bonds and $40,000,000 of
-- other property: qualifies; $40,000,000 and $60,000,000: not; the CDIC: always.
def fund : Corporation := { stabilizationFund := true, investmentCost := 60000000_00, otherPropertyCost := 100000000_00 }
example : fund.qualifies = true := by decide
example : ({ fund with investmentCost := 40000000_00 } : Corporation).qualifies = false := by decide
example : ({ cdic := true } : Corporation).qualifies = true := by decide
-- (5.1): its wholly-owned subsidiary holding a distressed credit union's shares.
example : subsidiaryDeemed true true true = true := by decide

-- (1) to (4): $3,000,000 of bond interest, $200,000 of gains, $50,000 of discount, $12,000,000 of premiums
-- (excluded), $400,000 of inspection costs, $300,000 of interest on assistance borrowings, and a $5,000,000 grant to a
-- member (not deductible): income $2,550,000.
def year : Year :=
  { otherIncome := 3000000_00, debtGains := 200000_00, discountAmortized := 50000_00, premiums := 12000000_00,
    operatingExpenses := 400000_00, assistanceInterest := 300000_00, denied := 5000000_00 }
example : year.income = 2550000_00 := by decide
-- (9): at a 19% small business deduction rate, 19% of $2,550,000.
example : tax false 19 2550000_00 0 = 484500_00 := by decide
-- (6): never a private corporation.
example : privateCorporation true true = false := by decide

-- (10), (11): a credit union receiving a $1,000,000 grant, repaying $200,000, its members paid $300,000, a $500,000
-- loan settled for $100,000: $1,500,000 included; $150,000 of premiums deducted.
def member : Member :=
  { assistance := 1000000_00, repaidInYear := 200000_00, paidToDepositors := 300000_00,
    obligationsSettled := 500000_00, paidOnSettlement := 100000_00, premiumsPaid := 150000_00 }
example : member.inclusion = 1500000_00 ∧ member.deduction = 150000_00 := by decide
-- (11)(b), (12): repaying $400,000 of last year's assistance: deducted now, unless excluded from last year by amendment.
example : ({ member with priorRepayments := 400000_00 } : Member).deduction = 550000_00 := by decide
example : ({ member with priorRepayments := 400000_00, excludedByAmendment := 400000_00 } : Member).deduction = 150000_00 := by decide

-- 141: a resident life insurer is public; its new holding company meeting the dispersal conditions in its specified
-- period is public; its unlisted shares are listed for TCP purposes 100 days after demutualization, not 200.
example : publicCorporation true false false false = true ∧ publicCorporation false true true false = true := by decide
example : deemedListed true false 100 183 = true ∧ deemedListed true false 200 183 = false := by decide

example : (explain fund).conclusion = true := by decide

end Canteen.Tests.DepositInsurers
