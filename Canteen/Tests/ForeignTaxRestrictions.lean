import Canteen.ITA.S126.ForeignTaxRestrictions

/-!
# Tests: section 126, the business rest

Constructed examples.
-/

namespace Canteen.Tests.ForeignTaxRestrictions

open Canteen Canteen.ITA Canteen.ITA.ForeignTaxRestrictions

-- (4): a soak-up tax; (4.1) tax on a no-profit trade; (4.11) a reverse hybrid partnership: none counts.
example : ({ amount := 100000_00, soakUp := true } : ForeignTax).counted = 0 := by decide
example : ({ amount := 100000_00, noEconomicProfit := true } : ForeignTax).counted = 0 := by decide
example : ({ amount := 100000_00, lesserForeignShare := true } : ForeignTax).counted = 0 := by decide
-- (4.12): only an allocation difference on a partner's admission: counts.
example : ({ amount := 100000_00, lesserForeignShare := true, onlyAllowedDifferences := true } : ForeignTax).counted =
    100000_00 := by decide

-- (4.2): A for a full post-2011 year.
example : rateA .business 0 365 365 = 2500 ∧ rateA .nonBusinessCcpc 0 365 365 = 2800 ∧
    rateA .nonBusinessOther 0 365 365 = 1500 := by decide
-- A dealer buys a foreign share for $1,000,000 just before a dividend, receives a $100,000 dividend with $15,000
-- withheld, and sells it 10 days later for $905,000: B − C = $5,000; at 15%, $750 of the $15,000 counts.
def flip : Holding := { daysHeld := 10, proceedsAndIncome := 1005000_00, costAndOutlays := 1000000_00, yearTax := 15000_00, totalTax := 15000_00 }
example : flip.allowed 1500 = 750_00 := by decide
-- Held over a year, or capital property: all of it.
example : { flip with daysHeld := 400 }.allowed 1500 = 15000_00 ∧ { flip with capitalProperty := true }.allowed 1500 = 15000_00 := by
  decide
-- (4.5): acquired day 0, hedged synthetically from day 100 to 200, sold day 500: the period starts at day 200 (300 days,
-- still a year or less); owned a year before the hedge (hedge from day 400 to 450): no restart.
example : periodStart 0 100 200 500 = 200 ∧ periodStart 0 400 450 500 = 0 := by decide

-- (5): $10,000,000 of foreign oil and gas income, 25%, $1,000,000 of income tax paid, $2,000,000 of production tax:
-- $1,500,000 deemed.
example : oilAndGas 10000000_00 2500 1000000_00 2000000_00 = 1500000_00 := by decide

-- (6)(c), (8), (1.1), (9).
example : separateSource 50000_00 20000_00 = 20000_00 := by decide
example : partnershipDividendSource 138000_00 60000_00 100000_00 = 82800_00 := by decide
example : bankDenominator 5000000_00 4000000_00 = 4000000_00 ∧ resourceDeduction 100_00 250_00 = 250_00 := by decide

example : (explain flip 1500).conclusion = true := by decide

end Canteen.Tests.ForeignTaxRestrictions
