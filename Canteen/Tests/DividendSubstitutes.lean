import Canteen.ITA.S183_1.DividendSubstitutes

/-!
# Tests: tax on dividend substitutes, Part II.1, 183.1

Constructed examples.
-/

namespace Canteen.Tests.DividendSubstitutes

open Canteen Canteen.ITA Canteen.ITA.DividendSubstitutes

def listed : Corporation := { publicCorporation := true }
example : listed.subject = true ∧ ({ listed with mutualFund := true } : Corporation).subject = false ∧
    ({ publicCorporation := false, residentTraded := true } : Corporation).subject = true ∧
    ({ publicCorporation := false } : Corporation).subject = false := by decide

-- (2): a listed company skips its usual $2 million dividend and has a related dealer buy shares from individual
-- shareholders for $2 million, with that purpose: $900,000 of tax.
def buy : Payment := { proceeds := 200000000, substitutePortion := 200000000, purpose := true }
example : tax listed buy = 90000000 := by decide
-- No such purpose (an ordinary buyback): nothing.
example : tax listed { buy with purpose := false } = 0 := by decide
-- A mutual fund corporation: nothing.
example : tax { listed with mutualFund := true } buy = 0 := by decide

-- (3): after a stock dividend of $1 per share on shares worth $20, it buys back shares with $5 million of paid-up
-- capital for $8 million: the $3 million premium is a substitute: $1.35 million of tax.
def stock : Payment := { proceeds := 800000000, afterStockDividend := true, paidUpCapital := 500000000, purpose := true }
example : stock.substitute = 300000000 ∧ tax listed stock = 135000000 := by decide

-- (4): shares bought for $10.5 million cum a declared $500,000 dividend: $500,000 is a substitute.
example : tax listed { proceeds := 1050000000, declaredDividendPart := 50000000, purpose := true } = 22500000 := by
  decide

-- (7): the gain is not eligible for the capital gains exemption.
example : exemptionDenied listed buy = true ∧ exemptionDenied listed { buy with purpose := false } = false := by
  decide

example : (explain listed buy).conclusion = true := by decide

end Canteen.Tests.DividendSubstitutes
