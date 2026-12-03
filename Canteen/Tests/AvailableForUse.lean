import Canteen.ITA.S13.AvailableForUse

/-!
# Tests: available-for-use rules, 13(26) to (32)

Constructed examples. Day 0 is January 1, 2025; calendar taxation years.
-/

namespace Canteen.Tests.AvailableForUse

open Canteen Canteen.ITA Canteen.ITA.AvailableForUse

def cal : List Year := [⟨0, 364⟩, ⟨365, 729⟩, ⟨730, 1094⟩, ⟨1095, 1460⟩]

-- 13(27)(b): equipment bought on day 100 of 2025 and not yet used: available on January 1, 2027.
example : rollingStart cal 100 = some 730 := by decide
example : ({ acquired := 100 } : Property).availableForUse cal = some 730 := by decide
-- (a), (d): first used on day 200, or delivered and capable on day 150 before that.
example : ({ acquired := 100, firstUsed := some 200 } : Property).availableForUse cal = some 200 := by decide
example : ({ acquired := 100, firstUsed := some 200, deliveredCapable := some 150 } : Property).availableForUse cal = some 150 := by decide
-- (c): sold on day 400 before ever being used.
example : ({ acquired := 100, disposed := some 400 } : Property).availableForUse cal = some 400 := by decide
-- (30): bought from the owner's other company, which had used it: available on acquisition.
example : ({ acquired := 100, nonArmsLengthAvailable := true } : Property).availableForUse cal = some 100 := by decide
-- (31): bought on day 400 (2026) from a related person who had bought it on day 100 (2025): the rolling start is 2027,
-- not 2028.
example : ({ acquired := 400, transferorAcquired := some 100 } : Property).availableForUse cal = some 730 := by decide
example : ({ acquired := 400 } : Property).availableForUse cal = some 1095 := by decide

-- 13(28)(b): a building finished on day 500 and occupied on day 600: available on day 500.
example : ({ acquired := 100, building := true, constructionComplete := some 500, firstUsed := some 600 } : Property).availableForUse cal = some 500 := by
  decide

-- 13(26): $1,000,000 of cost available on January 1, 2027: none in the 2026 undepreciated capital cost; all in 2027.
example : uccAddition 100000000 (some 730) 729 = 0 ∧ uccAddition 100000000 (some 730) 1094 = 100000000 := by decide

-- 13(29): a project whose eligible unavailable cost is $500, $800, $800 and $1,200 at successive year ends: $500, $300,
-- nothing, then $400 made available.
example : projectSchedule 0 [50000, 80000, 80000, 120000] = [50000, 30000, 0, 40000] := by decide

-- 13(32): $50,000 of rent paid to a related lessor before the property would have been available, $10,000 of sublease
-- rent received: $40,000 of Class 13 cost.
example : leaseCost 5000000 1000000 = 4000000 := by decide

end Canteen.Tests.AvailableForUse
