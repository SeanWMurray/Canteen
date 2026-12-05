import Canteen.ITA.S138.InsuranceTransfers

/-!
# Tests: 138(11.1), (11.3) to (11.94)

Constructed examples.
-/

namespace Canteen.Tests.InsuranceTransfers

open Canteen Canteen.ITA Canteen.ITA.InsuranceTransfers

-- (11.1): bonds backing the Canadian life business and identical bonds held for the foreign business: not identical.
example : identical .lifeCanada .lifeCanada = true ∧ identical .lifeCanada .none = false := by decide
example : identical .lifeCanada .otherCanada = false := by decide

-- (11.3): shares, cost $1,000,000, worth $1,300,000, newly designated: a $300,000 gain outside designated insurance
-- property, new cost $1,300,000.
example : change ⟨true, false, false, false, 1000000_00, 1300000_00⟩ = some ⟨300000_00, 0, false, 0, 0, 1300000_00⟩ := by decide
-- Undesignated at a $200,000 loss: from designated insurance property, but (11.4) deferred.
example : change ⟨false, true, false, false, 1000000_00, 800000_00⟩ = some ⟨0, 200000_00, true, 0, 200000_00, 800000_00⟩ := by decide
-- A specified debt obligation: the loss is deductible now.
example : change ⟨false, true, false, true, 1000000_00, 800000_00⟩ = some ⟨0, 200000_00, true, 200000_00, 0, 800000_00⟩ := by decide
-- (11.31)(a): marked to market last year, or no change: nothing.
example : change ⟨true, false, true, false, 1000000_00, 1300000_00⟩ = none := by decide
example : change ⟨true, true, false, false, 1000000_00, 1300000_00⟩ = none := by decide

-- (11.5): a non-resident insurer transfers designated insurance property costing $50,000,000 (worth $60,000,000) to
-- its Canadian subsidiary, which assumes obligations reserved at $40,000,000 and issues $5,000,000 of preferred shares
-- and $15,000,000 of common shares.
def branch : Transfer where
  electedOn := ⟨2026, 5, 31⟩
  filingDates := [⟨2026, 6, 30⟩, ⟨2026, 9, 30⟩]
  costAmounts := 50000000_00
  value := 60000000_00
  assumedReserves := 40000000_00
  preferred := [⟨"Preferred", 5000000_00, 5000000_00⟩]
  common := [⟨"Common", 15000000_00, 15000000_00⟩]
  contributedSurplusIncrease := 0

example : branch.applies = true := by decide
-- (e): non-share consideration $40,000,000 does not exceed $50,000,000: at cost.
example : branch.uses85 = false ∧ branch.proceeds = 50000000_00 := by decide
-- (g): preferred shares cost $5,000,000 (the lesser of value and all $10,000,000 of excess); common $5,000,000.
example : (branch.preferred.map (preferredCost branch)) = [5000000_00] := by decide
example : (branch.common.map (commonCost branch)) = [5000000_00] := by decide
-- (11.7): $20,000,000 of paid-up capital against $10,000,000 of cost over consideration: ground by $10,000,000.
example : (branch.preferred.map (pucGrind branch)) = [2500000_00] ∧ (branch.common.map (pucGrind branch)) = [7500000_00] := by decide
example : pucAddBack 3000000_00 10000000_00 = 3000000_00 := by decide
-- (11.9): $40,000,000 + $20,000,000 against $10,000,000 + $50,000,000: no reduction needed.
example : contributedSurplus branch = 0 := by decide
-- (11.6): elected after the earlier filing date: invalid.
example : ({ branch with electedOn := ⟨2026, 7, 1⟩ } : Transfer).applies = false := by decide
-- (e): reserves of $55,000,000 exceed the cost amounts: 85(1) applies, at the $55,000,000 boot floor.
example : ({ branch with assumedReserves := 55000000_00, agreed := 50000000_00 } : Transfer).uses85 = true := by decide
example : ({ branch with assumedReserves := 55000000_00, agreed := 50000000_00 } : Transfer).proceeds = 55000000_00 := by decide
-- (11.8): a building with $8,000,000 capital cost transferred at $6,000,000: capital cost kept, $2,000,000 deemed
-- allowed.
example : depreciable true false 8000000_00 6000000_00 = some (8000000_00, 2000000_00) := by decide

-- (11.91): a non-resident insurer starting in Canada with $3,000,000 of maximum reserves and property worth $9,000,000.
example : start ⟨3000000_00, 0, 7000000_00, 9000000_00⟩ = (3000000_00, 9000000_00) := by decide

-- (11.93): a $2,000,000 mortgage in default, the house worth $1,500,000: the house costs $1,500,000, a $500,000 loss
-- on the claim, which is reacquired at nil, and no reserve.
example : foreclose ⟨2000000_00, 1500000_00⟩ = (1500000_00, 0, 500000_00, 0) := by decide
example : reserveAllowed true = false := by decide

example : (explain branch).conclusion = true := by decide

end Canteen.Tests.InsuranceTransfers
