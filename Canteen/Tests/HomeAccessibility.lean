import Canteen.ITA.S118_041.HomeAccessibility

/-!
# Tests: the home accessibility tax credit (118.041)

Constructed examples.
-/

namespace Canteen.Tests.HomeAccessibility

open Canteen Canteen.ITA Canteen.ITA.HomeAccessibility

-- Gord, 78, has a walk-in shower ($9,000), grab bars ($600) and a stairlift ($14,000) installed in 2024. A provincial grant
-- of $3,000 does not reduce the $23,600, capped at $20,000: 15% is $3,000.
def gord : Claim :=
  { year := 2024, age := 78,
    outlays := [{ amount := 900000, governmentAssistance := 300000 }, { amount := 60000 }, { amount := 1400000 }] }
example : total gord = 2360000 := by decide
example : credit gord = 300000 := by decide
-- In 2026, at 14%: $2,800.
example : credit { gord with year := 2026 } = 280000 := by decide

-- A new dishwasher, a portable ramp usable anywhere, and an insurer's $500 reimbursement of the grab bars are left out.
example : qualifyingExpenditure { amount := 120000, kind := .appliance } = 0 := by decide
example : qualifyingExpenditure { amount := 50000, kind := .independentUse } = 0 := by decide
example : qualifyingExpenditure { amount := 60000, reimbursed := 50000 } = 10000 := by decide

-- His condominium widens the lobby doors and notifies him of his $400 share.
example : qualifyingExpenditure { amount := 40000, byEntity := some true } = 40000 := by decide
example : qualifyingExpenditure { amount := 40000, byEntity := some false } = 0 := by decide

-- Gord's daughter, who could claim the caregiver amount for him, renovates her home where he lives with her: eligible,
-- unless he still owns and lives in his own house.
def daughter : Claim := { gord with self := false, eligibleIndividual := true }
example : credit daughter = 300000 := by decide
example : credit { daughter with qualifyingHasOwnHome := true } = 0 := by decide

-- A 50-year-old without the disability credit is not a qualifying individual; with it, he is.
example : credit { gord with age := 50 } = 0 := by decide
example : credit { gord with age := 50, disabilityCredit := true } = 300000 := by decide

-- A kitchen remodel for resale value is not a qualifying renovation.
example : credit { gord with qualifyingRenovation := false } = 0 := by decide

-- Gord and his daughter together may claim $20,000 of expenditures for him in a year, not $40,000.
example : sharedOk [1200000, 800000] = true := by decide
example : sharedOk [2000000, 2000000] = false := by decide

#guard (explain gord).conclusion

end Canteen.Tests.HomeAccessibility
