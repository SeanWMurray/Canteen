import Canteen.ITA.S21.CapitalizedInterest

/-!
# Tests: capitalizing borrowing costs, section 21

A corporation borrows to build a plant over several years and completes it this year. Constructed examples.
-/

namespace Canteen.Tests.CapitalizedInterest

open Canteen Canteen.ITA Canteen.ITA.CapitalizedInterest

def plant : Borrowing := { kind := .depreciable, earlier := [{ cost := 1000000, elected := 1000000 }, { cost := 5000000, elected := 5000000 }, { cost := 6000000, elected := 6000000 }, { cost := 7000000, elected := 7000000 }], first := { cost := 8000000, elected := 8000000 }, later := [{ cost := 9000000, elected := 9000000 }, { cost := 10000000, elected := 5000000 }, { cost := 11000000, elected := 11000000 }] }

-- 21(1): only the 3 preceding years count: $50,000 + $60,000 + $70,000, and this year's $80,000.
example : plant.capitalizedEarlier = 18000000 ∧ plant.first.capitalized = 8000000 := by decide
-- 21(3): the next year in full, then half; the half-election ends the chain, so the year after is deducted.
example : plant.capitalizedLater = [9000000, 5000000, 0] := by decide
example : plant.capitalized = 40000000 ∧ plant.total = 56000000 ∧ plant.deducted = 16000000 := by decide
-- A partial election in the first year ends it at once.
example : ({ plant with first := { cost := 8000000, elected := 4000000 } }).capitalizedLater = [0, 0, 0] := by decide
-- 21(2): resource borrowing, capitalized as exploration expense.
example : ({ kind := .resource, first := { cost := 3000000, elected := 3000000 } } : Borrowing).capitalized = 3000000 := by decide

end Canteen.Tests.CapitalizedInterest
