import Canteen.ITA.S53.ShareCostBase

/-!
# Tests: the adjusted cost base of a share (53(1)(c), (d.3), (n), 53(2)(a), (b), (f.1))

Constructed examples.
-/

namespace Canteen.Tests.ShareCostBase

open Canteen Canteen.ITA Canteen.ITA.ShareCostBase

-- 53(1)(c): Holdco owns all of Opco's common shares (cost $100) and preferred shares (cost $500,000) and contributes
-- $200,000 of capital; the commons' value rises by $200,000 and the preferreds' not at all: all $200,000 goes to the
-- commons.
def toCommons : Contribution := { amount := 20000000, shareIncrease := 20000000, allSharesIncrease := 20000000 }
example : toCommons.added = 20000000 := by decide
-- Split between two classes, $150,000 and $50,000 of the increase: $50,000 to the second class.
example : ({ toCommons with shareIncrease := 5000000 } : Contribution).added = 5000000 := by decide
-- $40,000 of it benefits the contributor's daughter, who owns other shares: only $160,000 counts.
example : ({ toCommons with benefitToRelated := 4000000 } : Contribution).added = 16000000 := by decide
-- A loan, or property transferred under a section 85 election, adds nothing.
example : ({ toCommons with kind := .loan } : Contribution).added = 0 := by decide
example : ({ toCommons with kind := .section85 } : Contribution).added = 0 := by decide

-- The commons with the contribution, a $3,000 valuation for a sale, and a specified shareholder's $7,000 of
-- non-deductible land carrying costs: $100 + $200,000 + $3,000 + $7,000 = $210,100.
def commons : Share :=
  { cost := 10000, contributions := [toCommons], valuationCosts := 300000, specifiedShareholder := true, landExpenses := 700000 }
example : commons.adjustedCostBase = 21010000 := by decide
-- Not a specified shareholder: the land costs do not count.
example : ({ commons with specifiedShareholder := false } : Share).adjustedCostBase = 20310000 := by decide

-- 53(2)(a)(ii): a $250,000 return of paid-up capital, $30,000 of it an 84(4) dividend: $220,000 comes off; the rest of
-- the base is nil, and no gain.
def returned : Share := { commons with pucReturns := [{ amount := 25000000, deemedDividend := 3000000, received := 20260301 }] }
example : returned.deductions = 22000000 := by decide
example : returned.adjustedCostBase = 0 ∧ returned.negativeGain = 990000 := by decide
-- 40(3): the $9,900 excess is a gain (and 53(1)(a) adds it back).
example : (explain returned).conclusion = true := by decide

-- 53(2)(b): a foreign affiliate's return of capital in 2026: only if it is a qualifying return of capital.
def fa : Share := { cost := 50000000, issuer := .foreignAffiliate, pucReturns := [{ amount := 10000000, received := 20260115 }] }
example : fa.adjustedCostBase = 50000000 := by decide
example : ({ fa with pucReturns := [{ amount := 10000000, received := 20260115, qualifying := true }] } : Share).adjustedCostBase = 40000000 := by decide
-- Received in 2010: it reduces the base whatever it is.
example : ({ fa with pucReturns := [{ amount := 10000000, received := 20100115 }] } : Share).adjustedCostBase = 40000000 := by decide
-- Another non-resident corporation: every return of paid-up capital counts.
example : ({ fa with issuer := .otherNonResident } : Share).adjustedCostBase = 40000000 := by decide

-- 53(2)(f.1): $80,000 contributed to a joint exploration corporation, $60,000 of it an agreed portion of its Canadian
-- exploration expense renounced to the contributor: added $80,000, deducted $60,000.
def jec : Contribution := { amount := 8000000, shareIncrease := 1, allSharesIncrease := 1, agreedPortion := 6000000 }
example : ({ cost := 0, contributions := [jec] } : Share).adjustedCostBase = 2000000 := by decide

end Canteen.Tests.ShareCostBase
