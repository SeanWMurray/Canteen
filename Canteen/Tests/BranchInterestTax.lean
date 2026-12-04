import Canteen.ITA.S218_2.BranchInterestTax

/-!
# Tests: the branch interest tax

Constructed examples.
-/

namespace Canteen.Tests.BranchInterestTax

open Canteen Canteen.ITA Canteen.ITA.BranchInterestTax

-- $50,000,000 of interest deducted under 20.2, $42,000,000 of it to depositors and lenders: 15% of $8,000,000 is
-- $1,200,000, taxed at 25%: $300,000.
def branch : Bank := { interest20_2 := 50000000_00, externalInterest := 42000000_00 }
example : branch.taxableInterestExpense = 1200000_00 ∧ branch.tax = 300000_00 := by decide
-- A treaty setting 5% for related-party interest: $60,000.
example : { branch with treaty := some { noSimilarTax := false, relatedInterestRate := some 500 } }.tax = 60000_00 := by
  decide
-- A treaty setting a 10% rate for this Part, which takes priority: $120,000.
example : { branch with treaty := some { noSimilarTax := false, partRate := some 1000, relatedInterestRate := some 500 } }.tax
    = 120000_00 := by decide
-- (3): the bank's home country imposes nothing similar: nil.
example : { branch with treaty := some { noSimilarTax := true } }.tax = 0 := by decide
-- All interest on outside liabilities: nil.
example : { branch with externalInterest := 50000000_00 }.tax = 0 := by decide

example : (explain branch).conclusion = true := by decide

end Canteen.Tests.BranchInterestTax
