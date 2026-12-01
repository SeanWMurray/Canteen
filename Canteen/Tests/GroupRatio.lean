import Canteen.ITA.S18.GroupRatio

/-!
# Tests: the group ratio, 18.21

A consolidated group with $100 million of net income, $25 million of income tax expense, $120 million of interest
expense and $10 million capitalized, $5 million of interest income and $40 million of depreciation; $10 million of
the interest goes to a 30% shareholder (a specified non-member). Two Canadian members: Opco, with $100 million of
adjusted taxable income, and Finco, with $60 million. Constructed examples.
-/

namespace Canteen.Tests.GroupRatio

open Canteen Canteen.ITA Canteen.ITA.GroupRatio

def group : Statements := { netIncome := 10000000000, incomeTax := 2500000000, interestExpense := 12000000000, capitalizedInterest := 1000000000, interestIncome := 500000000, depreciation := 4000000000, nonMembers := [(1000000000, 0)] }

-- Specified interest expense $130 million, income $5 million; less the $10 million to the shareholder: $115 million.
example : group.sie = 13000000000 ∧ group.sii = 500000000 ∧ group.netInterestExpense = 11500000000 := by decide
-- Book income: $100M + $25M + $120M (capitalized interest left out) + $40M − $5M = $280 million.
example : group.adjustedNetBookIncome = 28000000000 := by decide
-- The group ratio: 1.1 × 115 / 280 = 45.18%.
example : group.ratioBp = 4517 := by decide
-- Each member's share: 45.18% of its adjusted taxable income.
example : group.times 10000000000 = 4517857142 ∧ group.times 6000000000 = 2710714285 := by decide

def election (opco finco : Cents) : Election := { statements := group, members := [{ name := "Opco", atiRaw := 10000000000, allocated := opco }, { name := "Finco", atiRaw := 6000000000, allocated := finco }] }

-- (c): the least of $72,285,714.27 (the ratio), $115 million (the net interest) and $160 million (the incomes).
example : (election 0 0).limit = 7228571427 := by decide
example : (election 4517857142 2710714285).valid = true := by decide
-- The allocation may be shifted between members, within the total …
example : (election 5000000000 2228571427).valid = true := by decide
-- … but not a cent over it.
example : (election 4517857142 2710714286).valid = false := by decide
-- (a): unaudited statements; (b) filed late; (e) an amendment the Minister did not permit.
example : ({ election 4517857142 2710714285 with audited := false }).valid = false := by decide
example : ({ election 4517857142 2710714285 with onTime := false }).valid = false := by decide
example : ({ election 4517857142 2710714285 with amended := true, amendmentAllowed := false }).valid = false := by decide

-- (c)(iii): a member with a $150 million negative adjusted taxable income caps the total at $10 million.
def withLoss : Election := { election 1000000000 0 with members := [{ name := "Opco", atiRaw := 10000000000, allocated := 1000000000 }, { name := "Finco", atiRaw := 6000000000, allocated := 0 }, { name := "Lossco", atiRaw := -15000000000, allocated := 0 }] }
example : withLoss.atiTotal = 1000000000 ∧ withLoss.limit = 1000000000 ∧ withLoss.valid = true := by decide

-- 18.2(2): Opco's $40 million of interest and financing expenses against $100 million of adjusted taxable income.
def opco : InterestLimitation.Facts := { ife := 4000000000, taxableIncome := 6000000000 }
-- At the fixed 30% ratio, $10 million is denied …
example : InterestLimitation.denied opco = 1000000000 := by decide
-- … at the group ratio, nothing; and Opco has no excess capacity to carry.
example : InterestLimitation.denied ((election 4517857142 2710714285).apply "Opco" opco) = 0 := by decide
example : InterestLimitation.excessCapacity ((election 4517857142 2710714285).apply "Opco" opco) = 0 := by decide
-- An ineffective election leaves the fixed ratio.
example : InterestLimitation.denied ((election 4517857142 2710714286).apply "Opco" opco) = 1000000000 := by decide

-- (4): a $5 million fair value loss counts only if elected.
example : ({ group with netFairValue := -500000000 }).adjustedNetBookIncome = 28000000000 := by decide
example : ({ group with netFairValue := -500000000, fairValueElected := true }).adjustedNetBookIncome = 28500000000 := by decide
-- A net loss year: no book income, so a nil ratio.
example : ({ group with netIncome := -40000000000 }).adjustedNetBookIncome = 0 := by decide
example : ({ group with netIncome := -40000000000 }).ratioBp = 0 := by decide

end Canteen.Tests.GroupRatio
