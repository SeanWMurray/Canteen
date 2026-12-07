import Canteen.ITA.S150.ReturnFiling

/-!
# Tests: 150(1) to (3), (5)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.ReturnFiling

open Canteen Canteen.ITA Canteen.ITA.ReturnFiling

-- 150(1)(a): a Canadian corporation with a December 31, 2025 year-end: June 30, 2026; an August 31 year-end: February
-- 28. A US corporation selling Canadian real estate files; a registered charity corporation does not.
example : dueDate (.corporation ⟨2025, 12, 31⟩) = ⟨2026, 6, 30⟩ := by decide
example : dueDate (.corporation ⟨2025, 8, 31⟩) = ⟨2026, 2, 28⟩ := by decide
example : ({ gainOrTcp := true } : Corporation).mustFile = true := by decide
example : ({ resident := true, registeredCharity := true } : Corporation).mustFile = false := by decide
-- (5): a non-resident's sale of excluded property owing nothing: excluded.
example : excludedDisposition true true true true = true ∧ excludedDisposition true false true true = false := by decide

-- (c): a trust with a December year-end: March 31.
example : dueDate (.trust ⟨2025, 12, 31⟩) = ⟨2026, 3, 31⟩ := by decide

-- (d): an employee: April 30; a sole proprietor, or the spouse of one: June 15.
example : dueDate (.individual 2025 false false none none) = ⟨2026, 4, 30⟩ := by decide
example : dueDate (.individual 2025 true false none none) = ⟨2026, 6, 15⟩ := by decide
example : dueDate (.individual 2025 false true none none) = ⟨2026, 6, 15⟩ := by decide
-- (b): a proprietor dying on 2026-03-01 (after October 2025, before the due date): September 1, 2026; dying on
-- 2025-12-01: June 15 still (later than June 1); an employee dying then: June 1; dying in September 2025: April 30.
example : dueDate (.individual 2025 true false (some ⟨2026, 3, 1⟩) none) = ⟨2026, 9, 1⟩ := by decide
example : dueDate (.individual 2025 true false (some ⟨2025, 12, 1⟩) none) = ⟨2026, 6, 15⟩ := by decide
example : dueDate (.individual 2025 false false (some ⟨2025, 12, 1⟩) none) = ⟨2026, 6, 1⟩ := by decide
example : dueDate (.individual 2025 false false (some ⟨2025, 9, 1⟩) none) = ⟨2026, 4, 30⟩ := by decide
-- (d)(iii): the surviving spouse of someone dying on 2026-02-10: August 10, 2026.
example : dueDate (.individual 2025 false false none (some ⟨2026, 2, 10⟩)) = ⟨2026, 8, 10⟩ := by decide

-- (1.1): an individual with no tax, gains or HBP balance need not file.
example : individualMustFile false false false = false ∧ individualMustFile false true false = true := by decide

-- (1.2): a family trust holding a $900,000 rental property files even with no income; one with $40,000: no.
example : trustMustFile true true (valueExceptions 400 900000_00 true false) false = true := by decide
example : trustMustFile true true (valueExceptions 400 40000_00 false false) false = false := by decide
-- A trust of related individuals holding a $200,000 GIC: (b.1).
example : valueExceptions 400 200000_00 true true = [.smallFamilyTrust] := by decide
-- (1.3), (1.31): a nominee corporation holding a building for its parent: files; for a partnership whose members file
-- the partnership return: not.
example : bareTrustFiles true [] = true ∧ bareTrustFiles true [.partnershipFiling] = false := by decide

-- (3): a receiver of a corporation that has not filed.
example : representativeFiles true true = true := by decide

example : (explain (.corporation ⟨2025, 12, 31⟩)).conclusion = true := by decide

end Canteen.Tests.ReturnFiling
