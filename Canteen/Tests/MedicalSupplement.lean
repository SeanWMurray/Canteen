import Canteen.ITA.S122_51.MedicalSupplement

/-!
# Tests: the refundable medical expense supplement (122.51)

A worker earning $30,000 in 2025 claims the medical expense credit on $3,000. Constructed examples.
-/

namespace Canteen.Tests.MedicalSupplement

open Canteen Canteen.ITA Canteen.ITA.MedicalSupplement

def worker : Facts := { year := 2025, earnedIncome := 3000000, medicalBase := 300000, adjustedIncome := 3000000 }

-- A quarter of $3,000, $750, under the $1,504 maximum; adjusted income under $33,294: $750.
example : supplement worker = 75000 := by decide +kernel
-- With a spouse, family adjusted income of $40,000: $750 less 5% of $6,706, $414.70.
example : supplement { worker with adjustedIncome := 4000000 } = 41470 := by decide +kernel
-- $10,000 of medical expenses: capped at $1,504.
example : supplement { worker with medicalBase := 1000000 } = 150400 := by decide +kernel
-- Only $4,000 of earned income (under $4,390): not eligible.
example : supplement { worker with earnedIncome := 400000 } = 0 := by decide +kernel
-- Income high enough phases it out entirely.
example : supplement { worker with adjustedIncome := 6000000 } = 0 := by decide +kernel

end Canteen.Tests.MedicalSupplement
