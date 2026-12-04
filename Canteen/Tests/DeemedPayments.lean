import Canteen.ITA.S214.DeemedPayments

/-!
# Tests: amounts deemed paid to non-residents, section 214

Constructed examples.
-/

namespace Canteen.Tests.DeemedPayments

open Canteen Canteen.ITA Canteen.ITA.DeemedPayments

-- (3)(a): a $10,000 shareholder benefit to a US parent, a dividend at the 5% treaty rate.
example : (deemedPayment .shareholderBenefit 1000000 (nonArmsLength := true) (treatyRate := some 5)).tax = 50000 := by
  decide
-- (15)(a): a guarantee fee is interest: none to an arm's length lender, 25% to the parent.
example : (deemedPayment .guaranteeFee 1000000).tax = 0 := by decide
example : (deemedPayment .guaranteeFee 1000000 (nonArmsLength := true)).tax = 250000 := by decide

-- (3)(f): trust income for a year ending 2025-12-31.
example : trustPaymentDay none ⟨2025, 12, 31⟩ false = ⟨2026, 3, 31⟩ := by decide
example : trustPaymentDay (some ⟨2026, 1, 15⟩) ⟨2025, 12, 31⟩ false = ⟨2026, 1, 15⟩ := by decide
example : trustPaymentDay (some ⟨2026, 6, 1⟩) ⟨2025, 12, 31⟩ false = ⟨2026, 3, 31⟩ := by decide
example : trustPaymentDay (some ⟨2026, 1, 15⟩) ⟨2025, 12, 31⟩ true = ⟨2025, 12, 31⟩ := by decide

-- A deep discount note: issued 2020-01-01 at $9,000 for $10,000 principal, 2% interest, a 4.5% yield.
def deep : Obligation :=
  { issuerResident := true, issued := ⟨2020, 1, 1⟩, issuePrice := 900000, principal := 1000000, yieldBp := 450,
    couponBp := 200 }
example : deep.excluded = false := by decide
-- Sold by a non-resident to a resident for $9,600 with $150 accrued: $600 of discount and $150 of interest.
def sale : Transfer := { obligation := deep, date := ⟨2025, 1, 1⟩, price := 960000, accrued := 15000 }
example : sale.deemedInterest = 75000 := by decide
-- (8)(c): issued at 98% with a 2.4% yield: excluded, so only the accrued interest.
def near : Obligation := { deep with issuePrice := 980000, yieldBp := 240 }
example : near.excluded = true ∧ ({ sale with obligation := near } : Transfer).deemedInterest = 15000 := by decide
-- But a yield above 4/3 of the coupon is not.
example : ({ near with yieldBp := 270 } : Obligation).excluded = false := by decide
-- (7.1): bought from a resident for $9,500 and sold back for $9,700: $200.
example : ({ sale with roundTripFrom := some 950000, price := 970000 } : Transfer).deemedInterest = 20000 := by decide
-- To another non-resident: nothing.
example : ({ sale with toResident := false } : Transfer).deemedInterest = 0 := by decide
-- (10): acquired from a resident on 2024-01-01: 366 of the 1,827 days since issue.
example : ({ sale with acquiredFromResident := some ⟨2024, 1, 1⟩ } : Transfer).liablePart 1000000 = 200328 := by decide

example : (explain sale).conclusion = true := by decide

end Canteen.Tests.DeemedPayments
