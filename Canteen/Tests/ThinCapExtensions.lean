import Canteen.ITA.S18.ThinCapExtensions

/-!
# Tests: thin capitalization for trusts, non-residents, back-to-back loans and partnerships, 18(4) to (8), 12(1)(l.1)

Constructed examples.
-/

namespace Canteen.Tests.ThinCapExtensions

open Canteen Canteen.ITA Canteen.ITA.ThinCapExtensions

-- 30 of 100 votes: a specified shareholder; 20% of votes and value: not; a lender holding shares only as security: not.
example : specifiedShareholder 30 100 10 100 = true ∧ specifiedShareholder 20 100 20 100 = false := by decide
example : specifiedShareholder 30 100 30 100 (.judged "shares held to safeguard a loan" true) = false := by decide
example : specifiedBeneficiary 25 100 = true := by decide
-- Which lenders count.
example : Lender.relatedNonResident.counts = true ∧ Lender.foreignBankBusiness.counts = false := by decide

-- (5)(b): a trust's $1,000,000 of contributions and $200,000 of tax-paid earnings, less $300,000 distributed: $900,000.
example : trustEquity 100000000 20000000 30000000 = 90000000 := by decide
-- (5)(c): a non-resident with $5,000,000 of Canadian business property and $2,000,000 of related debts: 40% of
-- $3,000,000.
example : nonResidentEquity 500000000 200000000 = 120000000 := by decide
-- (4): $100,000 of interest on $3,000,000 averaged, against $1,000,000 of equity: half is denied.
example : denied 10000000 300000000 100000000 = 5000000 := by decide
example : denied 10000000 300000000 200000000 = 0 := by decide
-- (8): $30,000 of FAPI in respect of $50,000 of denied interest to a controlled foreign affiliate.
example : cfaRelief 5000000 3000000 = 3000000 := by decide

-- (6), (6.1): Canco owes an arm's length bank $1,000,000; the bank owes Canco's parent $600,000 on a linked deposit and
-- an unrelated depositor $400,000.
def loan : BackToBack :=
  { particular := 100000000, linked := .judged "deposit made because of the loan" true,
    intermediaryDebts := [(1, 60000000, true), (2, 40000000, false)] }
example : loan.applies = true ∧ loan.deemedDebt 1 = 60000000 ∧ loan.deemedDebt 2 = 0 := by decide
-- $50,000 of interest: $30,000 deemed paid to the parent.
example : deemedInterest 5000000 60000000 100000000 = 3000000 := by decide
-- Linked debts under 25%: no back-to-back loan.
example : ({ loan with intermediaryDebts := [(1, 20000000, true)] } : BackToBack).deemedDebt 1 = 0 := by decide
-- The intermediary is a related Canadian: excluded.
example : ({ loan with excludedIntermediary := true } : BackToBack).applies = false := by decide

-- (7): a 30% partner owes $300,000 of the partnership's $1,000,000 debt to its parent.
example : debtAmount 100000000 30 100 = 30000000 := by decide
-- 12(1)(l.1): $20,000 of partnership interest on it, with half of the member's debts in excess: $10,000; less $4,000 of
-- related FAPI.
example : partnershipInclusion 2000000 150000000 300000000 0 = 1000000 := by decide
example : partnershipInclusion 2000000 150000000 300000000 400000 = 600000 := by decide

example : (explain loan).reliesOn = ["deposit made because of the loan"] := by decide

end Canteen.Tests.ThinCapExtensions
