import Canteen.ITA.S56.IndirectBenefits

/-!
# Tests: indirect payments and conferred benefits (56(2), 246)

Constructed examples.
-/

namespace Canteen.Tests.IndirectBenefits

open Canteen Canteen.ITA Canteen.ITA.IndirectBenefits

-- 56(2): a consultant has a client pay its $20,000 fee to the consultant's daughter: included in the consultant's income.
def fee : Payment := { description := "the fee paid to the daughter", amount := 2000000, directed := .fact true, benefit := .fact true, wouldBeIncome := 2000000 }
example : fee.inclusion = 2000000 := by decide
-- A CPP pension assignment to a spouse: not reached.
example : ({ fee with pensionAssignment := true } : Payment).inclusion = 0 := by decide
-- A gift by the client of its own accord, not at the consultant's direction: nothing (a judgment call).
example : ({ fee with directed := .judged "J-56" false } : Payment).inclusion = 0 := by decide
#guard (explain { fee with directed := .judged "J-56" false }).reliesOn == ["J-56"]
-- Would not be income if paid to the consultant (a gift): nothing.
example : ({ fee with wouldBeIncome := 0 } : Payment).inclusion = 0 := by decide

-- 246(1): a supplier lets a customer use a cottage worth $3,000 a year rent-free, not otherwise included: $3,000.
def cottage : Benefit := { description := "the cottage", amount := 300000, wouldBeIncome := 300000 }
example : cottage.inclusion = 300000 := by decide
-- $1,000 of it already included elsewhere: $2,000.
example : ({ cottage with otherwiseIncluded := 100000 } : Benefit).inclusion = 200000 := by decide
-- (1)(b): a non-resident: a Part XIII payment instead.
example : ({ cottage with nonResident := true } : Benefit).partXIIIPayment = 300000 ∧ ({ cottage with nonResident := true } : Benefit).inclusion = 0 := by decide
-- (2): a bona fide arm's length bargain: no benefit.
example : ({ cottage with armsLengthBonaFide := true } : Benefit).inclusion = 0 := by decide

end Canteen.Tests.IndirectBenefits
