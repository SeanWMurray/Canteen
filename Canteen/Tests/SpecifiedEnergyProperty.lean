import Canteen.ITA.S13.SpecifiedEnergyProperty

/-!
# Tests: specified energy property and the limit on its capital cost allowance, ITR 1100(24) to (29)

Constructed examples.
-/

namespace Canteen.Tests.SpecifiedEnergyProperty

open Canteen Canteen.ITA Canteen.ITA.SpecifiedEnergyProperty

/-! ## What is specified energy property, 1100(25) to (29) -/

-- A dentist buys solar panels (Class 43.1) in 2025 and sells the electricity to the grid.
def panels : Property := { cls := "43.1", acquired := ⟨2025, 4, 1⟩ }
example : specified .individual panels = true := by decide
-- A dairy farm's panels power its own barn: used in its Canadian business.
example : specified .individual { panels with usedInCanada := true } = false := by decide
-- Class 34 property acquired before February 10, 1988 is not; after, it is.
example : specified .individual { panels with cls := "34", acquired := ⟨1987, 6, 1⟩ } = false := by decide
example : specified .individual { panels with cls := "34", acquired := ⟨1988, 3, 1⟩ } = true := by decide
-- A Class 8 machine is never.
example : specified .individual { panels with cls := "8" } = false := by decide

-- A leasing company leases a wind turbine (Class 43.2) to a farm that uses it in its business.
def turbine : Property := { cls := "43.2", acquired := ⟨2024, 5, 1⟩, leasedToQualifyingUser := true }
-- With 95% of its gross revenue from leasing: not specified energy property.
def lessor95 : Owner := .corporation .leasing 9500000 10000000
example : specified lessor95 turbine = false := by decide
-- Exactly 90% still qualifies; 85% does not.
example : specified (.corporation .leasing 9000000 10000000) turbine = false := by decide
example : specified (.corporation .leasing 8500000 10000000) turbine = true := by decide
-- An individual leasing it out: it is.
example : specified .individual turbine = true := by decide
-- A partnership of qualifying lessors: not.
example : specified (.partnership true false) turbine = false := by decide

-- (27) to (29): a 1988 commitment, a transfer from a parent whose property was outside the rules, and a replacement.
example : specified .individual { panels with committed := true } = false := by decide
example : specified .individual { panels with fromExcludedTransferor := true } = false := by decide
example : specified .individual { panels with replacesExcluded := true } = false := by decide

/-! ## The limit, 1100(24), (26) -/

-- The dentist's electricity sales earn $8,000 before CCA; the CCA otherwise allowed is $30,000.
def sales : Source := { energyIncome := 800000 }
example : limit [sales] = 800000 := by decide
example : allowed .individual 3000000 [sales] = 800000 := by decide
-- With $2,000 from other Class 43.1 property after its CCA: $10,000.
example : allowed .individual 3000000 [{ sales with otherIncome := 200000 }] = 1000000 := by decide
-- A $3,000 loss on another specified energy property, and a $1,500 share of a partnership's energy income: $6,500.
def partnership : Source := { energyIncome := 150000 }
example : allowed .individual 3000000 [{ sales with energyLoss := 300000 }, partnership] = 650000 := by decide
-- Losses exceeding income: nothing.
example : allowed .individual 3000000 [{ energyIncome := 100000, energyLoss := 400000 }] = 0 := by decide
-- A smaller claim is untouched.
example : allowed .individual 500000 [sales] = 500000 := by decide

-- A manufacturer is exempt and claims in full.
def plant : Owner := .corporation .manufacturing 5000000 6000000
example : allowed plant 3000000 [sales] = 3000000 := by decide
-- So is an electricity producer, and a partnership of them.
example : allowed (.corporation .energy 0 0) 3000000 [] = 3000000 := by decide
example : allowed (.partnership false true) 3000000 [] = 3000000 := by decide
-- A leasing corporation is not exempt from the limit.
example : allowed lessor95 3000000 [sales] = 800000 := by decide

example : (explain .individual 3000000 [sales]).conclusion = true := by decide
example : (explain plant 3000000 [sales]).conclusion = false := by decide

end Canteen.Tests.SpecifiedEnergyProperty
