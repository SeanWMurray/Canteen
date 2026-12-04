import Canteen.ITA.S13.CcaAcquisitions

/-!
# Tests: section 13, deemed acquisitions, fixed-place franchises, misclassified property and the class 14.1 transition

Constructed examples.
-/

namespace Canteen.Tests.CcaAcquisitions

open Canteen Canteen.ITA Canteen.ITA.CcaAcquisitions

-- (3), (8): an individual's off-calendar business: by fiscal period, unless disposed of after the business ceased.
example : byFiscalPeriod true true false = true ∧ byFiscalPeriod true true true = false := by decide

-- (4.2), (4.3): a restaurant franchise at a fixed place, sold under a written agreement with a joint election: the
-- buyer uses the seller's 2,000 remaining days, and $150,000 goes to the franchise rather than class 14.1.
def franchise : Franchise :=
  { fixedPlace := true, writtenAgreement := true, acquired := true, jointElection := true,
    transferorRemainingLife := 2000, goodwillAmount := 150000_00 }
def noElection : Franchise := { franchise with jointElection := false }
example : franchise.remainingLife 3650 = 2000 ∧ franchise.toFormerProperty = 150000_00 ∧ franchise.toClass14_1 = 0 := by
  decide
example : noElection.remainingLife 3650 = 3650 ∧ noElection.toClass14_1 = 150000_00 := by decide

-- (6): class 8 property wrongly added to class 10: treated as class 10 before the year if the Minister directs.
example : classBefore 10 8 true = 10 ∧ classBefore 10 8 false = 8 := by decide
-- (7.3): two corporations controlled by one executor of unrelated people's estates arising on death: not related.
example : relatedThroughEstate true true true = false ∧ relatedThroughEstate true false true = true := by decide

-- (7.5): $500,000 paid to a municipality, $450,000 for road costs: capital cost $450,000, acquired at the later of
-- day 100 (paid) and day 220 (costs incurred).
example : paymentCost 500000_00 450000_00 = 450000_00 ∧ acquisitionDay 100 220 = 220 := by decide
-- (7.5)(c): a $300,000 payment yielding licences worth $400,000 in all, one worth $100,000: $75,000.
example : intangibleShare 300000_00 100000_00 400000_00 = 75000_00 := by decide
-- (7.6), (33)
example : deemedProperty 80000_00 true = some (59, 80000_00) ∧ deemedProperty 80000_00 false = none := by decide
example : transferCost 120000_00 90000_00 = 90000_00 := by decide
-- (25)
example : existedThroughout true false = true := by decide

-- (7.41), (7.42): $40,000 of assistance repaid in 2025: $40,000 to class 14.1, deductible from 2025.
example : repaidToClass 40000_00 = 40000_00 ∧ deductibleIn 2024 2025 = false ∧ deductibleIn 2025 2025 = true := by decide
-- (40): goodwill sold to a related company under (39) with a deemed cost of $25,000, bought back for $400,000: $25,000
-- deemed allowed; at $80,000, a quarter, $20,000.
example : deemedAllowed true true 25000_00 400000_00 = 25000_00 ∧ deemedAllowed true true 25000_00 80000_00 = 20000_00 :=
  by decide
example : deemedAllowed false true 25000_00 400000_00 = 0 := by decide
-- (42)(a): a $90,000 increase in cumulative eligible capital A: capital cost up $120,000 for capital gains.
example : costForGains 100000_00 90000_00 = 220000_00 := by decide

-- (43): a $50,000 taxable gain on an earn-out, $50,000 of which would have been income: elected, all business income.
def earnOut : Contingent := { taxableGain := 50000_00, wouldHaveBeenIncome := 50000_00, conditions := true, elected := true }
def notElected : Contingent := { earnOut with elected := false }
example : earnOut.businessIncome = 50000_00 ∧ earnOut.capitalGain = 0 ∧ earnOut.forCda = 50000_00 := by decide
example : notElected.businessIncome = 0 ∧ notElected.capitalGain = 50000_00 := by decide

example : (explain earnOut).conclusion = true := by decide

end Canteen.Tests.CcaAcquisitions
