import Canteen.ITA.S87.AmalgamationContinuity

/-!
# Tests: what an amalgamated corporation inherits (87(2), (2.1), (2.11), (11))

Aco and Bco amalgamate to form Newco, a private corporation. Constructed examples.
-/

namespace Canteen.Tests.AmalgamationContinuity

open Canteen Canteen.ITA Canteen.ITA.AmalgamationContinuity

def aco : Predecessor :=
  { name := "Aco", inventory := 4000000, classes := [⟨"8", 10000000, 6000000⟩], capitalPropertyACB := 20000000, reserves := 300000,
    cda := 5000000, eligibleRDTOH := 1000000, eligibleRefund := 400000, nonEligibleRDTOH := 2000000, nonCapitalLosses := 7000000 }
def bco : Predecessor :=
  { name := "Bco", inventory := 1000000, classes := [⟨"8", 5000000, 2000000⟩, ⟨"10", 3000000, 1000000⟩], cda := 1000000, cdaTainted := true,
    nonEligibleRDTOH := 500000, nonEligibleRefund := 500000, netCapitalLosses := 2500000 }
def newco : Facts := { predecessors := [aco, bco] }

-- (b), (e): inventory at $50,000; capital property at $200,000.
example : inventoryCost newco = 5000000 ∧ capitalPropertyCost newco = 20000000 := by decide
-- (d): class 8 at a $150,000 capital cost and an $80,000 undepreciated capital cost; class 10 at $30,000 and $10,000.
example : capitalCost newco "8" = 15000000 ∧ ucc newco "8" = 8000000 ∧ capitalCost newco "10" = 3000000 ∧ ucc newco "10" = 1000000 := by decide
-- (g): Aco's $3,000 reserve comes back into Newco's income.
example : reservesIncluded newco = 300000 := by decide
-- (z.1): Bco's account is left out, 83(2.1) would reach it: $50,000.
example : cda newco = 5000000 := by decide
-- (aa): eligible $10,000 - $4,000; non-eligible $20,000 + ($5,000 - $5,000).
example : eligibleRDTOH newco = 600000 ∧ nonEligibleRDTOH newco = 2000000 := by decide
-- A public Newco: none.
example : eligibleRDTOH { newco with privateAfter := false } = 0 := by decide
-- (aa)(ii): Bco was a public corporation at the end of its last year, or 129(1.2) would have reached its dividend:
-- its refundable dividend tax on hand stays behind.
def bcoPublic : Predecessor := { bco with privateAtEnd := false, nonEligibleRefund := 0 }
example : nonEligibleRDTOH { newco with predecessors := [aco, bcoPublic] } = 2000000 := by decide
def bco1292 : Predecessor := { bco with section129_1_2 := true, nonEligibleRefund := 0 }
def bcoPrivate : Predecessor := { bco with nonEligibleRefund := 0 }
example : nonEligibleRDTOH { newco with predecessors := [aco, bco1292] } = 2000000 := by decide
example : nonEligibleRDTOH { newco with predecessors := [aco, bcoPrivate] } = 2500000 := by decide
-- (b): Aco farmed on the cash method, including $12,000 under 28(1)(b) and (c) for its last year: Newco's inventory
-- cost rises by that, and Newco, also on the cash method, is deemed to have paid it in its first year.
def farmco : Facts :=
  { newco with predecessors := [{ aco with cashFarmAmounts := 1200000 }, bco], cashMethodAfter := true }
example : inventoryCost farmco = 6200000 ∧ cashFarmPurchase farmco = 1200000 := by decide
example : cashFarmPurchase { farmco with cashMethodAfter := false } = 0 := by decide
-- (2.1): losses continue.
example : nonCapitalLosses newco = 7000000 ∧ netCapitalLosses newco = 2500000 := by decide
-- (2.11): a vertical amalgamation carries back to the parent.
example : carryBackTo true "Parentco" = some "Parentco" ∧ carryBackTo false "Parentco" = none := by decide

-- 87(11): Parentco amalgamates with its wholly-owned Subco (shares costing $500,000, paid-up capital $100; Subco's
-- land costs $200,000, worth $600,000 when control was acquired): as on an 88(1) winding-up, the shares go at $500,000
-- and the land takes the $300,000 bump.
def subco : WindingUp.Facts :=
  { properties := [{ description := "land", costAmount := 20000000, eligible := true, valueAtControl := 60000000, designated := 30000000 }],
    adjustedCostBase := 50000000, paidUpCapital := 10000 }
example : verticalShareProceeds subco = 50000000 ∧ verticalCosts subco = [50000000] := by decide

end Canteen.Tests.AmalgamationContinuity
