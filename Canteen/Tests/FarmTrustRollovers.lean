import Canteen.ITA.S70.FarmTrustRollovers

/-!
# Tests: 70(9.1), (9.11), (9.3), (9.31), (9.6), (12), (14)

Constructed examples.
-/

namespace Canteen.Tests.FarmTrustRollovers

open Canteen Canteen.ITA Canteen.ITA.FarmTrustRollovers

-- 70(9.1): a spousal trust's farmland (cost $300,000, worth $1,200,000) passes to the settlor's daughter when the
-- widow dies: $300,000 proceeds and cost.
def land : Transfer := { kind := .land 300000_00, value := 1200000_00 }
example : land.proceeds = some 300000_00 ∧ land.recipientCost = 300000_00 := by decide
-- (9.11)-style election at $1,000,000 to use the trust's capital losses; at $2,000,000, capped at value.
example : ({ land with designated := some 1000000_00 } : Transfer).proceeds = some 1000000_00 := by decide
example : ({ land with designated := some 2000000_00 } : Transfer).proceeds = some 1200000_00 := by decide
-- Vesting after 36 months, or a non-resident child: fair market value.
example : ({ land with vestedInTime := false } : Transfer).proceeds = some 1200000_00 := by decide
example : ({ land with recipientResident := false } : Transfer).proceeds = some 1200000_00 := by decide

-- A combine (capital cost $400,000) in a class with $300,000 left of $600,000: $200,000.
def combine : Transfer := { kind := .depreciable 400000_00 300000_00 600000_00, value := 250000_00 }
example : combine.proceeds = some 200000_00 := by decide

-- 70(9.3): family farm corporation shares (cost $50,000, worth $900,000): $50,000. (9.31): a partnership interest
-- (cost $80,000) is not disposed of, the child taking $80,000; a 100(3) interest is, at $80,000.
example : ({ kind := .farmShare 50000_00, value := 900000_00 } : Transfer).proceeds = some 50000_00 := by decide
def interest : Transfer := { kind := .farmPartnership 80000_00 false, value := 500000_00 }
example : interest.proceeds = none ∧ interest.recipientCost = 80000_00 := by decide
example : ({ kind := .farmPartnership 80000_00 true, value := 500000_00 } : Transfer).proceeds = some 80000_00 := by decide

-- 70(9.6): a son who received the farm under 73(3.1) dies; it passes to his mother on the representative's election:
-- $300,000. Without the election, fair market value.
example : ({ land with recipient := .parent true true } : Transfer).proceeds = some 300000_00 := by decide
example : ({ land with recipient := .parent true false } : Transfer).proceeds = some 1200000_00 := by decide

-- 70(12): $850,000 of farm assets, $50,000 of other assets and a $200,000 NISA account: a family farm corporation
-- (94.4%); counting the account it would not be (77.3%).
example : familyFarmCorporation 850000_00 50000_00 200000_00 = true := by decide
example : familyFarmCorporationWithoutNil 850000_00 50000_00 200000_00 = false := by decide

-- 70(14): a tractor ($100,000) and a barn ($300,000), class UCC $200,000 of $400,000, disposed of tractor first:
-- $50,000 then $150,000.
example : sequentialAmounts [100000_00, 300000_00] 200000_00 400000_00 = [50000_00, 150000_00] := by decide

example : (explain land).conclusion = true := by decide

end Canteen.Tests.FarmTrustRollovers
