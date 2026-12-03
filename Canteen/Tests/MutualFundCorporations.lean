import Canteen.ITA.S131.MutualFundCorporations

/-!
# Tests: mutual fund corporations, section 131

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.MutualFundCorporations

open Canteen Canteen.ITA Canteen.ITA.MutualFundCorporations

-- 131(8): a public investment corporation with 96% of its share value redeemable on demand.
def fund : Corporation :=
  { canadianPublic := true, investmentOnly := true, redeemableValue := 96000000000, shareValue := 100000000000 }
example : fund.mutualFund = true := by decide
-- Only 94% redeemable; or a private corporation; or running an operating business: not one.
example : ({ fund with redeemableValue := 94000000000 } : Corporation).mutualFund = false ∧
    ({ fund with canadianPublic := false } : Corporation).mutualFund = false ∧
    ({ fund with investmentOnly := false } : Corporation).mutualFund = false := by decide
-- 131(8.1): maintained for non-residents and holding taxable Canadian property: not one; unless it never issued shares
-- to non-residents after February 20, 1990.
example : ({ fund with forNonResidents := true } : Corporation).mutualFund = false ∧
    ({ fund with forNonResidents := true, noSharesToNonResidents := true } : Corporation).mutualFund = true := by decide
-- 131(8.2), (8.3): a sponsor holding 30% of the shares and controlling the fund: not one, once the fund is three years
-- old; at one year old with the sponsor's shares worth $4 million, still one (the $5 million cap is exceeded at 30% of
-- $1 billion).
def seeded : Corporation :=
  { canadianPublic := true, investmentOnly := true, redeemableValue := 1500000000, shareValue := 1500000000,
    specifiedValue := 400000000, specifiedControl := true, ageDays := 365 }
example : seeded.mutualFund = true ∧ ({ seeded with ageDays := 1100 } : Corporation).mutualFund = false ∧
    ({ fund with specifiedValue := 30000000000, specifiedControl := true, ageDays := 365 } : Corporation).mutualFund =
      false := by decide
-- Holding 30% without control: still one.
example : ({ fund with specifiedValue := 30000000000, ageDays := 1100 } : Corporation).mutualFund = true := by decide

-- 131(1.3): a $10,000 dividend elected three months late: $25 (1% a year); a $1 million dividend: $125 ($500 a year).
example : latePenalty 1000000 3 = 2500 ∧ latePenalty 100000000 3 = 12500 := by decide

-- Year 1: $20 million of capital gains ($10 million taxed), $10 million of taxable income and $3.8 million of Part I tax:
-- $2.8 million (28%) added to the refundable capital gains tax on hand. No dividends: no refund.
def y1 : Year :=
  { taxableIncome := 1000000000, taxedCapitalGains := 1000000000, partITax := 380000000,
    capitalGains := 2000000000, shareValue := 50000000000, costAmounts := 48000000000 }
example : y1.addition = 280000000 := by decide
example : (run {} [y1]).1.onHand = 280000000 ∧ (run {} [y1]).1.account = 2000000000 := by decide
-- The least of the three: Part I tax of $1 million caps the addition.
example : ({ y1 with partITax := 100000000 } : Year).addition = 100000000 := by decide

-- Year 2: a $15 million capital gains dividend and $5 million of redemptions out of $50 million of shares, with $3
-- million of unrealized gains: capital gains redemptions of 5/55 × ($20 million + $3 million) = $2,090,909.09; the
-- refund is 14% of $17,090,909.09: $2,392,727.27, within the $2.8 million account.
def y2 : Year :=
  { taxableIncome := 0, taxedCapitalGains := 0, partITax := 0, electedDividends := 1500000000,
    redemptions := 500000000, shareValue := 5000000000, costAmounts := 4700000000 }
example : y2.capitalGainsRedemptions 280000000 = 209090909 := by decide
example : (run {} [y1, y2]).2 = [⟨0, 0⟩, ⟨1500000000, 239272727⟩] := by decide
example : (run {} [y1, y2]).1.onHand = 40727273 := by decide
-- The dividend account is now negative: $20 million less $15 million less 100/14 of the refund.
example : (run {} [y1, y2]).1.account = -1209090907 := by decide
-- Year 3: a further $10 million elected is not a capital gains dividend (it is an ordinary dividend), and earns no refund.
def y3 : Year :=
  { taxableIncome := 0, taxedCapitalGains := 0, partITax := 0, electedDividends := 1000000000,
    shareValue := 5000000000, costAmounts := 4700000000 }
example : (run {} [y1, y2, y3]).2.getLast? = some ⟨0, 0⟩ := by decide
-- A dividend above the account in year 2 ($25 million against $20 million): only $20 million qualifies.
example : ((run {} [y1, { y2 with electedDividends := 2500000000 }]).2.getLast?.map (·.capitalGainsDividend)) =
    some 2000000000 := by decide
-- The refund is capped at the account: $40 million of dividends would call for $5.6 million.
example : y2.refund 4000000000 280000000 = 280000000 := by decide
-- No redemptions: none. Unrealized losses large enough make the formula negative: none.
example : y3.capitalGainsRedemptions 280000000 = 0 ∧
    ({ y2 with costAmounts := 8000000000 } : Year).capitalGainsRedemptions 280000000 = 0 := by decide
-- Conservation over the three years.
example : (run {} [y1, y2, y3]).1.refunds + (run {} [y1, y2, y3]).1.onHand = 280000000 := by decide

-- (5.2): 6% of a $1 million dividend to non-residents: (5.1) applies; 5%: it does not.
example : tcpApplies 100000000 6000000 = true ∧ tcpApplies 100000000 5000000 = false := by decide
-- TCP gains balance of $3 million less $1 million of losses; a shareholder receiving a quarter of the dividend.
example : tcpBalance 300000000 0 100000000 0 = 200000000 ∧ proRata 200000000 25000000 100000000 = 50000000 := by decide

example : (explain fund).conclusion = true := by decide

end Canteen.Tests.MutualFundCorporations
