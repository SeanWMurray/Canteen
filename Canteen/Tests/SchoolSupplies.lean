import Canteen.ITA.S122_9.SchoolSupplies

/-!
# Tests: the eligible educator school supply tax credit (122.9)

Constructed examples.
-/

namespace Canteen.Tests.SchoolSupplies

open Canteen Canteen.ITA Canteen.ITA.SchoolSupplies

-- Mei, a certified grade 3 teacher, spends $420 on art supplies and $300 on a prescribed book set: $720 at 25% is $180.
def art : Purchase := { paid := 42000 }
def books : Purchase := { paid := 30000 }
def mei : Year := { purchases := [art, books] }
example : credit mei = 18000 := by decide

-- She spends $1,600 the next year: only $1,000 counts, so $250.
example : credit { mei with purchases := [{ paid := 160000 }] } = 25000 := by decide

-- The school reimburses $200 of the art supplies: $220 of it counts.
example : expense { art with assistance := 20000 } = 22000 := by decide

-- Supplies for her own children, or a laptop that is not prescribed, do not count.
example : expense { art with forTeaching := false } = 0 := by decide
example : expense { paid := 90000, teachingSupplies := false } = 0 := by decide

-- An unqualified classroom assistant gets nothing; nor does Mei if she cannot produce the certificate when asked.
example : credit { mei with eligibleEducator := false } = 0 := by decide
example : credit { mei with certified := false } = 0 := by decide

-- Raj moves to Canada mid-year, spending $800 abroad and $700 after arriving: $200 + $175 = $375 for the periods, but no
-- more than the $250 a full-year resident would get.
def raj : Year := { residence := .partYear [{ paid := 80000 }] [{ paid := 70000 }] }
example : credit raj = 25000 := by decide

-- A non-resident teaching in Canada with all her income taxed here gets the credit; one without does not.
example : credit { mei with residence := .nonResident true } = 18000 := by decide
example : credit { mei with residence := .nonResident false } = 0 := by decide

#guard (explain mei).conclusion

end Canteen.Tests.SchoolSupplies
