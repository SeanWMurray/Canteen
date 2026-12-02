import Canteen.ITA.S125.CcpcStatus

/-!
# Tests: CCPC and substantive CCPC status, 125(7), 248(1)

Constructed examples.
-/

namespace Canteen.Tests.CcpcStatus

open Canteen Canteen.ITA Canteen.ITA.CcpcStatus

-- A family company owned by residents: a CCPC.
def family : Facts := { shareholders := [(.residentIndividual, 10000)] }
example : ccpc family = true ∧ substantive family = false := by decide
-- (a)/(b): a U.S. parent with 60%: not a CCPC; nor substantive, with residents at 40%.
example : ccpc { shareholders := [(.nonResident, 6000), (.residentIndividual, 4000)] } = false := by decide
example : substantive { shareholders := [(.nonResident, 6000), (.residentIndividual, 4000)] } = false := by decide
-- (b): two unrelated non-residents with 30% each, aggregated: not a CCPC.
example : ccpc { shareholders := [(.nonResident, 3000), (.nonResident, 3000), (.residentIndividual, 4000)] } = false := by decide
-- (b): a non-resident's 40% and a public corporation's 15%.
example : ccpc { shareholders := [(.nonResident, 4000), (.publicOrListed, 1500), (.residentIndividual, 4500)] } = false := by decide
-- (a): a 49% non-resident in control in fact (judged).
example : ccpc { shareholders := [(.nonResident, 4900), (.residentIndividual, 5100)], foreignGroupControl := .judged "J-CCPC-a" true } = false := by
  decide
-- (c) with residents at 80%: listed abroad, so a substantive CCPC.
example : substantive { shareholders := [(.residentIndividual, 8000), (.nonResident, 2000)], listed := true } = true := by decide
-- (d): an 89(11) election takes it out of the CCPC pools only.
example : ccpc { family with elected89_11 := true } true = false ∧ ccpc { family with elected89_11 := true } = true := by decide

end Canteen.Tests.CcpcStatus
