import Canteen.ITA.S66.ResourceExpenseKinds

/-!
# Tests: which resource expense an expense is, 66.1(6), 66.2(5), 66.4(5), 66(15)

Constructed examples.
-/

namespace Canteen.Tests.ResourceExpenseKinds

open Canteen Canteen.ITA Canteen.ITA.ResourceExpenseKinds

-- A seismic survey for gas in Alberta: exploration.
example : (Expense.mk .oilGasExploration 500000_00 ⟨2026, 3, 1⟩ 0 false false).kinds.exploration = 500000_00 := by
  decide
-- A $3,000,000 well drilled in 2026 that found nothing and was abandoned: exploration ((d)(ii)); one that produces:
-- development.
def dryHole : Expense := ⟨.wellDrilling { abandoned := true }, 3000000_00, ⟨2026, 5, 1⟩, 0, false, false⟩
example : dryHole.kinds.exploration = 3000000_00 := by decide
example : ({ dryHole with activity := .wellDrilling {} } : Expense).kinds.development = 3000000_00 := by decide
-- A discovery well in 2026: the discovery rule ended with 2018 (2020 under an old commitment), so development.
example : ({ dryHole with activity := .wellDrilling { discovery := true } } : Expense).kinds.development = 3000000_00 :=
  by decide
-- Recompleting a producing well, and drilling an injection well: development.
example : ({ dryHole with activity := .recompletion } : Expense).kinds.development = 3000000_00 := by decide

-- A junior miner's diamond drilling programme: exploration; with $200,000 of revenue from bulk sampling before the mine
-- produces, $800,000 of a $1,000,000 programme.
def drilling : Expense := ⟨.mineralExploration false false, 1000000_00, ⟨2026, 7, 1⟩, 0, false, false⟩
example : drilling.kinds.exploration = 1000000_00 := by decide
def sampling : Expense :=
  { drilling with activity := .mineralExploration true false, preProductionRevenue := 200000_00 }
example : sampling.kinds.exploration = 800000_00 := by decide
-- Drilling to extend a producing mine: neither.
example : ({ drilling with activity := .mineralExploration false true } : Expense).kinds.total = 0 := by decide

-- Stripping overburden for a new gold mine: exploration in 2012, development in 2026; 80/20 in 2015, all exploration
-- in 2016 if construction began before March 21, 2013.
def stripping : Expense := ⟨.newMine {}, 10000000_00, ⟨2012, 6, 1⟩, 0, false, false⟩
example : stripping.kinds.exploration = 10000000_00 := by decide
example : ({ stripping with incurred := ⟨2026, 6, 1⟩ } : Expense).kinds.development = 10000000_00 := by decide
example : ({ stripping with incurred := ⟨2015, 6, 1⟩ } : Expense).kinds =
    { exploration := 8000000_00, development := 2000000_00 } := by decide
def started : Expense :=
  { stripping with incurred := ⟨2016, 6, 1⟩, activity := .newMine { constructionStarted := true } }
example : started.kinds.exploration = 10000000_00 := by decide
-- An oil sands mine: 60% exploration in 2014 (eligible), all of it if for a specified project; development in 2026.
def oilSands : Expense := ⟨.oilSandsMine false, 1000000_00, ⟨2014, 6, 1⟩, 0, false, false⟩
example : oilSands.kinds = { exploration := 600000_00, development := 400000_00 } := by decide
example : ({ oilSands with activity := .oilSandsMine true } : Expense).kinds.exploration = 1000000_00 := by decide
example : ({ oilSands with incurred := ⟨2026, 1, 1⟩ } : Expense).kinds.development = 1000000_00 := by decide

-- Buying a petroleum and natural gas lease: oil and gas property; a mining claim: development; a gross overriding
-- royalty paid by someone with no interest in the well: neither; a mineral claim abroad: a foreign resource property.
def lease : Holding := { property := .right .oilGas }
def claim : Holding := { property := .right .minerals }
example : (Expense.mk (.property lease) 250000_00 ⟨2026, 1, 1⟩ 0 false false).kinds.oilGasProperty = 250000_00 := by
  decide
example : (Expense.mk (.property claim) 250000_00 ⟨2026, 1, 1⟩ 0 false false).kinds.development = 250000_00 := by
  decide
example : ({ property := .royalty true, payerInterest := false } : Holding).canadian = false := by decide
example : ({ claim with inCanada := false } : Holding).foreign = true := by decide
-- A bituminous sands mining right is not a (b) mineral right.
example : ({ claim with bituminous := true } : Holding).paragraph = none := by decide
-- A partner's share of a partnership's lease cost, elected out: none.
example : (Expense.mk (.property lease) 250000_00 ⟨2026, 1, 1⟩ 0 true true).kinds.total = 0 := by decide

-- Principal-business corporations: a miner, a manufacturer with 30% of its business in fabricating metals, and a
-- holding company of related miners.
example : principalBusiness [(.mining, 800000), (.other, 200000)] = true := by decide
example : principalBusiness [(.fabrication, 300000), (.other, 700000)] = false := by decide
example : principalBusiness [] 950000 = true := by decide

example : (explain dryHole).conclusion = true := by decide

end Canteen.Tests.ResourceExpenseKinds
