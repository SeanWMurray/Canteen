import Canteen.ITA.S191.ExcludedDividends

/-!
# Tests: excluded dividends, substantial interest and 191.3 transfers, sections 191 and 191.3

Constructed examples. Class 1 voting common, class 2 voting preferred; person 5 an investor, 6 their spouse.
-/

namespace Canteen.Tests.ExcludedDividends

open Canteen Canteen.ITA Canteen.ITA.ExcludedDividends

-- $1,000,000 of shares: $700,000 of common (70 votes), $300,000 of preferred (30 votes).
def preferredHeld : List Share :=
  [{ holder := 1, cls := 1, value := 70000000, votes := 70 },
   { holder := 5, cls := 2, value := 30000000, votes := 30, preferredLike := true }]
-- The investor has 30% of the votes and value, but none of the common: no substantial interest, so Part VI.1 can
-- apply to its preferred dividends.
example : substantialInterest true preferredHeld { id := 5 } = false := by decide
-- Common shares instead: substantial.
def commonHeld : List Share :=
  [{ holder := 1, cls := 1, value := 70000000, votes := 70 }, { holder := 5, cls := 1, value := 30000000, votes := 30 }]
example : substantialInterest true commonHeld { id := 5 } = true := by decide
-- Its spouse holds $200,000 of the common: deemed owned, 2/7 of the common.
def family : List Share :=
  [{ holder := 1, cls := 1, value := 50000000, votes := 70 }, { holder := 6, cls := 1, value := 20000000 },
   { holder := 5, cls := 2, value := 30000000, votes := 30, preferredLike := true }]
example : substantialInterest true family { id := 5, related := [6] } = true := by decide
example : substantialInterest true family { id := 5 } = false := by decide
-- Related to the corporation: substantial regardless; unless acquired mainly to avoid the tax.
example : substantialInterest true preferredHeld { id := 5, relatedToCorporation := true } = true := by decide
example : substantialInterest true commonHeld { id := 5, avoidance := .judged "principal purpose to avoid VI.1" true }
    = false := by decide
-- (3)(d): a widely held partnership has none.
example : substantialInterest true commonHeld { id := 5, unrelatedEntity := true } = false := by decide
-- (1)(d): a mortgage investment corporation's dividends are always excluded.
example : excluded { mic := true } preferredHeld { id := 5 } = true := by decide
example : excluded {} preferredHeld { id := 5 } = false := by decide

-- (4): freeze shares issued for $1,000,000 of common, redeemable at $1,000,000; redeemed for that, a deemed dividend of
-- $999,900: all excluded, and deductible.
def freeze : Specified := { amount := 100000000, valueThen := 100000000, paid := 100000000 }
example : freeze.excludedPart 99990000 = 99990000 ∧ freeze.deductiblePart 99990000 = 99990000 := by decide
-- (5): redeemed for $1,200,000: $200,000 over the specified amount is not covered.
example : ({ freeze with paid := 120000000 } : Specified).covered 119990000 = 99990000 := by decide
-- The redemption amount exceeds the value at issue: no protection.
example : ({ freeze with amount := 120000000 } : Specified).covered 99990000 = 0 := by decide
-- Issued for taxable preferred shares: not excluded, but still deductible.
example : ({ freeze with taxablePreferred := true } : Specified).excludedPart 99990000 = 0 ∧
    ({ freeze with taxablePreferred := true } : Specified).deductiblePart 99990000 = 99990000 := by decide

-- (6): a 30% partner is deemed paid 30% of a $10,000 dividend.
example : memberDividend 1000000 30 100 = 300000 := by decide
-- 191.3: a sister corporation takes $4,000 of $10,000 of Part VI.1 tax.
example : transferorTax 1000000 400000 = 600000 ∧ transfereeTax 0 400000 = 400000 := by decide

example : (explain {} commonHeld { id := 5 }).conclusion = true := by decide

end Canteen.Tests.ExcludedDividends
