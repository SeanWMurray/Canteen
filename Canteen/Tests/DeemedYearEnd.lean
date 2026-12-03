import Canteen.ITA.S249.DeemedYearEnd

/-!
# Tests: deemed year-ends and short years, 249(3.1), (4), 256(9), 125(5)(b), ITR 1100(3)

Constructed examples. Day 0 is January 1, 2025; a calendar year ends on day 364.
-/

namespace Canteen.Tests.DeemedYearEnd

open Canteen Canteen.ITA Canteen.ITA.DeemedYearEnd

-- 249(4)(a): control acquired on day 500 (May 16, 2026): the year to December 31, 2025, a stub year to May 15, 2026, and
-- a new year from May 16 to the new year-end chosen.
example : years ⟨0, 364⟩ 500 800 (.lossRestriction false) false = [⟨0, 364⟩, ⟨365, 499⟩, ⟨500, 800⟩] := by decide
-- Electing makes no difference: the previous year ended long before.
example : years ⟨0, 364⟩ 500 800 (.lossRestriction false) true = years ⟨0, 364⟩ 500 800 (.lossRestriction false) false := by decide
-- 249(4)(b): control acquired on January 4, 2026: with the election the 2025 year runs to January 3, and no stub.
example : years ⟨0, 364⟩ 368 700 (.lossRestriction false) true = [⟨0, 367⟩, ⟨368, 700⟩] := by decide
-- Without it, a three-day stub.
example : (years ⟨0, 364⟩ 368 700 (.lossRestriction false) false).getD 1 default = ⟨365, 367⟩ ∧ (Year.mk 365 367).days = 3 := by decide
-- Another acquisition of control in those seven days: no election.
example : (years ⟨0, 364⟩ 368 700 (.lossRestriction true) true).length = 3 := by decide
-- 249(3.1): ceasing to be a CCPC on going public on January 6: the same election.
example : years ⟨0, 364⟩ 370 700 (.ccpcChange false) true = [⟨0, 369⟩, ⟨370, 700⟩] := by decide

-- 256(9): control acquired at 3:00 p.m. is deemed acquired at midnight; with the election, at 3:00 p.m.; for CCPC
-- status, at 3:00 p.m.
example : controlTime 900 false = 0 ∧ controlTime 900 true = 900 ∧ controlTime 900 false true = 900 := by decide

-- 125(5)(b): a 135-day stub: the $500,000 business limit becomes $184,931.50; a 360-day year keeps it all.
example : businessLimit 50000000 135 = 18493150 ∧ businessLimit 50000000 360 = 50000000 := by decide
-- ITR 1100(3): $73,000 of capital cost allowance in a 135-day year: $27,000.
example : cca 7300000 135 true = 2700000 := by decide

end Canteen.Tests.DeemedYearEnd
