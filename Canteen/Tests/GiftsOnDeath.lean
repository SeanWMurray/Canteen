import Canteen.ITA.S118_1.GiftsOnDeath

/-!
# Tests: gifts on death, and when a gift can be claimed (118.1(4.1) to (5.2))

An individual dies in 2025; the estate is a graduated rate estate in 2025 to 2027. Constructed examples.
-/

namespace Canteen.Tests.GiftsOnDeath

open Canteen Canteen.ITA Canteen.ITA.GiftsOnDeath

def gre (y : Nat) : Bool := 2025 ≤ y && y ≤ 2027

-- A gift by will of shares the estate inherited, transferred in 2026: a graduated rate estate gift. The deceased may
-- claim it in 2025 or 2024 (not 2023); the estate in 2026 to 2031, or in its earlier graduated year 2025.
def bequest : Gift := { maker := .will, year := 2026 }
example : bequest.greGift = true := by decide
example : bequest.individualMayClaim 2025 2025 = true ∧ bequest.individualMayClaim 2025 2024 = true ∧ bequest.individualMayClaim 2025 2023 = false := by decide
example : bequest.estateMayClaim 2031 gre = true ∧ bequest.estateMayClaim 2025 gre = true ∧ bequest.estateMayClaim 2032 gre = false := by decide
-- (5.2): an RRSP's designated beneficiary is a charity: a graduated rate estate gift, claimable on the final return.
example : ({ maker := .designated, year := 2025 } : Gift).individualMayClaim 2025 2025 = true := by decide
-- Transferred more than 60 months after the death: only the estate can claim it, in that year or the next five.
example : ({ bequest with year := 2031, within60Months := false } : Gift).individualMayClaim 2025 2025 = false ∧
    ({ bequest with year := 2031, within60Months := false } : Gift).estateMayClaim 2031 gre = true := by decide
-- A living gift in the year of death: claimable in 2025 or 2024; a gift in 2020: 2020 to 2025.
example : ({ maker := .individual, year := 2025 } : Gift).individualMayClaim 2025 2024 = true := by decide
example : ({ maker := .individual, year := 2020 } : Gift).individualMayClaim 2025 2025 = true ∧
    ({ maker := .individual, year := 2020 } : Gift).individualMayClaim 2025 2019 = false := by decide

end Canteen.Tests.GiftsOnDeath
