import Canteen.ITA.S152.Reassessment

/-!
# Tests: 152(3.1) to (6.3)

Constructed examples.
-/

namespace Canteen.Tests.Reassessment

open Canteen Canteen.ITA Canteen.ITA.Reassessment

-- 152(3.1): a CCPC first assessed on June 10, 2022: its period ends June 10, 2025; a public corporation's, June 10,
-- 2026; a mutual fund trust's too.
example : fourYear false true true = false ∧ fourYear false true false = true ∧ fourYear true false false = true := by decide
example : normalEnd false ⟨2022, 6, 10⟩ = ⟨2025, 6, 10⟩ ∧ normalEnd true ⟨2022, 6, 10⟩ = ⟨2026, 6, 10⟩ := by decide

-- (4): reassessing the CCPC on May 1, 2025: allowed; on September 1, 2025 with no ground: barred.
example : allowed false ⟨2022, 6, 10⟩ ⟨2025, 5, 1⟩ none false = true := by decide
example : allowed false ⟨2022, 6, 10⟩ ⟨2025, 9, 1⟩ none false = false := by decide
-- (b)(iii): a transfer pricing reassessment of its management fees to its US parent on September 1, 2027: allowed
-- (to June 10, 2028); on a matter unrelated to the transaction ((4.01)): not.
example : allowed false ⟨2022, 6, 10⟩ ⟨2027, 9, 1⟩ (some .threeMore) true = true := by decide
example : allowed false ⟨2022, 6, 10⟩ ⟨2027, 9, 1⟩ (some .threeMore) false = false := by decide
example : allowed false ⟨2022, 6, 10⟩ ⟨2028, 7, 1⟩ (some .threeMore) true = false := by decide
-- (a)(i): gross negligence: at any time.
example : allowed false ⟨2022, 6, 10⟩ ⟨2035, 1, 1⟩ (some .misrepresentation) true = true := by decide
-- (4.1): a waiver revoked on March 1, 2026: until September 1, 2026; revoked August 31: February 28, 2027.
example : Ground.deadline false ⟨2025, 6, 10⟩ (.waiver (some ⟨2026, 3, 1⟩)) = some ⟨2026, 9, 1⟩ := by decide
example : addMonths ⟨2026, 8, 31⟩ 6 = ⟨2027, 2, 28⟩ := by decide
-- (b.3): an unreported sale of a rental building: open until three years after an amending form filed March 15, 2027.
example : Ground.deadline false ⟨2025, 6, 10⟩ (.unreportedRealProperty (some ⟨2027, 3, 15⟩)) = some ⟨2030, 3, 15⟩ := by decide
example : Ground.deadline false ⟨2025, 6, 10⟩ (.unreportedRealProperty none) = none := by decide
-- (b.5): a reportable transaction return filed late on April 1, 2026: a public corporation, to April 1, 2030.
example : Ground.deadline true ⟨2026, 6, 10⟩ (.lateDisclosure ⟨2026, 4, 1⟩) = some ⟨2030, 4, 1⟩ := by decide
-- (b.4), (b.9): six and ten more years.
example : Ground.deadline false ⟨2025, 6, 10⟩ .sixMore = some ⟨2031, 6, 10⟩ ∧ Ground.deadline false ⟨2025, 6, 10⟩ .tenMore = some ⟨2035, 6, 10⟩ := by decide
-- (d): Ontario reallocates; the Minister is advised on May 1, 2027 of a notice dated April 20, 2027: a year after July 19, 2027.
example : Ground.deadline false ⟨2025, 6, 10⟩ (.provincial ⟨2027, 5, 1⟩ ⟨2027, 4, 20⟩) = some ⟨2028, 7, 19⟩ := by decide

-- (4.3): a later year whose period ends June 10, 2027, appeals ending December 1, 2027: until December 1, 2028.
example : consequentialDeadline ⟨2027, 6, 10⟩ ⟨2027, 12, 1⟩ = ⟨2028, 12, 1⟩ := by decide
-- (4.31): one more year.
example : partIVDeadline ⟨2025, 6, 10⟩ = ⟨2026, 6, 10⟩ := by decide
-- (6): a 2026 loss carried back to 2023 by a form filed with the 2026 return by June 30, 2027.
example : carrybackRequired ⟨2027, 6, 15⟩ ⟨2027, 6, 30⟩ = true ∧ carrybackRequired ⟨2027, 8, 1⟩ ⟨2027, 6, 30⟩ = false := by decide
-- February 29.
example : addYears ⟨2024, 2, 29⟩ 3 = ⟨2027, 2, 28⟩ ∧ addYears ⟨2024, 2, 29⟩ 4 = ⟨2028, 2, 29⟩ := by decide

example : (explain false ⟨2022, 6, 10⟩ ⟨2025, 9, 1⟩ none).conclusion = false := by decide

end Canteen.Tests.Reassessment
