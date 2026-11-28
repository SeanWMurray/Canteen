import Canteen.ITA.S98.PartnershipWindUp

/-!
# Tests: a Canadian partnership that ceases to exist (98(3), (4), (5))

A and B each own half of a Canadian partnership, each interest with an adjusted cost base of
$300,000. On winding up, the partnership distributes, half to each as undivided interests: land
(cost amount $200,000, worth $500,000), a building (undepreciated $100,000 of a $160,000 capital
cost) and inventory ($100,000). They jointly elect under 98(3). Constructed examples.
-/

namespace Canteen.Tests.PartnershipWindUp

open Canteen Canteen.ITA Canteen.ITA.PartnershipWindUp

def land : Property := { description := "Land", kind := .capital, costAmount := 20000000, valueAfter := 50000000 }
def building : Property := { description := "Building", kind := .depreciable, costAmount := 10000000, capitalCost := 16000000 }
def inventory : Property := { description := "Inventory", kind := .other, costAmount := 10000000 }
def props : List Property := [land, building, inventory]

def a : Member := { name := "A", acb := 30000000, shareNum := 1, shareDen := 2, designations := [10000000] }

def windUp : Facts := { provision := .undividedInterests, properties := props, members := [a, { a with name := "B" }], elected := true }

-- Proceeds are the $300,000 adjusted cost base (more than the $200,000 share of cost amount): no gain. The $100,000
-- excess goes onto A's half of the land, within its $150,000 of room.
example : applies windUp = true := by decide
example : a.proceeds props = 30000000 ∧ a.gain props = 0 ∧ a.excess props = 10000000 := by decide
example : a.costs props = [20000000, 5000000, 5000000] := by decide
-- (e): A's half of the building costs $50,000, against $80,000 of capital cost: capital cost $80,000, with $30,000
-- deemed already allowed.
example : a.capitalCost building 5000000 = (8000000, 3000000) := by decide
-- (c)(ii): designating $200,000 still adds only the $100,000 excess.
example : ({ a with designations := [20000000] } : Member).costs props = [20000000, 5000000, 5000000] := by decide
-- (c)(i): land worth $300,000 leaves only $50,000 of room on A's half; the rest of the excess is lost.
example : a.costs [{ land with valueAfter := 30000000 }, building, inventory] = [15000000, 5000000, 5000000] := by decide
-- (c)(i.1): an interest in another partnership worth $500,000, $200,000 of whose excess is from that partnership's
-- depreciable property: $50,000 of room on A's half.
example : a.room { land with lookThrough := 20000000 } = 5000000 := by decide
-- A member with a $150,000 adjusted cost base and $20,000 of money: proceeds $220,000, a $70,000 gain, no excess.
example : ({ a with acb := 15000000, money := 2000000 } : Member).gain props = 7000000 ∧
    ({ a with acb := 15000000, money := 2000000 } : Member).excess props = 0 := by decide
-- No joint election, or 85(3) applies: no 98(3).
example : applies { windUp with elected := false } = false ∧ applies { windUp with section85_3 := true } = false := by decide

-- 98(5): A buys B out, and carries on the business alone from 2025-04-30, the partnership having ceased on
-- 2025-01-31: within 3 months. From 2025-05-01, not.
def sole : Facts :=
  { provision := .proprietorship, properties := props, members := [{ a with acb := 60000000, shareNum := 1, shareDen := 1, designations := [30000000] }],
    ceasedOn := ⟨2025, 1, 31⟩, proprietorFrom := ⟨2025, 4, 30⟩ }
example : applies sole = true := by decide +kernel
example : applies { sole with proprietorFrom := ⟨2025, 5, 1⟩ } = false := by decide +kernel
-- (a), (b): the $600,000 over the $400,000 cost amount: the $200,000 excess, all onto the land (room $300,000).
example : (sole.members.headD default).costs props = [40000000, 10000000, 10000000] := by decide
-- Two members carrying on: not 98(5).
example : applies { sole with members := [a, a] } = false := by decide +kernel
-- Three months after November 15 is February 15.
example : threeMonthsAfter ⟨2025, 11, 15⟩ = ⟨2026, 2, 15⟩ := by decide
-- Three months after November 30 is February 28 (29 in a leap year).
example : threeMonthsAfter ⟨2025, 11, 30⟩ = ⟨2026, 2, 28⟩ ∧ threeMonthsAfter ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ := by decide

-- 98(2): without the election, the partnership disposes of each property at its value: $300,000 of gain on the land,
-- and A's half of the land costs $250,000.
example : gain98_2 land = 30000000 ∧ a.costs98_2 [land] = [25000000] := by decide
-- 98(7): a leasehold interest in depreciable property takes none of the excess.
example : a.costs [{ land with leaseholdOrOption := true }, building, inventory] = [10000000, 5000000, 5000000] := by decide

-- 98(6): A and B move everything into a new Canadian partnership of A and B: a continuation; with C joining, not.
def cont : Continuation :=
  { predecessorCeased := true, allPropertyTransferred := true, newCanadian := true, predecessorMembers := ["A", "B"], newMembers := ["A", "B"] }
example : cont.continues = true ∧ ({ cont with newMembers := ["A", "B", "C"] } : Continuation).continues = false := by decide
-- Only A carries on in the new partnership: still a continuation (its only members were members of the old).
example : ({ cont with newMembers := ["A"] } : Continuation).continues = true := by decide
example : ({ cont with allPropertyTransferred := false } : Continuation).continues = false := by decide

end Canteen.Tests.PartnershipWindUp
