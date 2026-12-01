import Canteen.ITA.S56.RestrictiveCovenants

/-!
# Tests: restrictive covenants (56.4)

A vendor sells a business and agrees not to compete for five years; $100,000 is said to be for the covenant.
Constructed examples.
-/

namespace Canteen.Tests.RestrictiveCovenants

open Canteen Canteen.ITA Canteen.ITA.RestrictiveCovenants

def covenant : Facts := { amount := 10000000 }

-- Nothing more: $100,000 of income under (2).
example : inclusion covenant = 10000000 ∧ treatment covenant = .income := by decide
-- Integral to the sale of the shares, for no separate proceeds (judged): part of the sale; no income under (2).
example : treatment { covenant with integralToSale := .judged "J-56.4-7" true } = .partOfSale ∧
    inclusion { covenant with integralToSale := .judged "J-56.4-7" true } = 0 := by decide
-- (3)(b): a goodwill amount, elected jointly: Class 14.1 for the purchaser.
example : treatment { covenant with goodwillElected := true } = .goodwill ∧
    purchaserTreatment { covenant with goodwillElected := true } = "the capital cost of Class 14.1 property (56.4(4)(b))" := by decide
-- (3)(c): tied to the sale of the vendor's shares of the operating company, added to proceeds.
example : treatment { covenant with eligibleInterestSale := true } = .proceeds := by decide
-- (9): but if it would otherwise be business income, it is income.
example : treatment { covenant with eligibleInterestSale := true, otherwiseIncome := true } = .income := by decide
-- (3)(a): a key employee's covenant paid as part of employment.
example : treatment { covenant with employmentIncome := true } = .employment := by decide
-- A purchaser not at arm's length: no (3) exception.
example : treatment { covenant with goodwillElected := true, armsLengthPurchaser := false } = .income := by decide
-- (6): an arm's length employee's non-compete for no proceeds, the vendors receiving everything: part of the sale.
example : treatment { covenant with employeeCovenant := true } = .partOfSale := by decide
-- Not a restrictive covenant at all (judged): outside 56.4.
example : treatment { covenant with isCovenant := .judged "J-56.4-1" false } = .outside := by decide

end Canteen.Tests.RestrictiveCovenants
