import Canteen.ITA.S260.SecuritiesLending

/-!
# Tests: securities lending arrangements, section 260

Constructed examples.
-/

namespace Canteen.Tests.SecuritiesLending

open Canteen Canteen.ITA Canteen.ITA.SecuritiesLending

-- 260(1): a pension fund lends listed shares to an arm's length dealer for a year, the dealer paying compensation for
-- dividends, the fund keeping its exposure: a securities lending arrangement; not a disposition.
def loan : Arrangement :=
  { security := .listedShare, identicalReturnExpected := true, substantiallyIdenticalReturnExpected := true,
    compensationObligation := true, riskUnchanged := true, armsLength := true, intendedDays := 365 }
example : loan.securitiesLending = true ∧ loan.disposition = false ∧ loan.specified = false := by decide
-- Between related parties, a 365-day term: not one, though it is a specified securities lending arrangement; 270 days
-- is fine.
example : ({ loan with armsLength := false } : Arrangement).securitiesLending = false ∧
    ({ loan with armsLength := false } : Arrangement).specified = true ∧
    ({ loan with armsLength := false, intendedDays := 270 } : Arrangement).securitiesLending = true := by decide
-- An avoidance purpose, unlisted shares, or no compensation obligation: a disposition.
example : ({ loan with avoidancePurpose := true } : Arrangement).disposition = true ∧
    ({ loan with security := .other } : Arrangement).disposition = true ∧
    ({ loan with compensationObligation := false } : Arrangement).disposition = true := by decide
-- A partnership interest deriving its value from listed shares: only a specified arrangement.
example : ({ loan with security := .derivedInterest } : Arrangement).securitiesLending = false ∧
    ({ loan with security := .derivedInterest } : Arrangement).specified = true := by decide
-- Government bonds lent: an arrangement.
example : ({ loan with security := .governmentDebt } : Arrangement).securitiesLending = true := by decide

-- 260(3): the borrower defaults and the lender keeps $1.2 million of cash collateral, $20,000 of which is a deemed
-- dividend: proceeds of $1.18 million.
example : settlementProceeds loan 120000000 2000000 = some 118000000 := by decide

-- 260(5), (5.1), (1.1): compensation for an eligible dividend from a Canadian borrower to a resident lender: an
-- eligible dividend; to a non-resident lender: a dividend, not eligible.
def rec : Receipt := { underlying := .dividend true, qualifyingPayer := true }
example : rec.character = .dividend true ∧
    ({ rec with recipientResident := false } : Receipt).character = .dividend false := by decide
-- From a non-resident without a Canadian permanent establishment, or with a main reason to receive a deductible
-- payment: ordinary income.
example : ({ rec with qualifyingPayer := false } : Receipt).character = .ordinary ∧
    ({ rec with mainReason := true } : Receipt).character = .ordinary := by decide
-- Compensation for bond interest: interest. For a trust distribution: trust income.
example : ({ rec with underlying := .interest } : Receipt).character = .interest ∧
    ({ rec with underlying := .trustAmount } : Receipt).character = .trustAmount := by decide

-- 260(6), (7): a registered dealer pays $30,000 of dividend compensation: it deducts $20,000 and is deemed to have paid
-- a $10,000 dividend for section 129. Another corporation deducts nothing; the whole $30,000 is a dividend paid.
def pay : Payment := { amount := 3000000, receivedAsDividend := true, registeredDealer := true }
example : pay.deduction = 2000000 ∧ pay.deemedDividendPaid = 1000000 := by decide
example : ({ pay with registeredDealer := false } : Payment).deduction = 0 ∧
    ({ pay with registeredDealer := false } : Payment).deemedDividendPaid = 3000000 := by decide
-- $15,000 of interest compensation: a short-seller in business deducts it all; an investor who held the borrowed bond
-- in a related account that included $9,000 of the interest deducts $9,000.
def bond : Payment := { amount := 1500000, receivedAsDividend := false, registeredDealer := false, soldInBusiness := true }
example : bond.deduction = 1500000 ∧
    ({ bond with soldInBusiness := false, distributionIncluded := 900000 } : Payment).deduction = 900000 := by decide

-- 260(6.1): $50,000 owed under a dividend rental arrangement; $40,000 of dividends identified as non-deductible.
example : rentalDeduction 5000000 4000000 = 4000000 := by decide

-- 260(8): $10,000 of compensation for a bond paying $10,000 of interest: interest. For a share: a dividend.
example : partXIII 1000000 1000000 0 false true true = ⟨1000000, 0⟩ ∧
    partXIII 1000000 0 1000000 false true true = ⟨0, 1000000⟩ := by decide
-- (8)(c): a share of a foreign corporation lent between related parties without full collateral: all interest.
example : partXIII 1000000 0 1000000 true false false = ⟨1000000, 0⟩ := by decide
-- Fully collateralized: the dividend character stands.
example : partXIII 1000000 0 1000000 true false true = ⟨0, 1000000⟩ := by decide

-- 260(8.1): $1 million of cash collateral, $30,000 of prescribed-rate interest, the lender returning $1,012,000: a
-- $18,000 deemed fee. With a reasonable fee paid: none. A rebate above the interest: none.
example : deemedFee false 3000000 100000000 101200000 = 1800000 ∧ deemedFee true 3000000 100000000 101200000 = 0 ∧
    deemedFee false 3000000 100000000 104000000 = 0 := by decide

-- 260(8.3)(c): not fully collateralized and related: the portfolio rate.
example : portfolioHolding false false = true ∧ portfolioHolding true false = false := by decide

example : (explain loan).conclusion = true := by decide

end Canteen.Tests.SecuritiesLending
