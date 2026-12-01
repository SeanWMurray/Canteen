import Canteen.ITA.S110_1.CorporateDonations

/-!
# Tests: a corporation's charitable gifts (110.1(1)(a))

Opco has $100,000 of income in 2025. Constructed examples.
-/

namespace Canteen.Tests.CorporateDonations

open Canteen Canteen.ITA Canteen.ITA.CorporateDonations

def opco (gifts : List Gift) : Facts := { taxationYear := 2025, income := 10000000, gifts }

-- A $50,000 gift: all deducted.
example : deduction (opco [⟨2025, 5000000⟩]) = 5000000 := by decide
-- $120,000 of gifts: 75% of income, $75,000; $45,000 carries forward.
example : deduction (opco [⟨2025, 12000000⟩]) = 7500000 ∧ carriedForward (opco [⟨2025, 12000000⟩]) = 4500000 := by decide
-- A gift of shares with a $40,000 taxable capital gain lifts the limit by a quarter of it: $85,000.
example : limit { opco [] with giftGains := 4000000 } = 8500000 := by decide
-- Never more than income, however large the gains.
example : limit { opco [] with giftGains := 100000000 } = 10000000 := by decide
-- A gift from 2020 is still available in 2025; one from 2019 has expired.
example : availableTotal (opco [⟨2020, 1000000⟩, ⟨2019, 1000000⟩]) = 1000000 := by decide
-- A gift of a later year does not count yet.
example : availableTotal (opco [⟨2026, 1000000⟩]) = 0 := by decide
-- No income, no deduction.
example : deduction { opco [⟨2025, 5000000⟩] with income := 0 } = 0 := by decide

-- 110.1(1)(c): a $200,000 certified painting given to a designated museum: deducted in full, beyond the income limit,
-- with $50,000 of ordinary gifts.
example : deduction { opco [⟨2025, 5000000⟩] with culturalGifts := [⟨2025, 20000000⟩] } = 25000000 := by decide
-- 110.1(1)(d): ecological gifts carry ten years: one from 2016 still counts in 2025; one from 2014 does not.
example : uncapped { opco [] with ecologicalGifts := [⟨2016, 3000000⟩, ⟨2014, 3000000⟩] } = 3000000 := by decide
-- A cultural gift from 2019 has expired (five years).
example : uncapped { opco [] with culturalGifts := [⟨2019, 3000000⟩] } = 0 := by decide

-- 110.1(1.2): control of Opco was acquired in 2024: its 2023 gift is no longer deductible; a 2024 gift is.
example : deduction { opco [⟨2023, 3000000⟩, ⟨2024, 2000000⟩] with controlAcquired := some 2024 } = 2000000 := by decide

end Canteen.Tests.CorporateDonations
