import Canteen.ITA.S247.TransferPricingRules

/-!
# Tests: the rest of section 247

Constructed examples.
-/

namespace Canteen.Tests.TransferPricingRules

open Canteen Canteen.ITA Canteen.ITA.TransferPricing Canteen.ITA.TransferPricingRules

-- (2.1): a $1,000,000 purchase price adjusted down by $200,000; a $50,000 royalty adjusted up by $10,000.
example : adjustedAmounts [(1000000_00, 0, 200000_00), (50000_00, 10000_00, 0)] = [800000_00, 60000_00] := by decide

-- (4.1): prescribed conditions met and prescribed documentation provided: (4) does not apply.
example : documentationRequired true true = false ∧ documentationRequired true false = true := by decide

-- (5): a partnership with $50,000,000 of gross revenue ($2,000,000 from another partnership of the member's), income
-- of $4,000,000 of which the member's share is $1,000,000: $12,000,000.
def lp : Interest :=
  { revenue := 50000000_00, fromOtherPartnerships := 2000000_00, memberShare := 1000000_00, whole := 4000000_00 }
example : lp.grossRevenue = 12000000_00 := by decide
-- Nil income and loss: the member's share of a deemed $1,000,000 is $250,000: a quarter.
example : { lp with whole := 0, memberShare := 0, shareOfDeemed := 250000_00 }.grossRevenue = 12000000_00 := by decide

-- (6): 50% of a partnership that holds 40% of another: 20%.
example : throughTiers [500000, 400000] = 200000 := by decide

-- (9): $30,000,000 of ordinary revenue and $70,000,000 from a round trip to raise the threshold: only $30,000,000, plus
-- the partnership share.
def sales : Revenue := { amount := 30000000_00 }
def roundTrip : Revenue := { amount := 70000000_00, toInflate := true }
example : grossRevenue [sales, roundTrip] [lp] = 42000000_00 := by decide
-- The threshold on that: 10% is $4,200,000.
example : threshold { transactions := [], grossRevenue := grossRevenue [sales, roundTrip] [lp] } = 4200000_00 := by
  decide

-- (7): interest at 0% on a 17(8)(a) loan to a controlled foreign affiliate: not adjusted; a loan outside 17(8): adjusted.
def loan : Transaction := { counterparty := "Sub", kind := .income, increase := 300000_00 }
def base : Facts := { transactions := [], grossRevenue := 100000000_00 }
example : adjustments (withCarveouts base [(loan, { cfaThroughout := true, within17_8 := true })]) = 0 := by decide
example : adjustments (withCarveouts base [(loan, { cfaThroughout := true, within17_8 := false })]) = 300000_00 := by
  decide
-- (7.1): a guarantee fee for an affiliate that was a controlled foreign affiliate for only part of the period: adjusted.
example : adjustments (withCarveouts base [(loan, { cfaThroughout := false, within17_8 := true })]) = 300000_00 := by
  decide

-- (14): $5,000 of (13)(b) interest after a repatriation; the Minister reduces it to $1,000.
example : interestAfter 5000_00 true (some 1000_00) = 1000_00 ∧ interestAfter 5000_00 false (some 1000_00) = 5000_00 := by
  decide

-- (15): a $400,000 benefit, $300,000 of it a deemed (12) dividend: $100,000 left for section 15.
example : stillReached 400000_00 300000_00 = 100000_00 := by decide

example : (explain [sales, roundTrip] [lp]).conclusion = true := by decide

end Canteen.Tests.TransferPricingRules
