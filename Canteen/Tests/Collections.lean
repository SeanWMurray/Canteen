import Canteen.ITA.S222.Collections

/-!
# Tests: 222, 224

Constructed examples.
-/

namespace Canteen.Tests.Collections

open Canteen Canteen.ITA Canteen.ITA.Collections

set_option maxRecDepth 8000

-- 222(4): a reassessment sent June 1, 2015: the period begins August 30, 2015 and ends August 30, 2025.
def begins : Date := start (some ⟨2015, 6, 1⟩)
example : begins = ⟨2015, 8, 30⟩ ∧ start none = ⟨2004, 3, 4⟩ := by decide
example : periodEnd begins [] = ⟨2025, 8, 30⟩ := by decide
-- (5)(a), (6)(c): a payment on January 15, 2020 restarts it to January 15, 2030; a phone call admitting the debt does
-- not.
example : periodEnd begins [(⟨2020, 1, 15⟩, .payment false)] = ⟨2030, 1, 15⟩ := by decide
example : periodEnd begins [(⟨2020, 1, 15⟩, .oral)] = ⟨2025, 8, 30⟩ := by decide
-- A dishonoured cheque restarts it too; a garnishment (an action) in 2024 then restarts it again.
example : periodEnd begins [(⟨2020, 1, 15⟩, .payment true), (⟨2024, 3, 1⟩, .action)] = ⟨2034, 3, 1⟩ := by decide
-- A letter acknowledging the debt after the period ended: too late.
example : periodEnd begins [(⟨2026, 1, 1⟩, .writtenAcknowledgement)] = ⟨2025, 8, 30⟩ := by decide
-- (8): 100 days of CCAA stay: the end moves to December 8, 2025, and a 160 assessment of the shareholder on November 1,
-- 2025 restarts it.
example : periodEnd begins [] 100 = ⟨2025, 12, 8⟩ := by decide
example : periodEnd begins [(⟨2025, 11, 1⟩, .derivativeAssessment)] 100 = ⟨2036, 2, 9⟩ := by decide
-- (3): an action on September 1, 2025 without restarts: barred.
example : mayCommence begins [] 0 ⟨2025, 9, 1⟩ = false ∧ mayCommence begins [] 0 ⟨2025, 8, 30⟩ = true := by decide

-- 224(1): a customer's invoice payable in 10 months: garnishable; in 14 months: not yet.
example : garnishable ⟨2026, 3, 1⟩ ⟨2025, 5, 1⟩ = true ∧ garnishable ⟨2026, 7, 1⟩ ⟨2025, 5, 1⟩ = false := by decide
-- (1.1): a bank's draw on a secured line within 90 days: redirected; an unsecured one: not; a corporation's loan to
-- its controlling shareholder: redirected.
example : advanceGarnishable (.institution true) ⟨2025, 5, 1⟩ ⟨2025, 7, 1⟩ = true := by decide
example : advanceGarnishable (.institution false) ⟨2025, 5, 1⟩ ⟨2025, 7, 1⟩ = false := by decide
example : advanceGarnishable (.other false true) ⟨2025, 5, 1⟩ ⟨2025, 7, 1⟩ = true := by decide
example : advanceGarnishable (.institution true) ⟨2025, 5, 1⟩ ⟨2025, 9, 1⟩ = false := by decide
-- (3): rent of $3,000 a month, $1,000 stipulated, on a $2,500 debt: $1,000, $1,000, $500, then nothing.
example : periodic 2500_00 1000_00 [3000_00, 3000_00, 3000_00, 3000_00] = [1000_00, 1000_00, 500_00, 0] := by decide

-- 224(1.2): a receiver collecting a $500,000 receivable of a company owing $120,000 of unremitted source deductions:
-- $120,000 to the Crown ahead of the bank, $380,000 to the bank; under a BIA stay: all to the bank.
example : superPriority 500000_00 120000_00 false = (120000_00, 380000_00) := by decide
example : superPriority 500000_00 120000_00 true = (0, 500000_00) := by decide

-- 224(4), (4.1): a customer that ignored a $40,000 requirement owes $40,000; a bank that advanced $25,000 despite a
-- $40,000 requirement owes $25,000.
example : failureLiability false 40000_00 0 = 40000_00 ∧ failureLiability true 40000_00 25000_00 = 25000_00 := by decide
-- (2): a $40,000 receivable, $30,000 paid to the Receiver General: $10,000 still owed to the debtor.
example : remainingOwed 40000_00 30000_00 = 10000_00 := by decide
-- (5), (6): left with an adult clerk at the store: served.
example : validService true false = true ∧ validService false false = false := by decide

example : (explain begins [] 0 ⟨2025, 8, 30⟩).conclusion = true := by decide

end Canteen.Tests.Collections
