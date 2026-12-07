import Canteen.ITA.S143.Congregations

/-!
# Tests: 143

Constructed examples.
-/

namespace Canteen.Tests.Congregations

open Canteen Canteen.ITA Canteen.ITA.Congregations

-- 143(4), (1): a colony that farms and owns all property: a congregation, and its farm company a business agency; a
-- trust is deemed.
example : congregation true true true true = true ∧ congregation true true false true = false := by decide
example : trustDeemed true true true = true ∧ businessAgency true = true := by decide
-- (1)(k): $50,000 paid to members as wages is not deductible.
example : trustDeductions 200000_00 50000_00 0 false = 200000_00 := by decide

-- (2): $300,000 of taxable income, two families (designated adults Anna and Ben, each with a non-designated spouse):
-- C = 2 + 1 = 3; designated $80,000 + $15,000, others $40,000 + $15,000.
def members : List Member :=
  [{ name := "Anna", designated := true }, { name := "Carl", designated := false },
   { name := "Ben", designated := true }, { name := "Dora", designated := false }]
example : allocations 300000_00 members = [("Anna", 95000_00), ("Carl", 55000_00), ("Ben", 95000_00), ("Dora", 55000_00)] := by decide
-- An additional $8,000 to Carl comes out of the 20% pool: Carl $61,000, the others $2,000 less.
def withExtra : List Member :=
  [{ name := "Anna", designated := true }, { name := "Carl", designated := false, additional := 8000_00 },
   { name := "Ben", designated := true }, { name := "Dora", designated := false }]
example : allocations 300000_00 withExtra = [("Anna", 93000_00), ("Carl", 61000_00), ("Ben", 93000_00), ("Dora", 53000_00)] := by decide

-- (5), (3): each family one designated adult: binding if earlier taxes are paid; two designated, or switching spouses:
-- not.
example : electionBinds true [{ adults := 2, designatedAdults := 1 }, { adults := 1, designatedAdults := 1 }] true = true := by decide
example : electionBinds true [{ adults := 2, designatedAdults := 2 }] true = false := by decide
example : electionBinds true [{ adults := 2, designatedAdults := 1, switchedSpouse := true }] true = false := by decide
example : electionBinds true [{ adults := 2, designatedAdults := 1 }] false = false := by decide
-- (2)(d): two-thirds of the income from farming: $63,333.33 of Anna's $95,000 is business income.
example : businessPart 95000_00 200000_00 300000_00 = 63333_33 := by decide

-- (3.1): a $12,000 gift split by allocations: Anna's share of $300,000 is $3,800.
example : memberGift 12000_00 95000_00 300000_00 = 3800_00 := by decide

example : (explain 300000_00 members).conclusion = true := by decide

end Canteen.Tests.Congregations
