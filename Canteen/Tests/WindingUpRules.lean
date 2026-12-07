import Canteen.ITA.S88.WindingUpRules

/-!
# Tests: 88(1.3), (1.5) to (1.9)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.WindingUpRules

open Canteen Canteen.ITA Canteen.ITA.WindingUpRules

-- (1.3): a subsidiary's first loss year ended 2020-12-31; its parent, formed on 2024-03-01 with a December year-end,
-- is deemed to exist from 2020-12-30 with year-ends each December 31, so the subsidiary's 2020 losses keep their age.
example : deemedStart ⟨2020, 12, 31⟩ ⟨2024, 3, 1⟩ = ⟨2020, 12, 30⟩ := by decide
example : deemedYearEnds ⟨2020, 12, 30⟩ ⟨2024, 3, 1⟩ ⟨2024, 12, 31⟩
    = [⟨2020, 12, 31⟩, ⟨2021, 12, 31⟩, ⟨2022, 12, 31⟩, ⟨2023, 12, 31⟩] := by decide
-- A parent formed before: its own date.
example : deemedStart ⟨2020, 12, 31⟩ ⟨2019, 3, 1⟩ = ⟨2019, 3, 1⟩ := by decide

-- (1.5): the subsidiary's CEE and CDE pools continue in the parent.
example : inheritedPools [400000_00, 250000_00] = [400000_00, 250000_00] := by decide

-- (1.6): a cash-method hog farm with a $90,000 28(1)(c) inventory amount distributes 60% of its purchased inventory
-- (worth $80,000): $54,000, plus a $10,000 designation: $64,000; a $50,000 designation is capped at the value.
example : inventoryCost 90000_00 60000_00 100000_00 80000_00 10000_00 = 64000_00 := by decide
example : inventoryCost 90000_00 60000_00 100000_00 80000_00 50000_00 = 80000_00 := by decide

-- (1.7): a parent that once controlled the vendor of the bumped property: never at arm's length; one whose only link
-- was a company it bought from strangers: as otherwise.
example : armsLengthForBump true false true = false ∧ armsLengthForBump true true true = true := by decide

-- (1.8), (1.9): a designation filed with a 2020-06-30 due date, amended in 2029 after reasonable efforts: allowed; in
-- 2031: too late.
example : amendmentAllowed ⟨2020, 6, 30⟩ ⟨2029, 5, 1⟩ true true = true := by decide
example : amendmentAllowed ⟨2020, 6, 30⟩ ⟨2031, 5, 1⟩ true true = false := by decide
example : designation 3000000_00 2400000_00 true = 2400000_00 := by decide

example : (explain ⟨2020, 6, 30⟩ ⟨2029, 5, 1⟩ true true).conclusion = true := by decide

end Canteen.Tests.WindingUpRules
