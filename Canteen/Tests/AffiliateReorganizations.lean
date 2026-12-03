import Canteen.ITA.S95.AffiliateReorganizations

/-!
# Tests: reorganizations among foreign affiliates, 95(2)(c), (d), (d.1) and (e)

Constructed examples.
-/

namespace Canteen.Tests.AffiliateReorganizations

open Canteen Canteen.ITA Canteen.ITA.AffiliateReorganizations

-- (c): shares with a $100,000 relevant cost base, worth $150,000, exchanged for two classes of the acquirer's shares
-- worth $90,000 and $60,000: they cost $60,000 and $40,000; proceeds $100,000; no gain.
example : ({ relevantCostBase := 10000000, adjustedCostBase := 10000000, proceedsOtherwise := 15000000, shareValues := [9000000, 6000000] } : Exchange).shareCosts = [6000000, 4000000] := by
  decide
example : ({ relevantCostBase := 10000000, adjustedCostBase := 10000000, proceedsOtherwise := 15000000, shareValues := [9000000, 6000000] } : Exchange).gain = 0 := by
  decide
-- $30,000 of cash as well: the shares cost $70,000; still no gain.
example : ({ relevantCostBase := 10000000, adjustedCostBase := 10000000, proceedsOtherwise := 15000000, boot := 3000000, shareValues := [12000000] } : Exchange).shareCosts = [7000000] := by
  decide
-- $120,000 of cash and a $30,000 share: the shares cost nothing, and $20,000 is a gain.
example : ({ relevantCostBase := 10000000, adjustedCostBase := 10000000, proceedsOtherwise := 15000000, boot := 12000000, shareValues := [3000000] } : Exchange).gain = 2000000 := by
  decide
-- At a loss ($100,000 cost, $80,000 proceeds): (c) does not apply.
example : ({ relevantCostBase := 10000000, adjustedCostBase := 10000000, proceedsOtherwise := 8000000, shareValues := [8000000] } : Exchange).applies = false := by
  decide

-- (d), (d.1): a foreign merger: the new shares (and the predecessor's property) at the $100,000 relevant cost base.
example : mergerRollover 10000000 = (10000000, 10000000) := by decide

-- 95(1) "designated liquidation and dissolution": a 95% surplus entitlement percentage; or 92% of net distributions to
-- one affiliate holding 90% of the votes; not 85%.
example : ({ surplusEntitlementBp := 9500 } : Liquidation).designated = true := by decide
example : ({ surplusEntitlementBp := 5000, netToShareholder := 9200000, netToAll := 10000000, votesThroughout := true } : Liquidation).designated = true := by decide
example : ({ surplusEntitlementBp := 5000, netToShareholder := 8500000, netToAll := 10000000, votesThroughout := true } : Liquidation).designated = false := by decide

-- (e)(i), (ii): land worth $300,000 with a $200,000 relevant cost base: rolled over on a designated liquidation; at
-- $300,000 otherwise; excluded property shares roll over either way.
example : Distributed.proceeds true { fairMarketValue := 30000000, relevantCostBase := 20000000 } = 20000000 ∧
    Distributed.proceeds false { fairMarketValue := 30000000, relevantCostBase := 20000000 } = 30000000 ∧
    Distributed.proceeds false { fairMarketValue := 30000000, relevantCostBase := 20000000, excludedShares := true } = 20000000 := by decide

-- (e)(iv): property costing $500,000 received for 100 shares, $100,000 of debts assumed: $4,000 a share, if not
-- designated; on a designated liquidation, the $6,000 adjusted cost base, or $4,000 for an excluded property share.
example : shareProceeds false 600000 false 50000000 10000000 100 = 400000 := by decide
example : shareProceeds true 600000 false 50000000 10000000 100 = 600000 ∧ shareProceeds true 600000 true 50000000 10000000 100 = 400000 := by
  decide

end Canteen.Tests.AffiliateReorganizations
