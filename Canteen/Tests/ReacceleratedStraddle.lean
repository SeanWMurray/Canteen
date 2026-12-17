import Canteen.ITA.S13.ReacceleratedStraddle

/-!
# Tests: straddle years and excluded expenditures for reaccelerated investment incentive property (Regulation
# 1100(2.011), (2.021))

Constructed examples.
-/

namespace Canteen.Tests.ReacceleratedStraddle

open Canteen Canteen.ITA Canteen.ITA.ReacceleratedIncentive Canteen.ITA.ReacceleratedStraddle

def equip (cost : Cents) : Property := { cost := cost, acquired := ⟨2029, 9, 1⟩ }

-- A corporation with a July 1, 2029 to June 30, 2030 year adds Class 8 equipment: $100,000 available for use in 2029
-- (A.1 = 1/2) and $300,000 in 2030 (A.1 nil). Blended: (1/2 × 100,000 + 0 × 300,000)/400,000 = 1/8, so A.1(B.1) is
-- $50,000 on the $400,000. UCC before: $1,000,000.
def y2030 : Straddle :=
  { cls := "8", first := 2029, ucc := 100000000, inFirst := [⟨equip 10000000, 0, 0, false⟩],
    inSecond := [⟨{ equip 30000000 with acquired := ⟨2030, 2, 1⟩ }, 0, 0, false⟩] }
example : y2030.applies = true := by decide
example : y2030.a1Year = (10000000, 80000000) := by decide
example : y2030.adjusted = 105000000 := by decide
-- Read at 2030 alone, the factor would be nil; at 2029 alone, 1/2 on all $400,000.
example : a1 y2030.whole = (0, 1) := by decide

-- A Class 50 computer year from July 2026 to June 2027: 9/11 for property available in 2026, nil in 2027. $110,000 in
-- 2026 and $110,000 in 2027: factor (9/11 × 110,000)/220,000 = 9/22, so $90,000 more on $220,000. Class 8 in the same
-- year is not blended (the (a) rule waits for 2029).
def c50 : Straddle :=
  { cls := "50", first := 2026, ucc := 0, inFirst := [⟨{ equip 11000000 with acquired := ⟨2026, 8, 1⟩ }, 0, 0, false⟩],
    inSecond := [⟨{ equip 11000000 with acquired := ⟨2027, 2, 1⟩ }, 0, 0, false⟩] }
example : c50.applies = true := by decide
example : times (b1 c50.whole) c50.a1Year = 9000000 := by decide
example : ({ c50 with cls := "8" } : Straddle).applies = false := by decide

-- (2.021): a building bought in 2025 from the taxpayer's sister company (rolled over or previously owned by a
-- non-arm's length person, so qualifying only by condition (i)); $400,000 of its $1,000,000 cost was incurred by the
-- sister before 2025: $600,000 stays in D.1 and $400,000 goes to F.
def building : Addition :=
  { property := { cost := 100000000, acquired := ⟨2025, 6, 1⟩, rolledOrRelated := true }, incurredBefore2025 := 40000000 }
example : building.excluded = 40000000 := by decide
example : (building.split.map (·.cost)) = [60000000, 40000000] := by decide
def bldYear : Straddle := { cls := "1", first := 2025, ucc := 0, inFirst := [building] }
example : d1 bldYear.whole = 60000000 := by decide
example : fF bldYear.whole = 40000000 := by decide
-- Bought from an arm's length builder's inventory: nothing left out. Meeting condition (ii): nothing left out.
example : ({ building with inventoryPurchase := true } : Addition).excluded = 0 := by decide
example : ({ building with property := { building.property with rolledOrRelated := false } } : Addition).excluded = 0 := by
  decide
-- Amounts deemed deducted after 2024 are also left out, never more than the cost.
example : ({ building with deemedDeducted := 70000000 } : Addition).excluded = 100000000 := by decide

#guard (explain y2030).conclusion
#guard !(explain bldYear).conclusion

end Canteen.Tests.ReacceleratedStraddle
