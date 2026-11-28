import Canteen.ITA.S85.PartnershipToCorporation

/-!
# Tests: a partnership's property to a corporation, and the wind-up (85(2), (3))

The AB partnership, a Canadian partnership of A and B, transfers business property worth $1,000,000
(adjusted cost base $400,000) to Newco on 2025-06-01 for preferred shares worth $600,000 and common
shares worth $400,000. Newco and both partners elect $400,000. The partnership then distributes the
shares, half to each partner, and winds up. Each partner's interest has an adjusted cost base of
$200,000. Constructed examples.
-/

namespace Canteen.Tests.PartnershipToCorporation

open Canteen Canteen.ITA Canteen.ITA.PartnershipToCorporation

def transfer : TransferToCorporation.Facts :=
  { description := "the business property", fairMarketValue := 100000000, costAmount := 40000000, agreed := 40000000,
    preferred := [{ name := "preferred", fairMarketValue := 60000000 }], common := [{ name := "common", fairMarketValue := 40000000 }] }

def facts : Facts := { transfer := transfer, propertyType := .capital false, allMembersElected := true }

-- 85(2): the partnership disposes of the property at $400,000, no gain.
example : applies facts = true ∧ proceeds facts = 40000000 := by decide
-- Without both partners in the election, no rollover: at value.
example : applies { facts with allMembersElected := false } = false ∧ proceeds { facts with allMembersElected := false } = 100000000 := by decide
-- (a)(i): real property of a partnership that is not a Canadian partnership is not reached.
example : applies { facts with propertyType := .capital true, canadianPartnership := false } = false := by decide
example : applies { facts with propertyType := .capital true } = true := by decide

def a : Member := { name := "A", acb := 20000000, preferred := [⟨"preferred", 30000000⟩], common := [⟨"common", 20000000⟩] }
def windUp : WindUp := { disposedOn := ⟨2025, 6, 1⟩, woundUpOn := ⟨2025, 7, 31⟩, onlyMoneyAndConsideration := true, members := [a, { a with name := "B" }] }

-- 85(3): wound up on the 60th day after, holding only the shares: (e) the preferred shares take the $200,000
-- adjusted cost base (less than their $300,000 value), (f) the common shares nothing, (g) proceeds $200,000.
example : windUp.applies facts = true := by decide +kernel
example : a.preferredCostTotal = 20000000 ∧ a.commonCostTotal = 0 ∧ a.proceeds = 20000000 ∧ a.gain = 0 := by decide
-- On the 61st day: no 85(3).
example : ({ windUp with woundUpOn := ⟨2025, 8, 1⟩ } : WindUp).applies facts = false := by decide +kernel
-- (c): other property still held before the wind-up: no 85(3).
example : ({ windUp with onlyMoneyAndConsideration := false } : WindUp).applies facts = false := by decide +kernel
-- With $50,000 of money too: the preferred shares take $150,000; proceeds still $200,000.
example : ({ a with money := 5000000 } : Member).preferredCostTotal = 15000000 ∧ ({ a with money := 5000000 } : Member).proceeds = 20000000 := by decide
-- (e)(i): with an adjusted cost base of $400,000, the preferred shares are capped at their $300,000 value, and (f) the
-- common shares take the other $100,000.
example : ({ a with acb := 40000000 } : Member).preferredCostTotal = 30000000 ∧ ({ a with acb := 40000000 } : Member).commonCostTotal = 10000000 := by decide
-- (e)(ii): with no common shares, the preferred shares take the whole $400,000, above their value.
example : ({ a with acb := 40000000, common := [] } : Member).preferredCostTotal = 40000000 := by decide
-- (g): $250,000 of money for a $200,000 interest: the shares cost nothing, a $50,000 gain.
example : ({ a with money := 25000000 } : Member).proceeds = 25000000 ∧ ({ a with money := 25000000 } : Member).gain = 5000000 := by decide

end Canteen.Tests.PartnershipToCorporation
