import Canteen.ITA.S48_1.GoingPublicElection

/-!
# Tests: 48.1

Constructed examples.
-/

namespace Canteen.Tests.GoingPublicElection

open Canteen Canteen.ITA Canteen.ITA.GoingPublicElection

-- A founder's shares (cost $100) are worth $1,000,000 when the corporation lists on the TSX. Designating $1,000,000
-- crystallizes a $999,900 gain (for the capital gains exemption) and a $1,000,000 cost.
def founder : Share :=
  { ceasesOnListing := true, adjustedCostBase := 100_00, fairMarketValue := 1000000_00,
    designated := 1000000_00 }
example : founder.eligible = true := by decide
example : founder.proceeds = 1000000_00 ∧ founder.gain = 999900_00 ∧ founder.newCost = 1000000_00 := by decide
-- Designating only $500,000 (the exemption room): a $499,900 gain.
example : ({ founder with designated := 500000_00 } : Share).gain = 499900_00 := by decide
-- Designating below cost: proceeds are the cost, no gain.
example : ({ founder with designated := 50_00 } : Share).proceeds = 100_00 := by decide
-- A corporation that stops qualifying because it sells its business, not on a listing: no election.
example : ({ founder with ceasesOnListing := false } : Share).eligible = false := by decide

-- 48.1(3), (4): filed 5 months late: the lesser of 1/4% × $999,900 × 5 ($12,498.75) and $500: $500.
example : penalty founder 5 = 500_00 := by decide
-- A $10,000 gain 3 months late: 1/4% × $10,000 × 3 = $75.
example : penalty { founder with designated := 10100_00 } 3 = 75_00 := by decide
example : lateValid true true = true ∧ lateValid false true = false := by decide
-- (5): $300 estimated, $500 assessed: $200 more.
example : balanceDue founder 5 300_00 = 200_00 := by decide

example : (explain founder).conclusion = true := by decide

end Canteen.Tests.GoingPublicElection
