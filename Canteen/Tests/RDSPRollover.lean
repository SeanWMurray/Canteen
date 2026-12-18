import Canteen.ITA.S60_02.RDSPRollover

/-!
# Tests: rolling a parent's registered savings into an RDSP or a trust annuity (60.011, 60.02)

Constructed examples.
-/

namespace Canteen.Tests.RDSPRollover

open Canteen Canteen.ITA Canteen.ITA.RDSPRollover

-- Dev, 34, has a developmental disability and depended on his mother, who dies in 2024 leaving him her $150,000 RRSP as
-- a refund of premiums. $150,000 is contributed to his RDSP by March 1, 2025 and designated: he deducts $150,000.
def rrsp : Proceeds := { amount := 15000000, kind := .refundOfPremiums }
example : eligible .child true = true := by decide
example : deduction true [rrsp] [{ amount := 15000000 }] 0 = 15000000 := by decide
-- Only $90,000 goes in: $90,000 is deducted and $60,000 stays in income.
example : deduction true [rrsp] [{ amount := 9000000 }] 0 = 9000000 := by decide
-- Paid in after the 60 days without the Minister's leave: nothing.
example : deduction true [rrsp] [{ amount := 15000000, inTime := false }] 0 = 0 := by decide

-- Her monthly pension continuing to him is periodic, not eligible proceeds.
example : eligibleProceeds { amount := 2400000, kind := .periodicPension } = 0 := by decide
-- An adult grandchild who was not dependent cannot roll over.
example : eligible .grandchild false = false := by decide

-- A lifetime benefit trust for a mentally infirm widow buys a life annuity in 2024: a qualifying trust annuity.
example : lifetimeBenefitTrust .spouse true false true true true = true := by decide
example : qualifyingAnnuity 2024 70 true false true .life = true := by decide
-- For her 12-year-old grandson's sole-beneficiary trust, a 6-year term certain qualifies; a 10-year one does not.
example : qualifyingAnnuity 2024 12 false true true (.fixed 6) = true := by decide
example : qualifyingAnnuity 2024 12 false true true (.fixed 10) = false := by decide

#guard (explain true [rrsp] [{ amount := 15000000 }] 0).conclusion

end Canteen.Tests.RDSPRollover
