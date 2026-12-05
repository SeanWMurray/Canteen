import Canteen.ITA.S128_1.CorporateImmigration

/-!
# Tests: 128.1(1)(a), (c.1) to (c.3), (1.1), (1.2), (2) and (3)

Constructed examples.
-/

namespace Canteen.Tests.CorporateImmigration

open Canteen Canteen.ITA Canteen.ITA.CorporateImmigration

example : yearEnds true = true ∧ trustDisposes true = false ∧ trustDisposes false = true := by decide

-- (c.1): a US company continued into Ontario owns shares of a Canadian subsidiary worth $1,000,000 with $100,000 of
-- paid-up capital: a $900,000 dividend; if they are unprotected taxable Canadian property costing $400,000, the $600,000
-- gain comes off: $300,000.
def sub : CanadianShare := { fairMarketValue := 1000000_00, paidUpCapital := 100000_00 }
example : sub.dividend = 900000_00 := by decide
example : { sub with costAmount := 400000_00, taxableUnprotected := true }.dividend = 300000_00 := by decide
-- (1.2): a partnership owns 1,000 shares; a member's interest is worth $30 of $100: 300 shares.
example : throughConduit 1000 30_00 100_00 = 300 := by decide

-- (2): property costing $5,000,000, debts $1,000,000; common worth $3,000,000 with $1 of paid-up capital, preferred worth
-- $1,000,000 with $1,500,000.
def common : ShareClass := { fairMarketValue := 3000000_00, paidUpCapital := 1_00, issued := 100 }
def prefs : ShareClass := { fairMarketValue := 1000000_00, paidUpCapital := 1500000_00, issued := 1000 }
def co : Immigrant := { propertyCost := 5000000_00, debts := 1000000_00, elects := true, classes := [common, prefs] }
-- Net cost $4,000,000; the common's share $3,000,000, the preferred's $1,000,000.
example : co.target common = 3000000_00 ∧ co.target prefs = 1000000_00 := by decide
-- Elected: common up to $3,000,000 (a $2,999,999 dividend); preferred down to $1,000,000.
example : co.newPaidUpCapital common = 3000000_00 ∧ co.dividend common = 2999999_00 := by decide
example : co.newPaidUpCapital prefs = 1000000_00 ∧ co.dividend prefs = 0 := by decide
-- (c.2)(ii): a holder of 25 of the 100 commons: a quarter; none to a parent of which it is a foreign affiliate.
example : co.holderDividend common 25 false = 749999_75 ∧ co.holderDividend common 25 true = 0 := by decide
-- Not elected: the common stays at $1; the preferred still comes down.
example : { co with elects := false }.newPaidUpCapital common = 1_00 := by decide
example : { co with elects := false }.newPaidUpCapital prefs = 1000000_00 := by decide

-- (3)(a): $200,000 of 84(3) dividends that would have been $2,200,000 without the (2) addition of $2,999,999: the
-- $2,000,000 difference comes back off.
def fix : Correction := { dividends := 200000_00, dividendsWithout2 := 2200000_00, added := 2999999_00, deducted := 0 }
example : fix.apply 3000000_00 = 1000000_00 := by decide

-- (c.3): parent-controlled, $10,000,000 of paid-up capital, $14,000,000 of affiliates: all $10,000,000 ground and a
-- $4,000,000 Part XIII dividend, three quarters to a parent holding 75%.
def push : Pushdown := { paidUpCapital := 10000000_00, affiliateValue := 14000000_00, parentControlled := true }
example : push.grind = 10000000_00 ∧ push.dividend = 4000000_00 ∧ push.parentDividend 75 100 = 3000000_00 := by decide
-- A class with $2,500,000 of the paid-up capital: $2,500,000 ground.
example : push.classGrind 2500000_00 = 2500000_00 := by decide
-- Affiliates of $6,000,000: $6,000,000 ground, no dividend.
example : { push with affiliateValue := 6000000_00 }.grind = 6000000_00 ∧
    { push with affiliateValue := 6000000_00 }.dividend = 0 := by decide
-- Not parent-controlled: neither.
example : { push with parentControlled := false }.grind = 0 := by decide

example : (explain co).conclusion = true := by decide

end Canteen.Tests.CorporateImmigration
