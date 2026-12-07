import Canteen.ITA.S230.BooksAndRecords

/-!
# Tests: 230(1), (2.1) to (8), 231.1(1), (3), 231.2, 231.6, 231.7

Constructed examples.
-/

namespace Canteen.Tests.BooksAndRecords

open Canteen Canteen.ITA Canteen.ITA.BooksAndRecords

-- 230(1): a sole proprietor keeps records; an employer withholding source deductions does too; records kept in a US
-- cloud without designation: not in the right place.
example : mustKeep true false = true ∧ mustKeep false true = true ∧ placeOk false false = false := by decide

-- 230(4)(b): records for a December 31, 2024 year: until December 31, 2030.
def r2024 : Retention := { lastYearEnd := ⟨2024, 12, 31⟩ }
example : r2024.until = ⟨2030, 12, 31⟩ := by decide
-- (5): the 2024 return filed late on March 1, 2027: until March 1, 2033.
example : ({ r2024 with lateFiled := some ⟨2027, 3, 1⟩ } : Retention).until = ⟨2033, 3, 1⟩ := by decide
-- (6): an appeal finally disposed of on June 30, 2034: until then.
example : ({ r2024 with disputeEnds := some ⟨2034, 6, 30⟩ } : Retention).until = ⟨2034, 6, 30⟩ := by decide
-- (4)(a): a corporation's minute book, kept until two years after dissolution (Regulation 5800): the prescribed date.
example : ({ r2024 with prescribed := some ⟨2040, 5, 1⟩ } : Retention).until = ⟨2040, 5, 1⟩ := by decide
-- (7): a demand to keep them to 2032.
example : ({ r2024 with demand := some ⟨2032, 12, 31⟩ } : Retention).until = ⟨2032, 12, 31⟩ := by decide
-- (8): shredding in 2029: only with permission; in 2031: allowed.
example : r2024.mayDispose ⟨2029, 1, 1⟩ false = false ∧ r2024.mayDispose ⟨2029, 1, 1⟩ true = true := by decide
example : r2024.mayDispose ⟨2031, 1, 1⟩ false = true := by decide
-- (4.1), (4.2): electronic records must stay readable unless exempted.
example : readableRequired true false = true ∧ readableRequired true true = false := by decide

-- 231.1(1)(c): an auditor may enter a warehouse; a home office only with consent or a warrant.
example : mayEnter true false false false = true ∧ mayEnter true true false false = false := by decide
example : mayEnter true true false true = true := by decide
-- (3): a warrant needs refusal (actual or expected).
example : warrantAvailable true true true = true ∧ warrantAvailable true true false = false := by decide

-- 231.2(2), (3): a requirement on a payment processor for unnamed merchants needs authorization; an ascertainable
-- group being verified: available.
example : requirementValid .registeredMail true false = false ∧ requirementValid .registeredMail true true = true := by decide
example : requirementValid .other false false = false ∧ authorizationAvailable true true = true := by decide

-- 231.6(2), (3): a Canadian parent asked for its Irish subsidiary's ledgers with 90 days: valid; 60 days: not.
example : subject true false = true ∧ subject false false = false := by decide
example : noticeValid .personal 90 true true = true ∧ noticeValid .personal 60 true true = false := by decide
-- (4): review sought 85 days after the notice: timely; 95 days: not.
example : reviewTimely ⟨2025, 1, 10⟩ ⟨2025, 4, 5⟩ = true ∧ reviewTimely ⟨2025, 1, 10⟩ ⟨2025, 4, 15⟩ = false := by decide
-- (6): the documents being held by a related non-resident it does not control is not unreasonableness.
example : unreasonable [.heldByRelatedNonResident] = false ∧ unreasonable [.other] = true := by decide
-- (7): a review from April 5 to October 2, 2025 (180 days) extends a December 31, 2026 reassessment deadline.
example : reviewDays ⟨2025, 4, 5⟩ ⟨2025, 10, 2⟩ = 180 := by decide
example : extended ⟨2026, 12, 31⟩ ⟨2025, 4, 5⟩ ⟨2025, 10, 2⟩ = ⟨2027, 6, 29⟩ := by decide
-- (8): no substantial compliance, the notice confirmed: the documents are barred on motion; set aside: not.
example : evidenceBarred false (some .confirmed) true = true ∧ evidenceBarred false none true = true := by decide
example : evidenceBarred true none true = false ∧ evidenceBarred false (some .setAside) true = false := by decide

-- 231.7(1): an ignored requirement for non-privileged records: an order; privileged: none.
example : complianceOrder true false false = true ∧ complianceOrder true false true = false := by decide
-- (2): served March 1, heard March 7: five clear days; March 6: not.
example : hearingTimely ⟨2025, 3, 1⟩ ⟨2025, 3, 7⟩ = true ∧ hearingTimely ⟨2025, 3, 1⟩ ⟨2025, 3, 6⟩ = false := by decide
-- (5): an appeal alone does not stay it.
example : stayed true false = false := by decide

example : (explain r2024).conclusion = true := by decide

end Canteen.Tests.BooksAndRecords
