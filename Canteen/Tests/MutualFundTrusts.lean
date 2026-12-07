import Canteen.ITA.S132.MutualFundTrusts

/-!
# Tests: 132

Constructed examples.
-/

namespace Canteen.Tests.MutualFundTrusts

open Canteen Canteen.ITA Canteen.ITA.MutualFundTrusts

-- 132(6), (7): an equity fund: a mutual fund trust; one maintained for non-residents holding Canadian real estate
-- shares and selling units abroad: not; with no taxable Canadian property: still one.
example : ({} : Trust).mutualFund = true ∧ ({ forNonResidents := true } : Trust).mutualFund = false := by decide
example : ({ forNonResidents := true, noTcp := true } : Trust).mutualFund = true := by decide
-- (6.1), (6.2).
example : fromStart 60 true = true ∧ fromStart 120 true = false ∧ wholeYear true true true = true := by decide

-- (4), (1): $1,000,000 of taxable capital gains taxed at 33%: $330,000 on hand. Redemptions of $20,000,000 against
-- $180,000,000 of units, unrealized gains of $10,000,000: A/B × (C + D) = $20M/$200M × ($2,000,000 + $10,000,000) =
-- $1,200,000 of redemptions, and a $198,000 refund.
def y1 : Year :=
  { taxableIncome := 1000000_00, taxedCapitalGains := 1000000_00, partITax := 330000_00,
    redemptions := 20000000_00, unitValue := 180000000_00, costOfProperty := 170000000_00 }
example : y1.addition 3300 = 330000_00 := by decide
example : y1.capitalGainsRedemptions 330000_00 = 1200000_00 ∧ y1.refund 330000_00 = 198000_00 := by decide
example : run 3300 0 [y1] = (132000_00, [198000_00]) := by decide
-- E: $400,000 of 104(21) gains designated to redeemed units: $400,000 fewer redemptions.
example : ({ y1 with designatedToRedeemed := 200000_00 } : Year).capitalGainsRedemptions 330000_00 = 800000_00 := by decide
-- (2.1): filed 80 days after the year: interest from day 120.
example : interestFrom 80 = 120 ∧ interestFrom 150 = 180 := by decide

-- (5.3): a redeeming unitholder with $100,000 of proceeds, a $30,000 allocation of taxable capital gains, and a
-- $90,000 cost: half the $40,000 gain is $20,000, so $10,000 is not deductible.
example : nonDeductible 30000_00 100000_00 30000_00 90000_00 = 10000_00 := by decide
-- (5.31): an ETF allocating $5,000,000 of gains to redemptions of $50,000,000, its net asset value $450,000,000 (and
-- $400,000,000 at the start), with $40,000,000 of net taxable capital gains: $4,000,000 deductible, $1,000,000 not.
example : etfNonDeductible 5000000_00 50000000_00 450000000_00 400000000_00 40000000_00 = 1000000_00 := by decide

-- (5.2), (5.1): 10% of designations to non-residents: applies; a non-resident designated $10,000 of a $1,000,000
-- total, with a $300,000 TCP gains balance: a $3,000 distribution, $8,500 taxable capital gain and $1,500 under Part XIII.
example : tcpApplies 1000000_00 100000_00 = true ∧ tcpApplies 1000000_00 40000_00 = false := by decide
example : tcpDistribution 300000_00 10000_00 1000000_00 = 3000_00 ∧ nonResidentSplit 10000_00 3000_00 = (8500_00, 1500_00) := by decide

example : (explain 3300 [y1]).conclusion = true := by decide

end Canteen.Tests.MutualFundTrusts
