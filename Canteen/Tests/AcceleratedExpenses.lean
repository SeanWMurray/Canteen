import Canteen.ITA.S66.AcceleratedExpenses

/-!
# Tests: accelerated and reaccelerated Canadian development and oil and gas property expenses, 66.2(5), 66.4(5)

Constructed examples.
-/

namespace Canteen.Tests.AcceleratedExpenses

open Canteen Canteen.ITA Canteen.ITA.AcceleratedExpenses

-- Drilling costs (development expenses) of $1,000,000 in each of June 2023, March 2024, February 2025 and May 2030,
-- and in January 2034.
def drill (d : Date) : Expense := { pool := .development, amount := 1000000_00, incurred := d }
def costs : List Expense := [drill ⟨2023, 6, 1⟩, drill ⟨2024, 3, 1⟩, drill ⟨2025, 2, 1⟩, drill ⟨2030, 5, 1⟩,
                              drill ⟨2034, 1, 15⟩]
example : costs.map Expense.accelerated = [true, true, false, false, false] ∧
    costs.map Expense.reaccelerated = [false, false, true, true, false] := by decide
example : acceleratedPair costs .development = (1000000_00, 1000000_00) ∧
    reacceleratedPair costs .development = (1000000_00, 1000000_00) := by decide
-- Bought from a related company, or inherited as a successor: neither.
example : ({ drill ⟨2025, 2, 1⟩ with nonArmsLengthProperty := true } : Expense).reaccelerated = false ∧
    ({ drill ⟨2023, 6, 1⟩ with successor := true } : Expense).accelerated = false := by decide
-- Renounced to a flow-through shareholder under an October 2018 agreement: not accelerated, though incurred in 2019.
-- A lease bonus (oil and gas property expense) has no such condition.
def renounced : Expense := { drill ⟨2019, 3, 1⟩ with renunciationAgreement := some ⟨2018, 10, 1⟩ }
example : renounced.accelerated = false ∧ ({ renounced with pool := .oilAndGas } : Expense).accelerated = true := by
  decide
-- Deemed incurred on December 31, 2033 by the look-back rule: not reaccelerated.
example : ({ drill ⟨2033, 12, 31⟩ with lookBack := true } : Expense).reaccelerated = false := by decide

-- Into the pools: the 2024 accelerated expense goes on the side of the cutoff where the bonus is 7.5%.
def pools : ResourcePools.Facts := { exploration := { additions := 0 }, development := { additions := 2000000_00 },
                                     oilAndGas := { additions := 0 } }
example : (apply [drill ⟨2024, 3, 1⟩] pools).development.accelerated = (0, 1000000_00) := by decide

example : (explain (drill ⟨2023, 6, 1⟩)).conclusion = true := by decide

end Canteen.Tests.AcceleratedExpenses
