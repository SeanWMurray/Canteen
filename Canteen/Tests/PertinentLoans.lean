import Canteen.ITA.S17.PertinentLoans

/-!
# Tests: deemed interest on a pertinent loan or indebtedness, 17.1 and Regulation 4301(b.1)

Constructed examples.
-/

namespace Canteen.Tests.PertinentLoans

open Canteen Canteen.ITA Canteen.ITA.PertinentLoans

-- 4301(b.1): Treasury bill auctions averaging 2.734% and 2.751%: a mean of 2.7425% rounds to 2.74%, plus 4%: 6.74%.
example : rateBp [2734, 2751] = 674 := by decide

-- Canco lends $10,000,000 interest-free to its US parent's European subsidiary for the whole of 2026 and elects under
-- 212.3(11): it includes interest at 6.74%, $674,000.
def year : Period := { start := ⟨2026, 1, 1⟩, days := 365, balance := 10000000_00, rateBp := 674 }
def loan : Facts := { periods := [year] }
example : loan.prescribedInterest = 674000_00 ∧ loan.inclusion = 674000_00 := by decide
-- Charging 3% ($300,000), it includes $374,000 more.
example : ({ loan with interestIncluded := 300000_00 } : Facts).inclusion = 374000_00 := by decide
-- (ii): Canco borrowed $10,000,000 at 8% from its bank to fund the loan: the $800,000 is greater.
example : ({ loan with funding := [⟨800000_00, 10000⟩] } : Facts).inclusion = 800000_00 := by decide
-- Funding only half: $400,000 is less than the prescribed interest.
example : ({ loan with funding := [⟨800000_00, 5000⟩] } : Facts).a = 674000_00 := by decide

-- (2): the parent acquired control on January 1: the first 181 days are excluded; 184 days remain.
def acquired : Facts := { loan with controlAcquired := some ⟨2026, 1, 1⟩ }
example : acquired.counted year = 184 := by decide
example : acquired.inclusion = 339769_86 := by decide
-- Not for a 15(2.11) pertinent loan.
example : ({ acquired with under212_3 := false } : Facts).counted year = 365 := by decide

-- (3): a treaty would reduce the inclusion: not pertinent, and section 17 applies instead.
example : ({ loan with treatyReduces := true } : Facts).inclusion = 0 ∧
    ({ loan with treatyReduces := true } : Facts).section17Applies = true ∧ loan.section17Applies = false := by decide

example : (explain loan).conclusion = true := by decide

end Canteen.Tests.PertinentLoans
