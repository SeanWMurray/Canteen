import Canteen.ITA.S127.ResearchExclusions

/-!
# Tests: SR&ED prescribed expenditures and special-purpose buildings (Regulations 2900(2), (3), (11), 2902, 2903)

Constructed examples.
-/

namespace Canteen.Tests.ResearchExclusions

open Canteen Canteen.ITA Canteen.ITA.ResearchExclusions

-- A lab's year: $400,000 of researchers' salaries, $60,000 of materials, $50,000 of the controller's salary, $20,000 of
-- patent lawyers' fees, $15,000 of interest on the lab's loan, $8,000 at a conference and $5,000 of lab cleaning.
def salaries : Expenditure := { nature := .current .researchSalary, amount := 40000000 }
def materials : Expenditure := { nature := .current .materials, amount := 6000000 }
def controller : Expenditure := { nature := .current .adminSalary, amount := 5000000 }
def lawyers : Expenditure := { nature := .current .legalOrAccounting, amount := 2000000 }
def interest : Expenditure := { nature := .current .financing, amount := 1500000, attributable := true }
def conference : Expenditure := { nature := .current .conference, amount := 800000 }
def cleaning : Expenditure := { nature := .current .upkeep, amount := 500000, attributable := true }
-- The salaries, materials and the lab's cleaning (directly attributable to providing it, 2900(3)) qualify; the
-- controller, lawyers, interest and conference ($93,000) are prescribed.
example : total [salaries, materials, controller, lawyers, interest, conference, cleaning] = 9300000 := by decide
-- A lab manager who spends 40% of the time supervising research: 2900(2)(b) makes that portion directly attributable,
-- taken as a separate attributable expenditure of $32,000 out of $80,000.
example : prescribed { nature := .current .adminSalary, amount := 3200000, attributable := true } = 0 := by decide
example : prescribed { nature := .current .adminSalary, amount := 4800000 } = 4800000 := by decide
-- Cleaning the head office: upkeep not attributable, prescribed.
example : prescribed { cleaning with attributable := false } = 500000 := by decide

-- A customer reimburses $100,000 of $400,000 of salaries: $100,000 is prescribed. A provincial grant does not make any of
-- it prescribed; a non-resident parent that deducts the reimbursement in Canada does.
example : prescribed { salaries with payer := .resident, reimbursed := 10000000 } = 10000000 := by decide
example : prescribed { salaries with payer := .government, reimbursed := 10000000 } = 0 := by decide
example : prescribed { salaries with payer := .nonResidentDeducting, reimbursed := 10000000 } = 10000000 := by decide
example : prescribed { salaries with payer := .nonResidentOther, reimbursed := 10000000 } = 0 := by decide

-- Capital: new equipment for SR&ED all its life is not prescribed; used equipment, or equipment shared with production
-- without being shared-use equipment, is. Buying the rights to another company's research is.
example : prescribed { nature := .capital, amount := 20000000, dedicated := true } = 0 := by decide
example : prescribed { nature := .capital, amount := 20000000, dedicated := true, qualifiedOrUsed := true } = 20000000 := by
  decide
example : prescribed { nature := .capital, amount := 20000000 } = 20000000 := by decide
example : prescribed { nature := .rights, amount := 5000000 } = 5000000 := by decide
-- Research donated to a university and deducted as a gift: prescribed.
example : prescribed { salaries with gift := true } = 40000000 := by decide

-- A semiconductor cleanroom designed for 10 nm of displacement and at most 10 particles of up to 0.5 µm: a
-- special-purpose building. An ordinary laboratory, designed for 1 µm: not.
example : buildingAllowed { displacement := 10, largestParticle := 500, particles := 10 } = true := by decide
example : buildingAllowed { displacement := 10, largestParticle := 500, particles := 11 } = false := by decide
example : buildingAllowed { displacement := 1000, largestParticle := 100, particles := 1 } = false := by decide
example : buildingAllowed { displacement := 20, largestParticle := 100, particles := 350 } = true := by decide

-- Test equipment used for SR&ED while a new production line is commissioned, then primarily in production: prescribed
-- property, not shared-use equipment; a building never is.
example : sharedUseExcluded false false true true = true ∧ sharedUseExcluded true false false false = true ∧
    sharedUseExcluded false false true false = false := by decide

#guard (explain lawyers).steps.head!.claim == "The expenditure of $20,000.00 is a prescribed expenditure in full."

end Canteen.Tests.ResearchExclusions
