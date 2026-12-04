import Canteen.ITA.S94_2.CommercialTrusts

/-!
# Tests: investments in non-resident commercial trusts, 94.2

Constructed examples.
-/

namespace Canteen.Tests.CommercialTrusts

open Canteen Canteen.ITA Canteen.ITA.CommercialTrusts

-- A Canadian corporation holds 12% of the units of a foreign commercial unit trust, its subsidiary another 3%.
def units : FixedClass := { total := 10000000, group := 1500000, beneficiary := 1200000 }
def facts : Facts := { commercialTrust := true, classes := [units] }
example : facts.applies = true ∧ facts.controlled = true := by decide
-- (2)(b): 12 of the 100 deemed shares.
example : units.shares = 1200 := by decide
-- (3)(a): $50,000 of FAPI, $20,000 of it payable to unitholders: 12% of the $30,000 left is included under 91(1).
def year : Year := { fapi := 5000000, payable := 2000000 }
example : year.adjusted = 3000000 ∧ inclusion facts units year = 360000 := by decide
-- All of it distributed: nothing.
example : inclusion facts units { year with payable := 5000000 } = 0 := by decide
-- 9% with related holders: outside, unless restricted property was contributed.
def small : Facts := { facts with classes := [{ units with group := 900000 }] }
example : small.applies = false ∧ ({ small with restrictedProperty := true } : Facts).applies = true := by decide
-- (2)(a)(i): only tracking interests meet the 10% test: a deemed corporation, but not controlled.
example : ({ facts with classes := [{ units with tracking := true }] } : Facts).controlled = false := by decide
-- A personal trust (within (a) to (g) of "exempt foreign trust"), or an ineligible beneficiary: outside.
example : ({ facts with commercialTrust := false } : Facts).applies = false ∧
    ({ facts with eligibleBeneficiary := false } : Facts).applies = false := by decide

example : (explain facts units year).conclusion = true := by decide

end Canteen.Tests.CommercialTrusts
