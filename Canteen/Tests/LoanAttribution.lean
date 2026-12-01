import Canteen.ITA.S56.LoanAttribution

/-!
# Tests: interest-free and low-interest loans (56(4.1) to (4.3))

A grandparent lends $200,000 interest-free to an adult grandchild, who invests it and earns $8,000. Constructed
examples.
-/

namespace Canteen.Tests.LoanAttribution

open Canteen Canteen.ITA Canteen.ITA.LoanAttribution

def loan : Facts := { mainReason := .judged "J-56-4.1" true, income := 800000 }

-- To shift the income to a lower-rate grandchild: the $8,000 is the grandparent's.
example : attributed loan = 800000 ∧ (applies.explain loan).reliesOn = ["J-56-4.1"] := by decide
-- To help the grandchild buy a home, not to save tax (judged): the grandchild's.
example : attributed { loan with mainReason := .judged "J-56-4.1" false } = 0 := by decide
-- 56(4.2): interest at the prescribed rate, paid by January 30 each year: nothing attributed.
example : attributed { loan with commercialRate := true, interestPaidOnTime := true } = 0 := by decide
-- The rate charged but one year's interest paid late: attributed.
example : attributed { loan with commercialRate := true } = 800000 := by decide
-- An arm's length lender: not 56(4.1).
example : attributed { loan with creditorMeets := false } = 0 := by decide
-- A loan to a spouse: 74.1 already attributes it all, so 56(4.1) adds nothing.
example : attributed { loan with attributed74_1 := 800000 } = 0 := by decide
-- From a family trust the grandparent funded, $3,000 of it under 75(2): $5,000 is the trust's.
example : attributed { loan with creditor := .trust, attributed75_2 := 300000 } = 500000 := by decide
-- 56(4.3): $50,000 of other property's $100,000 cost repaid with the loaned money: half its $6,000 of income.
example : repaymentShare 600000 5000000 10000000 = 300000 := by decide

end Canteen.Tests.LoanAttribution
