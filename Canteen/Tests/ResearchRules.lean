import Canteen.ITA.S37.ResearchRules

/-!
# Tests: SR&ED, the rest of section 37

Constructed examples.
-/

namespace Canteen.Tests.ResearchRules

open Canteen Canteen.ITA Canteen.ITA.ResearchRules

-- (1.1): research for a related sister company's active business counts; through only a 251(5)(b) right, not.
example : relatedToBusiness false true false true = true ∧ relatedToBusiness false true true true = false := by decide
-- (1.2): equipment paid for on day 40, available for use on day 120: made on day 120.
example : madeOn 40 120 = 120 := by decide
-- (1.3): research on an offshore platform in the economic zone, in a Canadian business: in Canada.
example : inCanada .economicZone true = true ∧ inCanada .abroad true = false := by decide

-- (1.4), (1.5): $80,000 of qualifying salary abroad and $20,000 that is not solely supporting; $500,000 of Canadian
-- SR&ED salary: $50,000 counts as Canadian.
def abroad : ForeignSalary :=
  { salary := 80000_00, residentEmployee := true, directlyUndertaken := true, relatedToBusiness := true,
    solelySupportingCanadian := true }
def mixed : ForeignSalary := { abroad with salary := 20000_00, solelySupportingCanadian := false }
example : deemedCanadian [abroad, mixed] 500000_00 = 50000_00 := by decide
-- $2,000,000 of Canadian salary: the full $80,000.
example : deemedCanadian [abroad, mixed] 2000000_00 = 80000_00 := by decide

-- (2): $150,000 of current foreign SR&ED, $50,000 deemed Canadian, and $30,000 to an approved foreign university with
-- rights to the results: $130,000 deductible.
example : foreignDeduction 150000_00 50000_00 30000_00 true true = 130000_00 := by decide
example : foreignDeduction 150000_00 50000_00 30000_00 true false = 100000_00 := by decide

-- (4), (5)
example : deductible 75000_00 true = 0 ∧ deductible 75000_00 false = 75000_00 := by decide
example : giftClaim 10000_00 true = 0 := by decide

-- (11), (12): due on day 180; filed on day 500 (within 12 months): claimable; day 600: not; missing preparer
-- information: not.
example : claimable 400000_00 500 180 true true = 400000_00 ∧ claimable 400000_00 600 180 true true = 0 := by decide
example : claimable 400000_00 500 180 true false = 0 := by decide

-- (13): testing done for a parent that would be SR&ED in the parent's hands.
example : isResearch false true true = true ∧ isResearch false false true = false := by decide

example : (explain [abroad, mixed] 500000_00).conclusion = true := by decide

end Canteen.Tests.ResearchRules
