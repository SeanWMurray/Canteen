import Canteen.ITA.S150_1.ElectronicFiling

/-!
# Tests: 150.1, 160.5

Constructed examples.
-/

namespace Canteen.Tests.ElectronicFiling

open Canteen Canteen.ITA Canteen.ITA.ElectronicFiling

-- 150.1(2.2), (2.3): an accounting firm preparing 40 corporate returns (8 on paper) and 120 personal returns (5 on
-- paper): 3 corporate failures, $300; the personal paper returns are within the five allowed.
def firm : List Prepared := [⟨.corporation, 40, 8⟩, ⟨.individual, 120, 5⟩]
example : taxPreparer false firm = true := by decide
example : paperFailures false firm ⟨.corporation, 40, 8⟩ = 3 ∧ paperFailures false firm ⟨.individual, 120, 5⟩ = 0 := by
  decide
example : preparerPenalty false firm = 300_00 := by decide
-- 12 personal returns on paper: 7 failures at $25.
example : preparerPenalty false [⟨.individual, 30, 12⟩] = 175_00 := by decide
-- A bookkeeper preparing four corporate returns: not a tax preparer; an employee: never.
example : taxPreparer false [⟨.corporation, 4, 4⟩] = false ∧ taxPreparer true firm = false := by decide

-- (2.1), 162(7.2): a prescribed corporation filing on paper: $1,000.
example : corporationPenalty true true = 1000_00 ∧ corporationPenalty false true = 0 := by decide

-- (3): acknowledged on 2026-06-29: filed then; (4.1): a sole proprietor's notice available 2026-07-20.
example : filedOn ⟨2026, 6, 29⟩ = ⟨2026, 6, 29⟩ := by decide
example : noticeReceived true true ⟨2026, 7, 20⟩ = some ⟨2026, 7, 20⟩ ∧ noticeReceived true false ⟨2026, 7, 20⟩ = none := by
  decide

-- 160.5: a $45,000 instalment must be paid electronically; $8,000 need not; a payer with no internet access: not.
example : mustPayElectronically 45000_00 false = true ∧ mustPayElectronically 8000_00 false = false := by decide
example : mustPayElectronically 45000_00 true = false := by decide

example : (explain false firm).conclusion = true := by decide

end Canteen.Tests.ElectronicFiling
