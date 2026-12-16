import Canteen.ITA.S125_1.ManufacturingAdjustments

/-!
# Tests: resource activities and partnerships in manufacturing and processing profits, Regulations 5203 and 5204

Constructed examples.
-/

namespace Canteen.Tests.ManufacturingAdjustments

open Canteen Canteen.ITA Canteen.ITA.ManufacturingAdjustments

-- 5203: a smelter that also runs a mine. Adjusted business income under 5202 is $1,000,000; resource profits and
-- Canadian resource profits $300,000, which would be $250,000 with the partnership's resource loss deducted: net
-- resource income $300,000, net resource adjustment $50,000. With $10,000 of refund interest, $740,000 is left.
def mine : Resource := { resourceProfitActivities := true, resourceProfits := 300000_00,
                         canadianResourceProfits := 300000_00, canadianResourceProfitsNegative := 250000_00,
                         refundInterest := 10000_00, resourceGrossCost := 500000_00, resourceLabour := 100000_00 }
example : mine.netIncome = 300000_00 ∧ mine.netAdjustment = 50000_00 ∧
    mine.adjustedBusinessIncome 1000000_00 = 740000_00 := by decide
-- No resource activities: unchanged.
example : ({ mine with resourceProfitActivities := false } : Resource).adjustedBusinessIncome 1000000_00 = 1000000_00 :=
  by decide

-- 5204: a manufacturer with $2,000,000 of plant ($1,700,000 of it used directly in manufacturing) and $50,000 of rents
-- for a manufacturing building, and 40% of a partnership's income; the partnership has $1,000,000 of manufacturing
-- plant and $300,000 of production wages. Cost of capital: $200,000 + $50,000 + 40% of $100,000.
def own : Costs := { grossCost := 2000000_00, rent := 50000_00, labour := 500000_00, qualifiedGrossCost := 1700000_00,
                     qualifiedRent := 50000_00, qualifiedLabour := 300000_00 }
def lp : Costs := { grossCost := 1000000_00, labour := 300000_00, qualifiedGrossCost := 1000000_00,
                    qualifiedLabour := 300000_00 }
def member : Member := { own := own, partnership := lp, shareOfIncome := 400000_00, partnershipIncome := 1000000_00 }
example : member.costOfCapital = 290000_00 ∧ member.costOfLabour = 620000_00 := by decide
-- Qualified capital $260,000 grossed up by 100/85 to $305,882.35, capped at the $290,000 cost of capital; qualified
-- labour $420,000 grossed up by 100/75 to $560,000.
example : member.qualifiedCapital = 260000_00 ∧ member.mpCapital = 290000_00 ∧ member.mpLabour = 560000_00 := by decide
-- Gross cost of partnership property bought from a majority-interest partner: the partner's $400,000, not the
-- $500,000 paid. Not yet available for use: nil.
example : grossCost true 500000_00 (some 400000_00) = 400000_00 ∧ grossCost false 500000_00 none = 0 := by decide

-- Into the deduction: the member's costs replace the given ones.
def base : ManufacturingProcessing.Facts :=
  { adjustedBusinessIncome := 1000000_00, grossRevenue := 5000000_00, manufacturingRevenue := 5000000_00,
    taxableIncome := 1000000_00 }
example : ManufacturingProcessing.costOfCapital (memberFacts member base) = 290000_00 := by decide
example : (resourceFacts mine base).adjustedBusinessIncome = 740000_00 := by decide

example : (explain member).conclusion = true := by decide

end Canteen.Tests.ManufacturingAdjustments
