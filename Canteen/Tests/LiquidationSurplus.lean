import Canteen.ITA.Reg5900.LiquidationSurplus

/-!
# Tests: a foreign affiliate's liquidation, stock dividends and development incentives (Regulation 5907(7), (9), (10))

Constructed examples.
-/

namespace Canteen.Tests.LiquidationSurplus

open Canteen Canteen.ITA Canteen.ITA.LiquidationSurplus

-- A Dutch affiliate worth $10,000,000 is wound up into its Canadian parent: cash of $5,000,000 in March, shares of a
-- sister affiliate worth $4,000,000 in April (88(3) proceeds $3,200,000), and $1,000,000 of receivables in May. After
-- April, $9,000,000 (90%) is gone: its year is deemed to end immediately before the April distribution.
def wind : List Distribution :=
  [⟨500000000, .other⟩, ⟨400000000, .section88_3 320000000⟩, ⟨100000000, .other⟩]
example : yearEndsBefore 1000000000 wind = some 2 := by decide
-- The shares: proceeds and the parent's cost $3,200,000; the cash: its value.
example : (wind.map (·.proceeds)) = [500000000, 320000000, 100000000] := by decide
example : (wind.map (·.cost)) = [500000000, 320000000, 100000000] := by decide
-- If the April distribution were only $3,000,000, 90% is reached only in May.
example : yearEndsBefore 1000000000 [⟨500000000, .other⟩, ⟨300000000, .other⟩, ⟨200000000, .other⟩] = some 3 := by decide
-- A liquidation into another affiliate under 95(2)(e): its amount.
example : (Distribution.proceeds ⟨400000000, .para95_2e 250000000⟩) = 250000000 := by decide
-- Distributing only 80% of the value: no early year-end.
example : yearEndsBefore 1000000000 [⟨800000000, .other⟩] = none := by decide

-- A $2,000,000 stock dividend: nil for the surplus rules; a cash dividend counts.
example : dividendAmount 200000000 true = 0 := by decide
example : dividendAmount 200000000 false = 200000000 := by decide

-- A 1974 tax holiday agreement for a factory in a non-treaty country: its earnings go to exempt surplus; an export
-- incentive or a 1980 agreement does not.
example : exempt false true false true = true := by decide
example : exempt false true true true = false := by decide
example : exempt false true false false = false := by decide

#guard (explain 1000000000 wind).conclusion

end Canteen.Tests.LiquidationSurplus
