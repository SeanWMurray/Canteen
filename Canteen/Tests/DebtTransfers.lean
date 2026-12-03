import Canteen.ITA.S20.DebtTransfers

/-!
# Tests: accrued interest on transfers of debt, and prepayment penalties, 20(14), (14.1), (21), 18(9.1)

Constructed examples.
-/

namespace Canteen.Tests.DebtTransfers

open Canteen Canteen.ITA Canteen.ITA.DebtTransfers

-- A $1,000,000 bond at 5% sold 73 days after its last coupon: $10,000 accrued.
example : accrued 100000000 500 73 = 1000000 := by decide
-- 20(14): the seller includes $10,000; the buyer, collecting the $25,000 coupon, deducts $10,000.
example : ({ accruedInterest := 1000000, transfereeIncluded := 2500000 } : Transfer).transferorInclusion = 1000000 ∧
    ({ accruedInterest := 1000000, transfereeIncluded := 2500000 } : Transfer).transfereeDeduction = 1000000 := by decide
-- (a): the seller had already accrued $4,000 under 12(3): $6,000 more.
example : ({ accruedInterest := 1000000, alreadyIncluded := 400000, transfereeIncluded := 2500000 } : Transfer).transferorInclusion = 600000 := by decide
-- Not for an income bond.
example : ({ accruedInterest := 1000000, transfereeIncluded := 2500000, incomeBond := true } : Transfer).transfereeDeduction = 0 := by decide
-- 20(14.1): a debenture issued with $3,000 of pre-issue interest: the buyer deducts it; the issuer has nothing.
example : (issueWithInterest 300000 2500000).transfereeDeduction = 300000 ∧ (issueWithInterest 300000 2500000).transferorInclusion = 0 := by decide

-- 20(21): $30,000 of interest included, $20,000 collected, the debt sold at fair market value: $10,000 deducted.
example : dispositionDeduction 3000000 2000000 0 = 1000000 ∧ dispositionDeduction 3000000 2000000 0 false = 0 := by decide

-- 18(9.1)(d): a $30,000 penalty to repay a mortgage early, the interest saved worth $25,000: $25,000 is interest,
-- deductible if the money had been used to earn income; not if contingent on revenue.
example : ({ amount := 3000000, purpose := .prepayment, foregoneValue := 2500000 } : Payment).deductible = 2500000 := by decide
example : ({ amount := 3000000, purpose := .prepayment, foregoneValue := 2500000, stillUsed := .judged "J-INTEREST-USE" false } : Payment).deductible = 0 := by
  decide
example : ({ amount := 3000000, purpose := .prepayment, foregoneValue := 2500000, contingent := true } : Payment).deemedInterest = 0 := by decide
-- (c): $10,000 to reduce the rate, saving interest worth $12,000: $10,000 of interest.
example : ({ amount := 1000000, purpose := .rateReduction, foregoneValue := 1200000 } : Payment).deductible = 1000000 := by decide
-- (a): paid to extend the term: not this subsection.
example : ({ amount := 1000000, purpose := .rateReduction, foregoneValue := 1200000, extension := true } : Payment).deemedInterest = 0 := by decide

end Canteen.Tests.DebtTransfers
