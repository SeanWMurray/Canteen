import Canteen.ITA.S13.ReacceleratedIncentive

/-!
# Tests: the 1100(2) adjustment with A.1 and B.1, A by class and year, and the half-year exempt classes

Constructed examples.
-/

namespace Canteen.Tests.ReacceleratedIncentive

open Canteen Canteen.ITA Canteen.ITA.ReacceleratedIncentive

-- A corporation buys $100,000 of new equipment (Class 8) in March 2025: RIIP, A.1 1/2, so the UCC counts as $150,000
-- and it may claim $30,000 (rather than $10,000 under the half-year rule).
def press : Property := { cost := 100000_00, acquired := ⟨2025, 3, 1⟩ }
def y2025 : Facts := { cls := "8", year := 2025, ucc := 100000_00, properties := [press] }
example : d1 y2025 = 100000_00 ∧ a1 y2025 = (1, 2) ∧ adjusted y2025 = 150000_00 ∧ maximum y2025 = 30000_00 := by decide
-- Available for use only in 2030: A.1 is nil, but as RIIP it is outside C, so no half-year rule: $20,000.
example : maximum { y2025 with year := 2030 } = 20000_00 := by decide
-- After 2033 it is no longer RIIP: the half-year rule applies, $10,000.
example : maximum { y2025 with year := 2034 } = 10000_00 := by decide
-- Used equipment from a related company that had depreciated it: not RIIP, half-year rule, $10,000.
example : maximum { y2025 with properties := [{ press with depreciatedBefore := true, rolledOrRelated := true }] } =
    10000_00 := by decide
-- Depreciated by an arm's length seller (condition (ii) met): still RIIP.
example : maximum { y2025 with properties := [{ press with depreciatedBefore := true }] } = 30000_00 := by decide

-- A zero-emission truck (Class 54, $60,000) in 2025: A.1 2 1/3, so the whole cost is claimed.
def truck : Facts := { cls := "54", year := 2025, ucc := 60000_00,
                       properties := [{ cost := 60000_00, acquired := ⟨2025, 5, 1⟩ }] }
example : adjusted truck = 200000_00 ∧ maximum truck = 60000_00 := by decide

-- Clean energy equipment (Class 43.1, $100,000) available in 2031: A.1 1 1/2, so $250,000 at 30%: $75,000.
def solar : Facts := { cls := "43.1", year := 2031, ucc := 100000_00,
                       properties := [{ cost := 100000_00, acquired := ⟨2029, 6, 1⟩ }] }
example : maximum solar = 75000_00 := by decide

-- Class 10: $40,000 of RIIP and a $5,000 used vehicle from a related person, with $50,000 of dispositions; opening UCC
-- $100,000. E.1 is $45,000, so B.1 is nil, and C is nil: $95,000 at 30%, $28,500.
def used : Property := { cost := 5000_00, acquired := ⟨2025, 2, 1⟩, depreciatedBefore := true, rolledOrRelated := true }
def fleet : Facts := { cls := "10", year := 2025, ucc := 95000_00, reductions := 50000_00,
                       properties := [{ cost := 40000_00, acquired := ⟨2025, 2, 1⟩ }, used] }
example : e fleet = 45000_00 ∧ b1 fleet = 0 ∧ c fleet = 0 ∧ maximum fleet = 28500_00 := by decide

-- AIIP in Class 50 (computer equipment) acquired in June 2024: A 9/11 under (c.3), so $11,000 is claimed in full.
def laptops : Facts := { cls := "50", year := 2024, ucc := 11000_00,
                         properties := [{ cost := 11000_00, acquired := ⟨2024, 6, 1⟩ }] }
example : a laptops = (9, 11) ∧ maximum laptops = 11000_00 := by decide
-- Acquired in March 2024, before the budget: A is nil after 2023, and as AIIP it is outside C: 55%, $6,050.
example : maximum { laptops with properties := [{ cost := 11000_00, acquired := ⟨2024, 3, 1⟩ }] } = 6050_00 := by
  decide

-- Class 52 is exempt from the half-year rule even for used property.
example : c { cls := "52", year := 2025, ucc := 1000_00,
              properties := [{ cost := 1000_00, acquired := ⟨2025, 1, 1⟩, depreciatedBefore := true,
                               rolledOrRelated := true }] } = 0 := by decide

example : (explain y2025).conclusion = true := by decide

end Canteen.Tests.ReacceleratedIncentive
