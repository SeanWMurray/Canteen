import Canteen.ITA.S165.Objections

/-!
# Tests: 165, 225.1

Constructed examples.
-/

namespace Canteen.Tests.Objections

open Canteen Canteen.ITA Canteen.ITA.Reassessment Canteen.ITA.Objections

-- 165(1): a corporation assessed on March 3, 2026: object by June 1, 2026; a sole proprietor with a June 15, 2025
-- filing-due date: June 15, 2026.
example : objectionDue false ⟨2025, 6, 30⟩ ⟨2026, 3, 3⟩ = ⟨2026, 6, 1⟩ := by decide
example : objectionDue true ⟨2025, 6, 15⟩ ⟨2026, 3, 3⟩ = ⟨2026, 6, 15⟩ := by decide

-- (1.11), (1.12): an issue described with $2,000,000 of relief and reasons: complies; without relief, supplied 45 days
-- after a request: complies; after 70 days: not.
def issue : Issue := { relief := some 2000000_00 }
example : issue.complies = true := by decide
example : ({ relief := none, suppliedAfter := some 45 } : Issue).complies = true := by decide
example : ({ relief := none, suppliedAfter := some 70 } : Issue).complies = false := by decide
-- (1.13), (1.14): objecting to the reassessment: up to $2,000,000; an issue first raised in the reassessment: all.
example : furtherRelief true issue false 3000000_00 = 2000000_00 ∧ furtherRelief true issue true 3000000_00 = 3000000_00 := by decide
example : furtherRelief true { relief := none } false 3000000_00 = 0 ∧ furtherRelief false { relief := none } false 3000000_00 = 3000000_00 := by decide
-- (1.2): an assessment under 220(3.1) after a waiver of penalties: no objection.
example : objectable true = false := by decide
-- (1.15): a partnership determination: the designated member only.
example : partnershipObjector true false = true ∧ partnershipObjector false false = false := by decide

-- 225.1(8): $8 million of its own taxable capital and $4 million of a related corporation's: large.
example : largeCorporation false 8000000_00 [4000000_00] = true ∧ largeCorporation false 8000000_00 [] = false := by decide

-- (1), (2): assessed March 3, 2026; objection filed and confirmed on October 1, 2026: no collection until after
-- December 30, 2026.
example : mayCollect .ordinary ⟨2026, 3, 3⟩ ⟨2026, 5, 1⟩ .none = false := by decide
example : mayCollect .ordinary ⟨2026, 3, 3⟩ ⟨2026, 7, 1⟩ .none = true := by decide
example : mayCollect .ordinary ⟨2026, 3, 3⟩ ⟨2026, 12, 1⟩ (.objection (some ⟨2026, 10, 1⟩)) = false := by decide
example : mayCollect .ordinary ⟨2026, 3, 3⟩ ⟨2027, 1, 5⟩ (.objection (some ⟨2026, 10, 1⟩)) = true := by decide
-- (3): under appeal: not until the decision.
example : mayCollect .ordinary ⟨2026, 3, 3⟩ ⟨2027, 1, 5⟩ (.appeal none) = false := by decide
-- (6): unremitted source deductions: at once.
example : mayCollect .excluded ⟨2026, 3, 3⟩ ⟨2026, 3, 4⟩ (.appeal none) = true := by decide
-- (1.1)(b): a 188.1 penalty: a year.
example : commencement .charity ⟨2026, 3, 3⟩ = ⟨2027, 3, 3⟩ := by decide

-- (7): a large corporation assessed $5,000,000, all in dispute: $2,500,000 collectible at once and after 90 days.
example : largeCollectible 5000000_00 5000000_00 ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = 2500000_00 := by decide
example : largeCollectible 5000000_00 3000000_00 ⟨2026, 3, 3⟩ ⟨2026, 9, 1⟩ = 3500000_00 := by decide

example : (explain true 5000000_00 5000000_00 ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩).conclusion = true := by decide

end Canteen.Tests.Objections
