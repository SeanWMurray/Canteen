import Canteen.ITA.S88.AffiliateLiquidation

/-!
# Tests: 88(3) to (3.5)

Constructed examples.
-/

namespace Canteen.Tests.AffiliateLiquidation

open Canteen Canteen.ITA Canteen.ITA.AffiliateLiquidation

-- (3.1)(a): Canco owns 100% of a Dutch affiliate and elects: qualifying; 85% of one class, 95% of the distributions
-- and 95% of the votes: (b); without the election: not.
example : ({ elected := true, minClassBp := 10000 } : Liquidation).qualifying = true := by decide
def mixed : Liquidation :=
  { elected := true, minClassBp := 8500, toTaxpayer := 950_00, toAll := 1000_00, minVotesBp := 9500 }
example : mixed.qualifying = true := by decide
example : ({ mixed with elected := false } : Liquidation).qualifying = false := by decide
example : ({ mixed with toTaxpayer := 800_00 } : Liquidation).qualifying = false := by decide

-- (3)(a), (b): a building with a relevant cost base of $2,000,000 worth $5,000,000: at $2,000,000 on a qualifying
-- liquidation, at $5,000,000 otherwise; a share of a lower-tier affiliate that was excluded property: at its relevant
-- cost base either way.
def building : Property := { relevantCostBase := 2000000_00, value := 5000000_00 }
example : building.proceeds true false = 2000000_00 ∧ building.proceeds false false = 5000000_00 := by decide
example : ({ building with excludedAffiliateShare := true } : Property).proceeds false false = 2000000_00 := by decide
-- (3.5): shares of a Canadian real estate company (TCP) with an ACB of $300,000, jointly elected.
example : ({ relevantCostBase := 400000_00, adjustedCostBase := 300000_00, value := 900000_00,
             canadianTcpShare := true } : Property).proceeds true true = 300000_00 := by decide

-- (3.2), (d): the building's $2,000,000 cost less a $500,000 mortgage assumed: $1,500,000, over 1,000 shares: $1,500
-- each.
example : netDistribution 2000000_00 500000_00 = 1500000_00 := by decide
example : shareProceeds [1500000_00] 1000 = 1500_00 := by decide
-- (e): a $400,000 loss on the shares on a qualifying liquidation: nil.
example : shareLoss true 1900000_00 1500000_00 = 0 ∧ shareLoss false 1900000_00 1500000_00 = 400000_00 := by decide

-- (3.3), (3.4): a $300,000 capital gain; claiming $700,000 for a lower-tier share whose relevant cost base is
-- $1,000,000 is valid; claiming $600,000 is not.
example : electionValid [(700000_00, 1000000_00)] 300000_00 = true := by decide
example : electionValid [(600000_00, 1000000_00)] 300000_00 = false := by decide

example : (explain mixed).conclusion = true := by decide

end Canteen.Tests.AffiliateLiquidation
