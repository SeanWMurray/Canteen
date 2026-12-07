import Canteen.ITA.S12_2.PolicyAccrual

/-!
# Tests: 12.2(1), (5), (8), (10) to (13)

Constructed examples.
-/

namespace Canteen.Tests.PolicyAccrual

open Canteen Canteen.ITA Canteen.ITA.PolicyAccrual

-- 12.2(1): a corporation's non-exempt policy accrues; an exempt one, or a prescribed annuity, does not.
example : ({} : Interest).accrues = true ∧ ({ exempt := true } : Interest).accrues = false := by decide
example : ({ prescribedAnnuity := true } : Interest).accrues = false := by decide

-- 12.2(11): a policy issued March 15, 2020: anniversary days March 14, 2021, 2022, ...; one falls in 2025.
example : anniversary ⟨2020, 3, 15⟩ 0 = ⟨2021, 3, 14⟩ ∧ anniversary ⟨2020, 3, 15⟩ 4 = ⟨2025, 3, 14⟩ := by decide
example : anniversariesIn ⟨2020, 3, 15⟩ ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ 10 = [⟨2025, 3, 14⟩] := by decide
-- A corporation with a June 30 year-end: the anniversary in its year to June 30, 2025 is March 14, 2025.
example : anniversariesIn ⟨2020, 3, 15⟩ ⟨2024, 7, 1⟩ ⟨2025, 6, 30⟩ 10 = [⟨2025, 3, 14⟩] := by decide

-- 12.2(1): an accumulating fund of $130,000 over a $100,000 basis: $30,000, and the basis becomes $130,000.
example : inclusion {} 100000_00 [130000_00] = 30000_00 ∧ accrue 100000_00 [130000_00] = (30000_00, 130000_00) := by decide
-- Two anniversary days (a short year bracketing two): $30,000, then $5,000 more.
example : inclusion {} 100000_00 [130000_00, 135000_00] = 35000_00 := by decide
-- A fund below the basis: nothing; an exempt policy: nothing.
example : inclusion {} 100000_00 [90000_00] = 0 ∧ inclusion { exempt := true } 100000_00 [130000_00] = 0 := by decide

-- 12.2(5): an annuity whose payments and other subtractions ($80,000) exceed its additions ($70,000): $10,000.
example : annuityRecapture true 80000_00 70000_00 = 10000_00 ∧ annuityRecapture false 80000_00 70000_00 = 0 := by decide

-- 12.2(8): a $12,000 premium on a 1988 annuity, $5,000 of it fixed before 1990: $7,000 buys a separate contract.
example : separateContractPremium 12000_00 5000_00 = 7000_00 := by decide
-- 12.2(10): a term rider added in 1995 to a 1985 non-exempt policy: separate; an accidental death rider: not.
example : riderSeparate true false false = true ∧ riderSeparate true false true = false := by decide

example : (explain {} 100000_00 [130000_00]).conclusion = true := by decide

end Canteen.Tests.PolicyAccrual
