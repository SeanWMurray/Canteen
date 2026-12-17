import Canteen.ITA.S12.PrescribedDebtAccrual

/-!
# Tests: deemed interest on prescribed debt obligations, 12(9) and Regulation 7000

Constructed examples.
-/

namespace Canteen.Tests.PrescribedDebtAccrual

open Canteen Canteen.ITA Canteen.ITA.PrescribedDebtAccrual

-- A holding company buys a stripped coupon paying $100,000 in three years for $86,383.75: the yield is 5% a year.
def coupon : List Payment := [⟨3, 100000_00⟩]
example : rateFor coupon 86383_75 = 50000 := by decide
-- It accrues $4,319.19, $4,535.15 and $4,761.91 over the three years: $13,616.25, the discount.
def strip : Obligation := { kind := .strip, base := 86383_75, schedules := [coupon] }
example : strip.deemed 1 = 4319_19 ∧ strip.deemed 2 = 4535_15 ∧ strip.deemed 3 = 4761_91 := by decide

-- A zero-coupon note bought for $90,000, maturing at $100,000 in two years, or retractable after one at $95,000: the
-- retraction gives the higher rate (about 5.56% against 5.41%), which (2)(a) uses.
def zero : Obligation := { kind := .noStipulatedInterest, base := 90000_00,
                           schedules := [[⟨2, 100000_00⟩], [⟨1, 95000_00⟩]] }
-- The first year accrues $4,999.96 (the $5,000 gain, less rounding).
example : zero.rate = 55555 := by decide
example : zero.deemed 1 = 4999_96 := by decide

-- (c): a corporate bond with interest of 1% then 9%, principal $100,000: the year-one deemed amount is the greater of
-- the $1,000 payable and the compound amount (at about 4.9%), $4,904.21.
def stepUp : Obligation := { kind := .risingInterest false false, base := 100000_00, maxInterest := 1000_00,
                             schedules := [[⟨1, 1000_00⟩, ⟨2, 109000_00⟩]] }
example : stepUp.deemed 1 = 4904_21 := by decide
-- A Canada Savings Bond-style step-up issued by a government: not prescribed.
example : ({ stepUp with kind := .risingInterest true true } : Obligation).deemed 1 = 0 := by decide
-- (d): a linked note whose interest depends on later index returns: the maximum that could be payable, $8,000.
def linked : Obligation := { kind := .contingent, base := 100000_00, schedules := [], maxInterest := 8000_00 }
example : linked.deemed 1 = 8000_00 := by decide
-- An indexed debt obligation is never prescribed.
example : ({ strip with indexed := true } : Obligation).deemed 1 = 0 := by decide

example : (explain strip 1).conclusion = true := by decide

end Canteen.Tests.PrescribedDebtAccrual
