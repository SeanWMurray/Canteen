import Canteen.ITA.S107.TrustInterests

/-!
# Tests: trust interests (107(2.01), 107.4(2), (4), 108(6), (7))

Constructed examples.
-/

namespace Canteen.Tests.TrustInterests

open Canteen Canteen.ITA Canteen.ITA.TrustInterests

-- A family trust bought a cottage for $300,000 that its beneficiary Sara used; worth $700,000 when distributed to her.
-- With the election the trust realizes the $400,000 gain (sheltered by designating it its principal residence for its
-- years) and Sara's cost is $700,000; without it, Sara takes the $300,000 cost.
def cottage : ResidenceDistribution := { fmv := 70000000, cost := 30000000 }
example : trustGain cottage = 40000000 := by decide
example : beneficiaryCost cottage = 70000000 := by decide
example : beneficiaryCost { cottage with elected := false } = 30000000 := by decide

-- Splitting a trust into two the same day for no consideration, each beneficiary keeping the same value in each asset:
-- no change in beneficial ownership. With a payment, a change.
example : noChange false true [[100, 200]] [[100, 200]] = true := by decide
example : noChange true true [[100, 200]] [[100, 200]] = false := by decide

-- A vested interest appraised at $150,000 in a trust with $1,000,000 of assets, $200,000 of debt, all interests worth
-- $500,000: it is worth at least $800,000 × 150/500 = $240,000.
example : vestedFloor 100000000 20000000 15000000 50000000 = 24000000 := by decide
example : vestedValue true 100000000 20000000 15000000 50000000 = 24000000 := by decide

-- A court-approved variation in year 15 does not reset the trust's 21-year date.
example : twentyOneYearDate 2031 true = 2031 := by decide
-- A beneficiary who takes a new interest in settlement of her claim on the trust gives no consideration.
example : noConsideration true false = true := by decide

#guard (explain cottage).conclusion

end Canteen.Tests.TrustInterests
