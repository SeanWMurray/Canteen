import Canteen.ITA.S118_95.CreditOrder

/-!
# Tests: the order of the personal credits, and credits in the year of bankruptcy (118.92, 118.95)

Constructed examples, in credit dollars.
-/

namespace Canteen.Tests.CreditOrder

open Canteen Canteen.ITA Canteen.ITA.CreditOrder

-- Amira has $3,000 of tax. Listed in any order, her credits are applied as 118.92 requires: $2,400 basic, $500 CPP and
-- EI, then $900 of tuition, of which $100 is used and $800 carries forward, and $200 of donations, all carried.
def amira : List Credit :=
  [{ provision := "118.1", amount := 20000 }, { provision := "118.5", amount := 90000 },
   { provision := "118(1)", amount := 240000 }, { provision := "118.7", amount := 50000 }]
example : (sorted amira).map Credit.provision = ["118(1)", "118.7", "118.5", "118.1"] := by decide
example : apply 300000 (sorted amira) = [240000, 50000, 10000, 0] := by decide
example : taxAfter 300000 amira = 0 := by decide
example : carried 300000 amira = 100000 := by decide

-- With more tax, nothing carries.
example : carried 500000 amira = 0 := by decide

-- Dev goes bankrupt in May. His basic credit of $2,400 is split: $1,000 reasonably applies to January to May; the
-- post-bankruptcy year can take at most the $1,400 left, however it is computed.
example : bankruptcyCredit 240000 100000 240000 = 140000 := by decide

example : (explain 300000 amira).conclusion = false := by decide
