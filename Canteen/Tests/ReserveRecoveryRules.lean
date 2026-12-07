import Canteen.ITA.S20.ReserveRecoveryRules

/-!
# Tests: 20(4.2), (6), (29), 44(1.01), 50(1.1)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.ReserveRecoveryRules

open Canteen Canteen.ITA Canteen.ITA.ReserveRecoveryRules

-- 20(4.2): a $40,000 bad debt on the sale of pre-2017 goodwill (13(39)): $30,000.
example : badDebt14_1 40000_00 true = 30000_00 ∧ badDebt14_1 40000_00 false = 40000_00 := by decide

-- 20(6): an airline's $2,000,000 reserve claimed for unflown tickets, $1,500,000 of fares included for flights after
-- year-end: $1,500,000.
example : foodTransportReserve 2000000_00 1500000_00 = 1500000_00 := by decide

-- 20(29): $90,000 of soft costs denied by 18(3.1) for a building rented out for $60,000 of income in the year: $60,000.
example : softCostDeduction 90000_00 60000_00 = 60000_00 := by decide

-- 44(1.01): a warehouse expropriated on 2019-06-01 with a deadline of 2021-12-31: all 657 days from 2020-03-15 are
-- paused, so a replacement bought on 2022-06-01 is in time; one bought in 2024 is not.
example : pausedDays ⟨2019, 6, 1⟩ ⟨2021, 12, 31⟩ = 657 := by decide
example : inTime ⟨2019, 6, 1⟩ ⟨2021, 12, 31⟩ ⟨2022, 6, 1⟩ = true := by decide
example : inTime ⟨2019, 6, 1⟩ ⟨2021, 12, 31⟩ ⟨2024, 1, 1⟩ = false := by decide
-- A disposition in 2023: no pause.
example : pausedDays ⟨2023, 1, 1⟩ ⟨2024, 12, 31⟩ = 0 := by decide

-- 50(1.1): shares of an insolvent company (cost $250,000) claimed as worthless; the owner restarts its business within
-- 24 months: a $250,000 gain; not restarted: none.
example : revivalGain 250000_00 true true = 250000_00 ∧ revivalGain 250000_00 false true = 0 := by decide

example : (explain ⟨2019, 6, 1⟩ ⟨2021, 12, 31⟩ ⟨2022, 6, 1⟩).conclusion = true := by decide

end Canteen.Tests.ReserveRecoveryRules
