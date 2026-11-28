import Canteen.ITA.S111.LossRestriction

/-!
# Tests: losses after a loss restriction event (111(4) to (5.5))

Buyco acquires control of Lossco. Immediately before, Lossco has $80,000 of net capital losses; shares
of Xco with an adjusted cost base of $100,000 worth $60,000; land costing $50,000 worth $150,000; a
class of equipment with undepreciated capital cost of $70,000, worth $40,000, on which $10,000 of capital
cost allowance is claimed for the year; and a $20,000 receivable it could have reserved $5,000 against.
It has non-capital losses of $300,000 from its restaurant business and $50,000 from property. Constructed
examples.
-/

namespace Canteen.Tests.LossRestriction

open Canteen Canteen.ITA Canteen.ITA.LossRestriction

def xco : CapitalProperty := { description := "Xco shares", acb := 10000000, value := 6000000 }
def land : CapitalProperty := { description := "land", acb := 5000000, value := 15000000, designation := some 13000000 }

def facts : Facts :=
  { netCapitalLosses := 8000000, properties := [xco, land],
    classes := [{ name := "class 8", ucc := 7000000, value := 4000000, claimed := 1000000 }],
    debts := [⟨"a receivable", 500000⟩],
    losses := [⟨some "restaurant", 30000000⟩, ⟨none, 5000000⟩],
    businesses := [{ name := "restaurant", income := 12000000 }] }

-- (4)(a): the $80,000 of net capital losses cannot be carried forward.
example : netCapitalLossesLost facts = 8000000 := by decide
-- (4)(c), (d): Xco's $40,000 accrued loss comes off its cost, a capital loss in the year ended immediately before.
example : capitalLossDeemed facts = 4000000 := by decide
-- (4)(e): designating $130,000 on the land elects an $80,000 gain, which the expiring losses can absorb; the
-- land is reacquired at $130,000. A designation above value is capped at value.
example : designatedGains facts = 8000000 ∧ land.deemedProceeds = some 13000000 := by decide
example : ({ land with designation := some 20000000 } : CapitalProperty).deemedProceeds = some 15000000 := by decide
-- (4)(e): Xco, with an accrued loss, cannot be designated.
example : ({ xco with designation := some 10000000 } : CapitalProperty).deemedProceeds = none := by decide
-- (5.1): $70,000 less ($40,000 + $10,000): $20,000 more capital cost allowance.
example : uccWriteDown facts = 2000000 := by decide
-- (5.3): no reserve, but $5,000 deducted as a bad debt.
example : badDebts facts = 500000 := by decide
-- (5)(a): after the event, the restaurant's $300,000 of losses against its $120,000 of income: $120,000; the $50,000
-- from property is gone.
example : nonCapitalDeductible facts = 12000000 := by decide
-- (5)(a)(i): the restaurant not run for profit throughout the year: none.
example : nonCapitalDeductible { facts with businesses := [{ name := "restaurant", income := 12000000, forProfit := .judged "J-PROFIT" false }] } = 0 := by decide
#guard (explain { facts with businesses := [{ name := "restaurant", income := 12000000, forProfit := .judged "J-PROFIT" false }] }).reliesOn == ["J-PROFIT"]
-- (5)(a)(ii): income from another business, not similar, does not count.
example : nonCapitalDeductible { facts with businesses := [{ name := "software", income := 12000000 }] } = 0 := by decide
-- No event: all the losses carry.
example : nonCapitalDeductible { facts with event := false } = 35000000 ∧ capitalLossDeemed { facts with event := false } = 0 := by decide
-- (5.5)(a): becoming exempt at that time: no write-downs.
example : capitalLossDeemed { facts with exemptChange := true } = 0 ∧ uccWriteDown { facts with exemptChange := true } = 0 := by decide
-- (5.5)(b): the main reason for the event was to trigger (5.1): (5.1) and (4)(e) off, (4)(c) and (5.3) on.
def manufactured : Facts := { facts with toCause5_1 := .judged "J-5.5" true }
example : uccWriteDown manufactured = 0 ∧ designatedGains manufactured = 0 ∧ capitalLossDeemed manufactured = 4000000 ∧ badDebts manufactured = 500000 := by decide

end Canteen.Tests.LossRestriction
