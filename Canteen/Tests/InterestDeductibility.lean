import Canteen.ITA.S20.InterestDeductibility

/-!
# Tests: interest on borrowed money (20(1)(c), 20(3))

$200,000 borrowed at 5%: $10,000 of interest a year. Constructed examples.
-/

namespace Canteen.Tests.InterestDeductibility

open Canteen Canteen.ITA Canteen.ITA.InterestDeductibility

def loan : Borrowing := { description := "the loan", principal := 20000000, interest := 1000000, use := .property }

-- Borrowed to buy shares: all $10,000 deductible.
example : deduction loan = 1000000 := by decide
-- To earn business income: deductible.
example : deduction { loan with use := .business } = 1000000 := by decide
-- For a home: nil.
example : deduction { loan with use := .personal } = 0 := by decide
-- To buy property with exempt income, or a life insurance policy: nil.
example : deduction { loan with use := .exempt } = 0 ∧ deduction { loan with use := .lifeInsurance } = 0 := by decide
-- No legal obligation to pay interest: nil.
example : deduction { loan with legalObligation := false } = 0 := by decide
-- No purpose of earning income (judged): nil, and the explanation says it rests on the judgment call.
def noPurpose : Borrowing := { loan with incomePurpose := .judged "J-INC" false }
example : deduction noPurpose = 0 ∧ (explain noPurpose).reliesOn = ["J-INC"] := by decide
-- 20(3): a new loan repaying the investment loan is deductible; one repaying a mortgage is not.
example : deduction { loan with use := .refinancing, previousUse := .property } = 1000000 := by decide
example : deduction { loan with use := .refinancing, previousUse := .personal } = 0 := by decide
-- Only $150,000 traced to the shares: 75% of the interest.
example : deduction { loan with traced := some 15000000 } = 750000 := by decide
-- An unreasonable rate: only a reasonable amount.
example : deduction { loan with interest := 3000000, reasonable := some 1200000 } = 1200000 := by decide
-- Totals, and the property part for the minimum tax.
example : total [loan, { loan with use := .business }, { loan with use := .personal }] = 2000000 ∧
    propertyPart [loan, { loan with use := .business }] = 1000000 := by decide

-- 20(1)(d): $500 of interest paid this year on last year's unpaid interest: deductible too.
example : deduction { loan with compoundPaid := 50000 } = 1050000 := by decide
-- 20(2.2): borrowed to fund an RRSP annuity policy: not a "life insurance policy", so not barred.
example : deduction { loan with use := .lifeInsurance, excludedPolicy := true } = 1000000 := by decide
example : deduction { loan with use := .lifeInsurance } = 0 := by decide
-- 20(1)(c)(iii): interest on an assistance payment under an appropriation Act, without an income purpose.
example : deduction { loan with use := .assistance, incomePurpose := .fact false } = 1000000 := by decide
-- 20(2): $190,000 actually borrowed for a promise to pay $200,000, $95,000 of it used for the property: $100,000 of
-- the larger amount is deemed so used.
example : deemedBorrowed { loan with principal := 19000000, promised := some 20000000, traced := some 9500000 } = 20000000 ∧
    deemedUsed { loan with principal := 19000000, promised := some 20000000, traced := some 9500000 } = 10000000 := by decide

/-! ## 20(1)(c)(iv), 20(2.01), (2.1) -/

-- (iv): $5,000 of interest on money borrowed for a 12.2 annuity: all of it before payments begin, even with no income
-- purpose.
def annuityLoan : Borrowing := { loan with use := .annuity, interest := 500000, incomePurpose := .fact false }
example : deduction annuityLoan = 500000 := by decide
-- Once payments have begun, no more than the year's $3,000 12.2 inclusion.
example : deduction { annuityLoan with annuityInclusion := some 300000 } = 300000 := by decide
-- (2.1): $1,000 of $10,000 of policy loan interest not verified by the insurer: $9,000; (2.01) the same for 10/8 amounts.
example : deduction { loan with notInterest := 100000 } = 900000 := by decide
-- Half traced: the half of what is interest.
example : deduction { loan with notInterest := 100000, traced := some 10000000 } = 450000 := by decide

end Canteen.Tests.InterestDeductibility
