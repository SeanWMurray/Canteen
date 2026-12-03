import Canteen.ITA.S13.ImmediateExpensing

/-!
# Tests: immediate expensing, Regulations 1100(0.1), 1104(3.1) to (3.3)

A CCPC buys equipment ($400,000), a truck ($300,000) and a building ($1 million) in 2023. Constructed examples.
-/

namespace Canteen.Tests.ImmediateExpensing

open Canteen Canteen.ITA Canteen.ITA.ImmediateExpensing

def equipment : Property := { cls := 8, acquiredYear := 2023, acquiredMonth := 3, availableYear := 2023, ucc := 40000000 }
def truck : Property := { equipment with cls := 10, ucc := 30000000 }
def building : Property := { equipment with cls := 1, ucc := 100000000 }

-- The building is excluded: $700,000 expensed.
example : deduction { who := .ccpc, designated := [equipment, truck, building] } = 70000000 := by decide
-- $2 million of Class 53 equipment: capped at $1.5 million.
example : deduction { who := .ccpc, designated := [{ equipment with cls := 53, ucc := 200000000 }] } = 150000000 := by decide
-- Associated, with 60% of the limit assigned: $900,000; assignments over 100%: nil.
example : limit true 60 100 = 90000000 ∧ limit true 60 120 = 0 := by decide
-- Available for use only in 2024: too late for a CCPC, in time for an individual.
example : ({ equipment with availableYear := 2024 } : Property).eligible .ccpc = false := by decide
example : ({ equipment with availableYear := 2024 } : Property).eligible .individual = true := by decide
-- A CCPC's acquisition date: April 18, 2021 is too early, April 19 in time.
example : ({ equipment with acquiredYear := 2021, acquiredMonth := 4, acquiredDay := 18 } : Property).eligible .ccpc = false := by decide
example : ({ equipment with acquiredYear := 2021, acquiredMonth := 4, acquiredDay := 19 } : Property).eligible .ccpc = true := by decide
-- (c): an individual's deduction is limited to the income from the business: $200,000.
example : deduction { who := .individual, designated := [{ equipment with acquiredYear := 2022 }], sourceIncome := 20000000 } = 20000000 := by
  decide
-- Used property bought from a related person: not eligible.
example : ({ equipment with newOrArmsLength := false } : Property).eligible .ccpc = false := by decide
-- (b): a partnership with a corporate member must have it available before 2024; one of individuals, before 2025.
example : ({ equipment with availableYear := 2024 } : Property).eligible (.partnership false) = false := by decide
example : ({ equipment with availableYear := 2024 } : Property).eligible (.partnership true) = true := by decide

end Canteen.Tests.ImmediateExpensing
