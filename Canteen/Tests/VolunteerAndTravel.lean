import Canteen.ITA.S81.VolunteerAndTravel

/-!
# Tests: part-time employees' travel allowances and emergency volunteers' exemption (81(3.1), (4))

Constructed examples.
-/

namespace Canteen.Tests.VolunteerAndTravel

open Canteen Canteen.ITA Canteen.ITA.VolunteerAndTravel

-- Ravi, a full-time engineer, teaches an evening course 120 km from home and work; the college's $1,800 mileage
-- allowance is excluded.
def ravi : PartTimeTravel := { allowance := 180000, basis := .otherWork 120, kmFromHome := 120 }
example : travelIncluded ravi = 0 := by decide

-- A retired professor with no other work teaching 150 km away for a university: excluded.
example : travelIncluded { allowance := 250000, basis := .teaching, kmFromHome := 150 } = 0 := by decide

-- A student with no other job working part-time 100 km away: taxable.
example : travelIncluded { allowance := 90000, basis := .none, kmFromHome := 100 } = 90000 := by decide

-- If the course is only 60 km from home: taxable.
def raviNear : PartTimeTravel := { ravi with kmFromHome := 60 }
example : travelIncluded raviNear = 180000 := by decide

-- Mia, a volunteer firefighter, receives $2,400 from her township: $1,000 is excluded. If she claims the
-- volunteer firefighter credit (118.06) instead, none is.
def mia : Volunteer := { amounts := 240000 }
example : volunteerExclusion mia = 100000 := by decide
def miaCredit : Volunteer := { mia with claimsCredit := true }
example : volunteerExclusion miaCredit = 0 := by decide

-- A paid part-time firefighter who also volunteers for the same township: no exclusion.
example : volunteerExclusion { amounts := 240000, onlyVolunteer := false } = 0 := by decide

example : (explain mia).conclusion = true := by decide
