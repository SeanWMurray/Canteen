import Canteen.ITA.S20.SurveyReserve

/-!
# Tests: the reserve for vessels' quadrennial surveys, 20(1)(o), 12(1)(h) and Regulation 3600

Constructed examples.
-/

namespace Canteen.Tests.SurveyReserve

open Canteen Canteen.ITA Canteen.ITA.SurveyReserve

-- A bulk carrier's quadrennial survey is scheduled for 2026; with its 2023 return the owner estimated $800,000.
-- Reserves: 2023 $200,000, 2024 $400,000, 2025 $600,000. Each year's net deduction is $200,000.
def carrier : Survey := { scheduledYear := 2026, estimate := 800000_00, incurredInScheduledYear := 750000_00,
                          completedForVoyage := true }
example : carrier.reserve 2022 = 0 ∧ carrier.reserve 2023 = 200000_00 ∧ carrier.reserve 2024 = 400000_00 ∧
    carrier.reserve 2025 = 600000_00 := by decide
example : net [carrier] 2023 = -200000_00 ∧ net [carrier] 2024 = -200000_00 ∧ net [carrier] 2025 = -200000_00 := by
  decide
-- In 2026 the survey ends and the vessel sails: no reserve, the $600,000 comes back into income, against the $750,000
-- of expenses deducted as incurred.
example : carrier.reserve 2026 = 0 ∧ net [carrier] 2026 = 600000_00 := by decide

-- Still in drydock at the end of 2026 with $300,000 spent: the reserve is the $500,000 left.
def delayed : Survey := { carrier with incurredInScheduledYear := 300000_00, completedForVoyage := false }
example : delayed.reserve 2026 = 500000_00 ∧ net [delayed] 2026 = 100000_00 ∧ net [delayed] 2027 = 500000_00 := by
  decide

-- An annual survey has no reserve; two vessels' surveys add up.
example : ({ carrier with kind := .annual } : Survey).reserve 2025 = 0 ∧
    deduction [carrier, { scheduledYear := 2027, estimate := 400000_00 }] 2025 = 600000_00 + 200000_00 := by decide

example : (explain [carrier] 2025).conclusion = true := by decide

end Canteen.Tests.SurveyReserve
