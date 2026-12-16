import Canteen.ITA.S127.QualifiedProperty

/-!
# Tests: qualified property for the Atlantic investment tax credit, 127(9) and Regulations 4609, 4610

Constructed examples.
-/

namespace Canteen.Tests.QualifiedProperty

open Canteen Canteen.ITA Canteen.ITA.QualifiedProperty

-- A Halifax fish plant buys new processing equipment (Class 53) for $2,000,000 in 2026: a 10% credit.
def line : PrescribedInvestmentProperty.Property := { placement := ⟨"53", ""⟩ }
def plant : Acquisition := { description := "Processing line", property := line, acquired := ⟨2026, 4, 1⟩,
                             use := .own .manufacturing, capitalCost := 2000000_00 }
example : plant.qualified = true ∧ plant.credit = 200000_00 := by decide
-- Used equipment, or equipment for a retail store: no credit. In Ontario: qualified, but no credit.
example : ({ plant with usedBefore := true } : Acquisition).credit = 0 ∧
    ({ plant with use := .own .other } : Acquisition).credit = 0 ∧
    ({ plant with atlantic := false } : Acquisition).credit = 0 := by decide

-- (b.1): a wind turbine (Class 43.1, not paragraph (c)) acquired in 2026 is energy property and qualifies; in 2011 it
-- did not. Class 12 tools never do.
def turbine : PrescribedInvestmentProperty.Property := { placement := ⟨"43.1", "d"⟩ }
example : ({ plant with property := turbine } : Acquisition).qualified = true ∧
    ({ plant with property := turbine, acquired := ⟨2011, 6, 1⟩ } : Acquisition).qualified = false := by decide
example : ({ plant with property := { placement := ⟨"12", ""⟩ } } : Acquisition).qualified = false := by decide

def building : PrescribedInvestmentProperty.Property := { placement := ⟨"1", ""⟩, building := true }
-- (d): equipment leased to a fishing company qualifies if the lessor is a leasing company, not if it is a holding
-- company; a building leased by anyone qualifies.
example : ({ plant with use := .leased .farmingOrFishing false .leasingOrFinance } : Acquisition).qualified = true ∧
    ({ plant with use := .leased .farmingOrFishing false .other } : Acquisition).qualified = false := by decide
def leasedBuilding : Acquisition := { plant with property := building, use := .leased .manufacturing false .other }
example : leasedBuilding.qualified = true := by decide
-- (c.1): Class 53 equipment in a Nova Scotia cogeneration plant whose steam goes to a related paper mill qualifies;
-- a Class 17 road does not, being in no prescribed class.
def road : Acquisition := { plant with property := { placement := ⟨"17", "a"⟩ }, use := .electricity true }
example : ({ plant with use := .electricity true } : Acquisition).qualified = true ∧ road.qualified = false := by
  decide

example : (explain plant).conclusion = true := by decide

end Canteen.Tests.QualifiedProperty
