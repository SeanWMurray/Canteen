import Canteen.ITA.S236.CorporateReturns

/-!
# Tests: corporate returns under Parts I.3, IV.1 and VI, signing, and officers' liability (181.6, 187.5, 190.2,
# 236, 242)

Constructed examples.
-/

namespace Canteen.Tests.CorporateReturns

open Canteen Canteen.ITA Canteen.ITA.CorporateReturns

-- A bank with a October 31, 2026 year end owes Part VI tax: its return of capital is due April 30, 2027.
def bank : Liability := ⟨.partVI, true, false⟩
example : bank.mustFile = true := by decide
example : dueDate ⟨2026, 10, 31⟩ = ⟨2027, 4, 30⟩ := by decide
-- A smaller life insurer whose Part I surtax fully offsets its Part VI tax still files.
example : (Liability.mustFile ⟨.partVI, false, true⟩) = true := by decide
-- A Part I.3 corporation sheltered by 181.1(4): files; one with no Part I.3 tax at all: does not.
example : (Liability.mustFile ⟨.partI3, false, true⟩) = true := by decide
example : (Liability.mustFile ⟨.partI3, false, false⟩) = false := by decide
-- An issuer of taxable preferred shares that owes Part IV.1 tax files by its Part I filing-due date.
example : (Liability.mustFile ⟨.partIV1, true, false⟩) = true := by decide
example : dueDate ⟨2026, 12, 31⟩ = ⟨2027, 6, 30⟩ := by decide

-- Section 236: the controller signs with a board resolution; the outside bookkeeper without one cannot.
example : (Signer.other true).valid = true ∧ (Signer.other false).valid = false := by decide
-- Section 242: a director who approved false expense claims is a party even if the corporation is never charged;
-- an employee who is not an officer, director or agent is not caught by section 242.
example : (Role.party ⟨true, true⟩ false) = true := by decide
example : (Role.party ⟨false, true⟩) = false := by decide
-- A director who knew nothing of it is not a party.
example : (Role.party ⟨true, false⟩) = false := by decide

#guard (explain bank ⟨2026, 10, 31⟩).conclusion
#guard !(explain ⟨.partIV1, false, true⟩ ⟨2026, 12, 31⟩).conclusion
