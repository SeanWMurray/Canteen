import Canteen.ITA.S67.ReasonableOutlays

/-!
# Tests: the general limitation to reasonable outlays (section 67)

Constructed examples.
-/

namespace Canteen.Tests.ReasonableOutlays

open Canteen Canteen.ITA Canteen.ITA.ReasonableOutlays

-- Opco pays the owner's 17-year-old $60,000 for summer filing work; on the branch where $15,000 is reasonable,
-- $45,000 is denied.
def kidSalary : Outlay := ⟨6000000, true, .judged "kid-salary-reasonable" 1500000⟩
example : kidSalary.deductible = 1500000 := by decide
example : kidSalary.denied = 4500000 := by decide
example : (explain kidSalary).reliesOn = ["kid-salary-reasonable"] := by decide
-- On the branch where the full $60,000 is reasonable, nothing is denied.
example : (Outlay.denied ⟨6000000, true, .judged "kid-salary-reasonable" 6000000⟩) = 0 := by decide
-- A $120,000 management fee to a related corporation, settled as reasonable: deducted in full.
example : (Outlay.deductible ⟨12000000, true, .whole⟩) = 12000000 := by decide
-- A capital outlay (nothing otherwise deductible): section 67 neither allows nor denies anything.
example : (Outlay.deductible ⟨5000000, false, .judged "x" 0⟩) = 0 := by decide
example : (Outlay.denied ⟨5000000, false, .judged "x" 0⟩) = 0 := by decide

-- A $3,000 client dinner of which $2,000 is reasonable: section 67 leaves $2,000, and 67.1 deems 50% of it, $1,000.
def dinner : MealsEntertainment.Expense := { description := "client dinner", year := 2026, amount := 300000 }
example : (throughMeals ⟨300000, true, .judged "dinner" 200000⟩ dinner).deemed = 100000 := by decide
-- The same answer as 67.1(1) reading in the reasonable amount itself.
example : ({ dinner with reasonable := some 200000 } : MealsEntertainment.Expense).deemed = 100000 := by decide

#guard (explain kidSalary).conclusion
#guard !(explain ⟨12000000, true, .whole⟩).conclusion
