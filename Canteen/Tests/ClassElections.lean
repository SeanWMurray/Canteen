import Canteen.ITA.S13.ClassElections

/-!
# Tests: elections to change a property's capital cost allowance class, Regulation 1103

Constructed examples.
-/

namespace Canteen.Tests.ClassElections

open Canteen Canteen.ITA Canteen.ITA.ClassElections

-- (1): a hotel elects to put its Class 8 furniture and Class 3 building into Class 1; its Class 50 computers stay.
def class1 : Made := { election := .toClass1, year := 2026, filed := ⟨2027, 6, 1⟩, deadline := ⟨2027, 6, 30⟩ }
example : classIn "8" [class1] 2026 = "1" ∧ classIn "3" [class1] 2030 = "1" ∧ classIn "50" [class1] 2026 = "50" := by
  decide
-- (3), (4): effective from 2026 on, not before; filed in July, too late.
example : classIn "8" [class1] 2025 = "8" := by decide
example : classIn "8" [{ class1 with filed := ⟨2027, 7, 15⟩ }] 2026 = "8" := by decide

-- (2h), (2j): a patent bought in 2026 kept out of Class 44 (into Class 14); an electric truck kept out of Class 56
-- (into Class 16).
example : Election.apply "44" (.outOf44 "14") = "14" ∧ Election.apply "56" (.outOfZeroEmission "16") = "16" := by decide
-- (2f): Class 20 into Class 6; not into Class 8.
example : Election.apply "20" (.class20Into "6") = "6" ∧ Election.apply "20" (.class20Into "8") = "20" := by decide

-- (2d): a trucking company sells an old truck (Class 10) and, in the same year, buys a new one that would be Class 16.
-- Had each been bought when the other was, each would be in the other's class: the old truck leaves from Class 16.
def truck : Replacement := { formerClass := "10", presentClass := "16", acquiredBeforeYearEnd := true,
                             formerWouldBePresent := true, newWouldBeFormer := true, elected := true }
example : truck.disposedFrom = "16" := by decide
-- Bought the year after: no transfer. Into a 1101 separate class: no transfer.
example : ({ truck with acquiredBeforeYearEnd := false } : Replacement).disposedFrom = "10" ∧
    ({ truck with presentSeparate := true } : Replacement).disposedFrom = "10" := by decide

-- (2g): office equipment pooled by election, first available for use in 2026: back in Class 8 from 2031.
example : officePoolTransferred 2026 2030 = false ∧ officePoolTransferred 2026 2031 = true := by decide

example : (explain truck).conclusion = true := by decide

end Canteen.Tests.ClassElections
