import Canteen.ITA.S6.WorkSiteBenefits

/-!
# Tests: special work sites, remote locations and disability-related benefits (6(6), (16))

Constructed examples.
-/

namespace Canteen.Tests.WorkSiteBenefits

open Canteen Canteen.ITA Canteen.ITA.WorkSiteBenefits

-- Kyle works two-week rotations at a pipeline camp 600 km from the family home he keeps: his $9,000 of camp board and
-- lodging and $1,400 of flights home are excluded.
def camp : Benefit := { kind := .boardAndLodging (.special true true) 336, value := 900000 }
def flights : Benefit := { kind := .siteTransport (.special true true) 336 true, value := 140000 }
example : total [camp, flights] = 0 := by decide

-- If he rents out his home while away, the site does not qualify.
def campRented : Benefit := { kind := .boardAndLodging (.special false true) 336, value := 900000 }
example : included campRented = 900000 := by decide

-- A northern mine too remote for a household: board and lodging excluded.
example : included { kind := .boardAndLodging .remote 240, value := 1200000 } = 0 := by decide

-- A one-day site visit with a hotel: under 36 hours, taxable.
example : included { kind := .boardAndLodging (.special true true) 20, value := 20000 } = 20000 := by decide

-- An excessive camp allowance is not excluded.
example : included { kind := .boardAndLodging .remote 240, value := 3000000, reasonable := false } = 3000000 := by decide

-- Free parking for an employee using a wheelchair who qualifies for the disability tax credit: excluded; for another
-- employee, a benefit.
example : included { kind := .commuting true, value := 180000 } = 0 := by decide
example : included { kind := .commuting false, value := 180000 } = 180000 := by decide

-- A paid attendant for an employee qualifying for the disability tax credit: excluded.
example : included { kind := .attendant true, value := 2500000 } = 0 := by decide

example : (explain camp).conclusion = true := by decide
