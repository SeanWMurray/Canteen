import Canteen.ITA.S127_491.CleanElectricity

/-!
# Tests: the clean electricity investment tax credit, 127.491

A $50 million wind farm acquired in 2025. Constructed examples.
-/

namespace Canteen.Tests.CleanElectricity

open Canteen Canteen.ITA Canteen.ITA.CleanElectricity

def wind : Property := { year := 2025, capitalCost := 5000000000 }

-- 15%: $7.5 million; without the labour election, 5%.
example : wind.credit = 750000000 ∧ ({ wind with labourElected := false }).credit = 250000000 := by decide
-- Before April 16, 2024, and after 2034: nil.
example : ({ wind with year := 2024, afterApril16 := false }).credit = 0 ∧ ({ wind with year := 2035 }).credit = 0 := by decide
-- (3): a provincial Crown corporation that agreed to be bound is paid; one that did not, not.
example : ({ wind with entity := .exempt true }).credit = 750000000 ∧ ({ wind with entity := .exempt false }).credit = 0 := by decide

-- (17): sold at arm's length within 10 years for $30 million: 60% of the credit; for $60 million: all of it.
example : recapture 750000000 0 3000000000 5000000000 = 450000000 ∧ recapture 750000000 0 6000000000 5000000000 = 750000000 := by decide
-- (18): a natural gas system averaging 70 tonnes per GWh repays its $3 million of credits; 65 tonnes, nothing.
example : gasRecovery 300000000 0 700 = 300000000 ∧ gasRecovery 300000000 0 650 = 0 := by decide

end Canteen.Tests.CleanElectricity
