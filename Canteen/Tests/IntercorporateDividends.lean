import Canteen.ITA.S55.IntercorporateDividends

/-!
# Tests: intercorporate dividends (112(1), 55(2))

Holdco owns Opco, which has $300,000 of safe income. Before Holdco sells Opco to an unrelated
buyer, Opco pays Holdco a $1,000,000 dividend to reduce the gain on the sale. Constructed examples.
-/

namespace Canteen.Tests.IntercorporateDividends

open Canteen Canteen.ITA Canteen.ITA.IntercorporateDividends

def preSale : Facts :=
  { description := "the dividend from Opco before the sale", amount := 100000000, reducesGain := .judged "J-55" true,
    safeIncome := 30000000, unrelatedEvents := [.dispositionOfPayerShares] }

-- The $700,000 over safe income is a capital gain, not a dividend; $300,000 is deducted.
example : subsection55_2.holds preSale = true := by decide
example : caught preSale = 70000000 ∧ gain preSale = 70000000 ∧ deduction preSale = 30000000 := by decide
#guard (rule.explain preSale).reliesOn == ["J-55"]
-- Within safe income: none of it.
example : caught { preSale with amount := 20000000 } = 0 ∧ deduction { preSale with amount := 20000000 } = 20000000 := by decide
-- If reducing the gain was not one of the purposes, none of it; but that rests on J-55.
example : caught { preSale with reducesGain := .judged "J-55" false } = 0 := by decide
#guard (rule.explain { preSale with reducesGain := .judged "J-55" false }).reliesOn == ["J-55"]
-- (b)(ii): a purpose to reduce a share's value, on a share held as capital property.
example : caught { preSale with reducesGain := .fact false, reducesValueOrIncreasesCost := .judged "J-COST" true } = 70000000 := by
  decide
-- (b)(ii) does not reach a redemption dividend.
example : caught { preSale with onRedemption := true, reducesGain := .fact false, reducesValueOrIncreasesCost := .fact true } = 0 := by
  decide

-- A redemption: on its own, within the related-party exception (55(3)(a)).
def redemption : Facts := { preSale with onRedemption := true, unrelatedEvents := [] }
example : caught redemption = 0 := by decide
-- With an unrelated buyer of Opco's shares in the series, caught: added to the proceeds of the redeemed shares.
example : proceedsAddition { redemption with unrelatedEvents := [.dispositionOfPayerShares] } = 70000000 ∧
    gain { redemption with unrelatedEvents := [.dispositionOfPayerShares] } = 0 := by decide
-- A butterfly (55(3)(b)).
example : caught { preSale with butterfly := true } = 0 := by decide
-- From a non-resident corporation: no 112(1) deduction, so 55(2) does not apply either.
example : caught { preSale with payer := .other } = 0 ∧ deduction { preSale with payer := .other } = 0 := by decide
-- From a resident corporation the recipient controls (112(1)(b)).
example : deduction { preSale with payer := .residentControlled, amount := 20000000 } = 20000000 := by decide

/-! ## Read-back -/

#guard ((rule.explain preSale).render.splitOn "\n" |>.drop 6) ==
  ["7. Therefore subsection 55(2) applies. [ITA 55(2)]",
   "8. So $700,000.00, the excess over safe income of $300,000.00, is deemed not to be a dividend, but a gain from the disposition of a capital property. [ITA 55(2)(a), (c)]",
   "9. The recipient deducts the remaining $300,000.00 under subsection 112(1). [ITA 112(1)]"]

/-! ## The rest of section 55 -/

-- 55(2): if Part IV tax on $200,000 of the dividend is not refunded in the series, that part stays a dividend:
-- $500,000 is caught, not $700,000.
example : caught { preSale with partIVUnrefunded := 20000000 } = 50000000 := by decide
-- (2.1)(a): a 112(2) deduction (a dividend from a non-resident corporation carrying on business in Canada) brings
-- 55(2) in too.
example : caught { preSale with payer := .other, otherDeduction := true } = 70000000 := by decide
-- (2.1)(b)(ii)(A) and (B) separately.
example : caught { preSale with reducesGain := .fact false, reducesValue := .judged "J-VAL" true } = 70000000 := by decide
example : caught { preSale with reducesGain := .fact false, increasesCost := .fact true } = 70000000 := by decide
-- (2.5): a $1,000,000 dividend on a share worth $800,000 that is worth $50,000 after: the value before is deemed
-- $1,000,000, a $950,000 reduction.
example : valueReduction { preSale with valueBefore := some 80000000, valueAfter := some 5000000 } = some 95000000 := by decide
-- 55(2.2): a stock dividend of shares worth $1,000,000 with a $10 paid-up capital increase counts at $1,000,000;
-- (2.3) takes the $300,000 of safe income out as a separate dividend and uses it up.
def stockDiv : Facts := { preSale with amount := 1000, stock := some ⟨1000, 100000000⟩ }
example : amount55 stockDiv = 100000000 ∧ caught stockDiv = 70000000 ∧ safeIncomeAfter stockDiv = 0 := by decide
-- 55(3.01)(f): an unrelated person's subscription for shares for money, redeemed before the dividend, is not an
-- increase in interest for 55(3)(a): the redemption dividend stays within the related-party exception.
def subscribed : Facts := { redemption with events := [⟨.increaseInInterest, ⟨2025, 3, 1⟩, some .issuedForMoneyAndRedeemed⟩] }
example : caught subscribed = 0 := by decide
-- But the same exemption cannot reach a disposition of the payer's shares.
example : caught { redemption with events := [⟨.dispositionOfPayerShares, ⟨2025, 3, 1⟩, some .issuedForMoneyAndRedeemed⟩] } = 70000000 := by decide
-- 55(3.01)(h): a wind-up of a wholly-owned subsidiary under 88(1) is not an increase in interest.
example : caught { redemption with events := [⟨.increaseInPayerInterest, ⟨2025, 3, 1⟩, some .whollyOwnedWindUpOrAmalgamation⟩] } = 0 := by decide
-- 55(4): related only by an arrangement made so that 55(2) would not apply: no related-party exception.
example : caught { redemption with arrangedRelationship := .judged "J-55(4)" true } = 70000000 := by decide
#guard (rule.explain { redemption with arrangedRelationship := .judged "J-55(4)" true }).reliesOn.contains "J-55"
-- 55(1) "safe-income determination time": an unrelated sale agreed on 2025-03-01, the dividend on 2025-04-15: immediately
-- after the agreement; with no such event, immediately before the dividend.
example : safeIncomeDeterminationTime [⟨2025, 5, 1⟩, ⟨2025, 3, 1⟩] ⟨2025, 4, 15⟩ = (⟨2025, 3, 1⟩, true) := by decide +kernel
example : safeIncomeDeterminationTime [] ⟨2025, 4, 15⟩ = (⟨2025, 4, 15⟩, false) := by decide +kernel

end Canteen.Tests.IntercorporateDividends
