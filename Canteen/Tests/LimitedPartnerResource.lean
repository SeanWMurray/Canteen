import Canteen.ITA.S66.LimitedPartnerResource

/-!
# Tests: a limited partner's resource expenses, 66.8

Constructed examples.
-/

namespace Canteen.Tests.LimitedPartnerResource

open Canteen Canteen.ITA Canteen.ITA.LimitedPartnerResource

/-- Shares of $30,000 of property, $50,000 of development and $100,000 of exploration expenses, $20,000 and $10,000 of
two countries' foreign resource expenses, and $5,000 of global foreign expenses: $215,000. -/
def shares : Shares := { property := 3000000, development := 5000000, exploration := 10000000, countrySpecific := [2000000, 1000000], global := 500000 }

-- 66.8(1)(a): at risk $150,000, less $10,000 of investment tax credits: $75,000 too much.
example : shares.total = 21500000 ∧ excess shares 15000000 1000000 0 = 7500000 := by decide
-- (b): property expenses go first ($30,000), then $45,000 of development.
example : reductions 7500000 shares.ordered = [3000000, 4500000, 0, 0, 0, 0] := by decide
-- (c): the deemed shares: $140,000 in all.
example : shares.deemed 15000000 1000000 0 = { development := 500000, exploration := 10000000, countrySpecific := [2000000, 1000000], global := 500000 } ∧
    (shares.deemed 15000000 1000000 0).total = 14000000 := by decide
-- A $200,000 excess runs through exploration into the first country's expenses.
example : reductions 20000000 shares.ordered = [3000000, 5000000, 10000000, 2000000, 0, 0] := by decide
-- (2): next period's $10,000 of property expenses become $40,000, and nothing becomes $45,000 of development.
example : (shares.reduction 15000000 1000000 0).property = 3000000 ∧ (shares.reduction 15000000 1000000 0).development = 4500000 ∧
    (shares.reduction 15000000 1000000 0).exploration = 0 := by decide
example : ({ property := 1000000 } : Shares).carry { property := 3000000, development := 4500000, countrySpecific := [0, 0] } =
    { property := 4000000, development := 4500000, countrySpecific := [0, 0] } := by decide
-- Fully at risk: no reduction.
example : excess shares 30000000 1000000 0 = 0 := by decide

end Canteen.Tests.LimitedPartnerResource
