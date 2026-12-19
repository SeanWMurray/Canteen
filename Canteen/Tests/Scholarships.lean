import Canteen.ITA.S56.Scholarships

/-!
# Tests: scholarships, fellowships, bursaries and prizes (56(1)(n), (3), (3.1))

Constructed examples.
-/

namespace Canteen.Tests.Scholarships

open Canteen Canteen.ITA Canteen.ITA.Scholarships

-- Ella, a full-time university student, receives a $12,000 entrance scholarship: all exempt.
example : inclusion [{ amount := 1200000, kind := .fullTime }] = 0 := by decide

-- Studying part-time, a $5,000 bursary is exempt only to her $2,200 of tuition and books, plus $500: $2,300 is income.
example : inclusion [{ amount := 500000, kind := .partTime, tuitionAndMaterials := 220000 }] = 230000 := by decide

-- A $10,000 award to write a novel, with $3,000 of research travel: $3,000 + $500 exempt, $6,500 taxed.
example : inclusion [{ amount := 1000000, kind := .artistic, expenses := 300000 }] = 650000 := by decide

-- A $2,000 prize for community work, not connected with enrolment: $500 exempt.
example : inclusion [{ amount := 200000, kind := .other }] = 150000 := by decide

-- A $20,000 award to a full-time student of which only $15,000 is reasonably meant to support the program: $5,000 over,
-- less $500.
example : inclusion [{ amount := 2000000, kind := .fullTime, supporting := some 1500000 }] = 450000 := by decide

-- $400 of small prizes: nothing.
example : inclusion [{ amount := 40000, kind := .other }] = 0 := by decide

#guard (explain [{ amount := 200000, kind := .other }]).conclusion

end Canteen.Tests.Scholarships
