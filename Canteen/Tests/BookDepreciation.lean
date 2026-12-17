import Canteen.ITA.Reg5900.BookDepreciation

/-!
# Tests: electing book depreciation in a treaty affiliate's earnings (Regulations 5907(2.1) to (2.4), (2.6))

Constructed examples.
-/

namespace Canteen.Tests.BookDepreciation

open Canteen Canteen.ITA Canteen.ITA.BookDepreciation

-- A UK manufacturing affiliate: $5,000,000 of adjusted earnings for 2026 after deducting $900,000 of UK capital
-- allowances on its plant; its statutory accounts depreciate the plant by $400,000. Electing adds back $500,000.
def year : AffiliateEarnings.Year := { amount := 500000000 }
def plant : Property := { current := ⟨90000000, 40000000⟩ }
example : earnings year [plant] = 550000000 := by decide
-- A building where the accounts depreciate more ($300,000) than the earnings computation ($100,000): $200,000 less.
def building : Property := { current := ⟨10000000, 30000000⟩ }
example : earnings year [plant, building] = 530000000 := by decide

-- The plant is sold in 2028 after $500,000 (2026) and $300,000 (2027) were added back; 2028's own deductions agree.
def sold : Property := { current := ⟨0, 0⟩, earlier := [⟨90000000, 40000000⟩, ⟨60000000, 30000000⟩], disposed := true }
example : sold.adjustment false = -80000000 := by decide
example : sold.earlierNet + sold.adjustment false = 0 := by decide

-- A late election in 2028 for a plant held since 2026: the 2026 and 2027 adjustments are caught up as well.
def lateHeld : Property := { current := ⟨50000000, 20000000⟩, earlier := [⟨90000000, 40000000⟩, ⟨60000000, 30000000⟩] }
example : lateHeld.adjustment true = 110000000 := by decide

-- An amalgamated successor and a section 85 transferee are deemed to have elected; an arm's length buyer is not.
example : Successor.amalgamated.deemedElected = true ∧ Successor.section85Transferee.deemedElected = true := by decide
example : Successor.armsLength.deemedElected = false := by decide
-- (2.6): the deadline is the earliest filing-due date for the following year, June 30, 2028.
example : deadline ⟨2028, 6, 30⟩ = ⟨2028, 6, 30⟩ := by decide

#guard (explain year [plant] false).conclusion
#guard !(explain year [] false).conclusion
