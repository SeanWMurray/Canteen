import Canteen.ITA.S122_7.CwbAdvances

/-!
# Tests: the Canada workers benefit, exempt income, shared dependants, death and advance payments

Constructed examples.
-/

namespace Canteen.Tests.CwbAdvances

open Canteen Canteen.ITA Canteen.ITA.CwbAdvances

-- A First Nations worker with $9,000 of taxable and $6,000 of exempt employment income elects: $15,000.
example : withExempt 900000 600000 true = 1500000 := by decide

example : remainsParent true false = true := by decide
example : remainsParent true true = false := by decide

-- Separated parents agree that one of them claims the child.
example : claimant (some "the parent the child mostly lives with") "the parent the Minister designates" =
    "the parent the child mostly lives with" := by decide

example : bankruptcyYearIncome 1000000 800000 = 1800000 := by decide
example : treatedAliveAtYearEnd 9 = true := by decide

-- Last year's benefit was $1,500, the return was filed in April: $250 in each of July, October and January.
def filer : Facts := { filedByNovember1 := true, eligiblePriorYear := true }
example : advances 150000 filer = [25000, 25000, 25000] := by decide
example : (explain 150000 filer).conclusion = true := by decide
-- A $150 benefit: $25 a month is under $33, so $75 in July.
example : advances 15000 filer = [7500, 0, 0] := by decide
-- Moved to the United States in May: nothing.
def emigrant : Facts := { filer with emigratedByJuly := true }
example : advances 150000 emigrant = [0, 0, 0] := by decide
-- Died in March: nothing; died in August: the advances continue.
def diedMarch : Facts := { filer with deathMonth := some 3 }
example : diedMarch.entitled = false := by decide
def diedAugust : Facts := { filer with deathMonth := some 8 }
example : diedAugust.entitled = true := by decide

example : reportBy 5 = 6 := by decide
