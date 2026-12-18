import Canteen.ITA.S122_92.Multigenerational

/-!
# Tests: the multigenerational home renovation tax credit (122.92)

Constructed examples.
-/

namespace Canteen.Tests.Multigenerational

open Canteen Canteen.ITA Canteen.ITA.Multigenerational

-- Priya builds a basement suite with its own entrance, kitchen and bathroom for her father, 72, finishing in 2024. She
-- pays a contractor $58,000, permits $1,200, a new fridge $1,800 and loan interest $2,500. $59,200 qualifies, capped at
-- $50,000: 15% is $7,500.
def outlays : List Outlay :=
  [{ amount := 5800000 }, { amount := 120000 }, { amount := 180000, kind := .appliance },
    { amount := 250000, kind := .financing }]
def priya : Claim := { year := 2024, age := 72, outlays := outlays }
example : total priya = 5920000 := by decide
example : credit priya = 750000 := by decide

-- Finished in 2026 instead, at 14%: $7,000. In 2025, at 14.5%: $7,250.
example : credit { priya with year := 2026 } = 700000 := by decide
example : credit { priya with year := 2025 } = 725000 := by decide

-- A $20,000 suite for her brother, 30, who is eligible for the disability credit: 15% is $3,000.
example : credit { year := 2024, age := 30, disabilityCredit := true, outlays := [{ amount := 2000000 }] } = 300000 := by
  decide
-- Without the disability credit he is not a qualifying individual.
example : credit { year := 2024, age := 30, outlays := [{ amount := 2000000 }] } = 0 := by decide

-- Work done by her cousin, who is not registered for GST/HST, does not count; nor does a trust's outlay she was not
-- told of.
example : qualifyingExpenditure { amount := 400000, kind := .relatedUnregistered } = 0 := by decide
example : qualifyingExpenditure { amount := 400000, byTrust := some false } = 0 := by decide
example : qualifyingExpenditure { amount := 400000, byTrust := some true } = 400000 := by decide

-- A second suite for the same father later gets nothing; nor does a renovation without a secondary unit.
example : credit { priya with earlierRenovation := true } = 0 := by decide
example : credit { priya with qualifyingRenovation := false } = 0 := by decide

-- Priya and her husband may split the $50,000 of expenditures, but not claim $50,000 each.
example : sharedOk [3000000, 2000000] = true := by decide
example : sharedOk [5000000, 5000000] = false := by decide

#guard (explain priya).conclusion

end Canteen.Tests.Multigenerational
