import Canteen.ITA.S94.ElectingContributors

/-!
# Tests: 94(8.1), (8.2), (9), (10) to (13), (16), (17)

Constructed examples.
-/

namespace Canteen.Tests.ElectingContributors

open Canteen Canteen.ITA Canteen.ITA.ElectingContributors

-- 94(8.1): an offshore trust holding a Canadian owner's patents, to revert to the owner on request: reversionary.
example : ({ personResident := true, mayRevert := true } : HeldProperty).reversionary = true := by decide
example : ({ personResident := false, mayRevert := true } : HeldProperty).reversionary = false := by decide

-- 94(9): $100 of freeze shares contributed, worth $400,000, $1,200,000 and $900,000 over the next three years:
-- $1,200,000.
example : restrictedContribution 100_00 [400000_00, 1200000_00, 900000_00] = 1200000_00 := by decide

-- 94(10): a contribution made abroad by someone who moves to Canada 40 months later: not at a non-resident time.
example : nonResidentTimeAt true true = false ∧ nonResidentTimeAt true false = true := by decide

-- 94(11) to (13): a deemed-resident trust moves its assets to a new trust to escape 94: the new trust has a resident
-- contributor, and the 3 connected contributors carry over. Without the purpose: none.
example : ({ originalDeemedResident := true, avoidancePurpose := true } : Transfer).inherited 3 = (1, 3) := by decide
example : ({ originalDeemedResident := true, avoidancePurpose := false } : Transfer).inherited 3 = (0, 0) := by decide

-- 94(16): an electing contributor with $300,000 contributed, and $200,000 jointly with one other, of $1,000,000 from
-- all resident and connected contributors (the other joint contributor's $100,000 share included); $250,000 of trust
-- income less $50,000 of loss carryforwards: 400/1,000 × $200,000 = $80,000.
def mine : List Contribution := [{ amount := 300000_00 }, { amount := 200000_00, jointContributors := 2 }]
def all : List Contribution := mine ++ [{ amount := 200000_00, jointContributors := 2 }, { amount := 500000_00 }]
example : electingIncome mine all 250000_00 50000_00 = 80000_00 := by decide
-- (16)(c), (d): $30,000 of US income designated of $60,000 from the US, with $9,000 of US tax: $4,500 passes.
example : foreignSource 30000_00 60000_00 = 30000_00 ∧ foreignTaxPassed 9000_00 30000_00 60000_00 = 4500_00 := by decide
-- Designating more than the source income: capped.
example : foreignSource 90000_00 60000_00 = 60000_00 := by decide

-- 94(17): the other joint contributor's tax is $50,000, $35,000 without the contribution, $5,000 already recovered:
-- $10,000.
example : jointRecoverable 50000_00 35000_00 5000_00 = 10000_00 := by decide

example : (explain mine all 250000_00 50000_00).conclusion = true := by decide

end Canteen.Tests.ElectingContributors
