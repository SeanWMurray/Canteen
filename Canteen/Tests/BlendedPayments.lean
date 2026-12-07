import Canteen.ITA.S16.BlendedPayments

/-!
# Tests: 16

Constructed examples.
-/

namespace Canteen.Tests.BlendedPayments

open Canteen Canteen.ITA Canteen.ITA.BlendedPayments

-- 16(1): a vendor take-back mortgage's $24,000 annual payment, $9,000 reasonably interest: $9,000 interest and
-- $15,000 capital; an annuity payment: not split here.
example : ({ amount := 24000_00, interestPart := 9000_00 } : Payment).split = some (9000_00, 0, 15000_00) := by decide
example : ({ amount := 24000_00, interestPart := 9000_00, annuity := true } : Payment).split = none := by decide
-- A sale of a franchise for $100,000 a year, $20,000 of which is for royalty-like income.
example : ({ amount := 100000_00, interestPart := 0, otherIncomePart := 20000_00 } : Payment).split = some (0, 20000_00, 80000_00) := by decide

-- 16(3): a US municipal bond (non-resident issuer) with a $100,000 principal issued for $80,000, 2% stated and 6.5%
-- yield: a deep discount, and the first Canadian corporate holder includes $20,000.
def muni : Obligation := { issuer := .nonResidentNoBusiness, principal := 100000_00, issuePrice := 80000_00, yieldBp := 650, statedBp := 200 }
example : muni.deepDiscount = true ∧ discountIncluded muni true = 20000_00 ∧ discountIncluded muni false = 0 := by decide
-- 4% stated and 5% yield: within 4/3, not.
example : ({ muni with statedBp := 400, yieldBp := 500 } : Obligation).deepDiscount = false := by decide
-- A taxable Canadian corporation's bond: not.
example : ({ muni with issuer := .other } : Obligation).deepDiscount = false := by decide

-- 16(6): a real return bond's $3,000 inflation adjustment: interest to the holder, interest paid by the issuer; a
-- $1,000 deflation adjustment: deductible interest to the holder.
example : indexedInterest true false 3000_00 = (3000_00, 0) ∧ indexedInterest false false 3000_00 = (0, 3000_00) := by decide
example : indexedInterest true false (-1000_00) = (0, 1000_00) := by decide
-- (7): impaired with a reserve: nothing to the holder.
example : indexedInterest true true 3000_00 = (0, 0) := by decide

example : (explain muni).conclusion = true := by decide

end Canteen.Tests.BlendedPayments
