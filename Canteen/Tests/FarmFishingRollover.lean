import Canteen.ITA.S70.FarmFishingRollover

/-!
# Tests: farm and fishing property passed to a child, 70(9) to (9.21), (10), 73(3) to (4.1)

Constructed examples.
-/

namespace Canteen.Tests.FarmFishingRollover

open Canteen Canteen.ITA Canteen.ITA.FarmFishingRollover

-- Farmland bought for $200,000, worth $1,200,000, actively farmed by the parent.
def land : Transfer := { kind := .land 20000000, value := 120000000, relation := .child, qualifies := .fact true }
-- On death, no election: passes at $200,000, no gain.
example : deathProceeds land none = some 20000000 ∧ gain land (deathProceeds land none) = 0 := by decide
-- Electing $1,200,000 (to use the capital gains exemption): a $1,000,000 gain, the child's cost $1,200,000.
example : deathProceeds land (some 120000000) = some 120000000 ∧ gain land (some 120000000) = 100000000 := by decide
-- Designating more than fair market value: clamped to it.
example : deathProceeds land (some 150000000) = some 120000000 := by decide
-- A grandchild counts; a nephew does not.
example : deathProceeds { land with relation := .grandchild } none = some 20000000 := by decide
example : deathProceeds { land with relation := .other } none = some 120000000 := by decide
-- The child lives abroad: no rollover.
example : deathProceeds { land with childResident := false } none = some 120000000 := by decide

-- A combine that cost $300,000, in a class with $120,000 of undepreciated capital cost and $400,000 of capital cost:
-- its share is $90,000; the child's capital cost stays $300,000, with $210,000 deemed allowed.
def combine : Transfer :=
  { kind := .depreciable 30000000 12000000 40000000, value := 15000000, relation := .child, qualifies := .fact true }
example : deathProceeds combine none = some 9000000 := by decide
example : childCapitalCost combine (childCost combine (deathProceeds combine none)) = some (30000000, 21000000) := by
  decide

-- During life: sold to the child for $500,000, between cost and value: stands.
example : lifetimeProceeds land 50000000 = some 50000000 := by decide
-- For $100,000: raised to the $200,000 cost; a gift: the same.
example : lifetimeProceeds land 10000000 = some 20000000 ∧ lifetimeProceeds land 0 = some 20000000 := by decide
-- For $1,500,000: reduced to value.
example : lifetimeProceeds land 150000000 = some 120000000 := by decide
-- To a nephew for $100,000: 69(1)(b), value.
example : lifetimeProceeds { land with relation := .other } 10000000 = some 120000000 := by decide

-- Shares of a family farm corporation costing $50,000, worth $2,000,000, on death: at cost.
def shares : Transfer :=
  { kind := .farmShare 5000000, value := 200000000, relation := .child, qualifies := .judged "all or substantially all farm property" true }
example : deathProceeds shares none = some 5000000 := by decide
-- A family farm partnership interest: no disposition on death, nor on an elected gift.
def interest : Transfer := { shares with kind := .farmPartnership 5000000 }
example : deathProceeds interest none = none ∧ childCost interest none = 5000000 := by decide
example : lifetimeProceeds interest 0 true = none ∧ lifetimeProceeds interest 0 = some 5000000 := by decide

example : (explain shares none).reliesOn = ["all or substantially all farm property"] := by decide

end Canteen.Tests.FarmFishingRollover
