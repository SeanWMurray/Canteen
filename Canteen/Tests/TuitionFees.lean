import Canteen.ITA.S118_5.TuitionFees

/-!
# Tests: tuition, the $100 minimum, deemed residents, and ancillary and examination fees

Constructed examples.
-/

namespace Canteen.Tests.TuitionFees

open Canteen Canteen.ITA Canteen.ITA.TuitionFees

-- A single $90 course at a college: nothing. $150: all of it.
example : claimable 9000 = 0 := by decide
example : claimable 15000 = 15000 := by decide

-- A Canadian diplomat's child at a university abroad.
example : outsideCanadaOk true = true := by decide

-- $6,000 of tuition; $400 of lab and technology fees everyone pays; $600 for an optional field trip; $120 of student
-- union dues: $6,000 + $400 + $250 = $6,650.
def fees : Ancillary := { excluded := 12000, universal := 40000, notUniversal := 60000 }
example : eligibleFees 600000 fees = 665000 := by decide
example : (explain 600000 fees).conclusion = true := by decide

-- A bar exam: $1,500 required of all candidates and $100 for an optional prep package.
def barExam : Ancillary := { excluded := 0, universal := 150000, notUniversal := 10000 }
example : barExam.included = 160000 := by decide
