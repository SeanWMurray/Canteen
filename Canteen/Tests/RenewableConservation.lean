import Canteen.ITA.S66.RenewableConservation

/-!
# Tests: Canadian renewable and conservation expense (Regulations 1219, 8200.1; 66.1(6) CEE (g.1))

Constructed examples.
-/

namespace Canteen.Tests.RenewableConservation

open Canteen Canteen.ITA Canteen.ITA.RenewableConservation

-- A solar farm expected to cost $10,000,000 in depreciable property, $8,000,000 of it Class 43.2.
def solar : Project := { expectedCost := 1000000000, expectedClean := 800000000 }
example : solar.qualifies = true := by decide
-- Process engineering by an arm's length firm, $150,000: CRCE, so CEE.
def eng : Expense := { amount := 15000000, kind := .processEngineering }
example : isCrce solar eng = true := by decide
example : (explain solar eng).conclusion = true := by decide
-- A temporary access road, $60,000, even though it would otherwise be land, grading and depreciable cost.
def road : Expense := { amount := 6000000, kind := .accessRoad, exclusions := [.land, .grading, .depreciableCost] }
example : isCrce solar road = true := by decide
-- Interest during development: excluded.
example : isCrce solar { amount := 2000000, kind := .development, exclusions := [.financing] } = false := by decide
-- Paid to the developer's own parent (not arm's length): not CRCE.
example : isCrce solar { eng with armsLength := false } = false := by decide
-- Incurred after the first panels went into service: excluded.
example : isCrce solar { eng with exclusions := [.afterFirstUse] } = false := by decide
-- A project only 40% Class 43.1 or 43.2: nothing qualifies.
example : isCrce { solar with expectedClean := 400000000 } eng = false := by decide
-- The CEE addition: $150,000 + $60,000, the interest left out.
example : ceeAddition solar [eng, road, { amount := 2000000, kind := .development, exclusions := [.financing] }] = 21000000 := by
  decide

-- Wind: a 50 MW planned farm with one 3 MW test turbine (6%), on its own interconnection, determined: CRCE, even though
-- the turbine's cost would otherwise be depreciable and it is bought from a non-resident manufacturer.
def wind : Project := { expectedCost := 8000000000, expectedClean := 7600000000 }
def mast : Turbine := { testOutputKw := 3000, plannedKw := 50000 }
example : mast.isTest = true := by decide
example : isCrce wind { amount := 450000000, kind := .windTurbine mast, exclusions := [.depreciableCost, .nonResidentPayee] } =
    true := by decide
-- Test turbines at 30% of a large farm: over 20%, not a test turbine, so not CRCE (4).
example : ({ mast with testOutputKw := 15000 } : Turbine).isTest = false := by decide
-- A 5 MW project limited by engineering constraints may test up to one third: 1.5 MW passes, 2 MW does not.
example : ({ testOutputKw := 1500, plannedKw := 5000, limitedCapacity := true } : Turbine).isTest = true := by decide
example : ({ testOutputKw := 2000, plannedKw := 5000, limitedCapacity := true } : Turbine).isTest = false := by decide

-- Geothermal: a project 70% geothermal heat equipment; drilling a test well is CRCE, but not while out of compliance.
def geo : Project := { expectedCost := 300000000, expectedClean := 250000000, expectedGeothermal := 210000000 }
example : isCrce geo { amount := 90000000, kind := .geothermal, exclusions := [.depreciableCost] } = true := by decide
example : isCrce { geo with environmentalCompliance := false } { amount := 90000000, kind := .geothermal } = false := by decide
-- A well for underground piping (a ground-source heat pump loop) is not CRCE.
example : isCrce geo { amount := 5000000, kind := .well true } = false := by decide

end Canteen.Tests.RenewableConservation
