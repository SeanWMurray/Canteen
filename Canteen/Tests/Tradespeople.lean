import Canteen.ITA.S8.Tradespeople

/-!
# Tests: tradespeople's tools and the labour mobility deduction (8(1)(s), (t), 8(6.1), (14))

Constructed examples; the indexed threshold is taken as $1,433.
-/

namespace Canteen.Tests.Tradespeople

open Canteen Canteen.ITA Canteen.ITA.Tradespeople

-- Jo, an electrician earning $62,000, buys $2,000 of certified new tools: $567 over the threshold.
def jo : ToolYear := { tradesperson := true, toolCost := 200000, tradeIncome := 6200000, threshold := 143300 }
example : toolDeduction jo = 56700 := by decide

-- $4,000 of tools: capped at $1,000.
def joBig : ToolYear := { jo with toolCost := 400000 }
example : toolDeduction joBig = 100000 := by decide

-- An apprentice in her first months earns $1,200 and has $1,000 of net grants; $3,000 of tools are limited to $2,200.
def apprentice : ToolYear :=
  { tradesperson := true, toolCost := 300000, tradeIncome := 120000, netGrants := 100000, threshold := 143300 }
example : toolDeduction apprentice = 76700 := by decide

-- Not a tradesperson: nothing.
def notTrades : ToolYear := { jo with tradesperson := false }
example : toolDeduction notTrades = 0 := by decide

-- Jo takes a four-month construction contract 400 km from home, spending $7,500 on lodging and the round trip and
-- earning $24,000 there: $7,500. A second site with $6,000 of costs and $8,000 of income gives $4,000; the total is
-- limited to $10,000.
def north : Relocation := { eligible := true, expenses := 750000, siteIncome := 2400000 }
def east : Relocation := { eligible := true, expenses := 600000, siteIncome := 800000 }
example : relocationDeduction north = 750000 := by decide
example : relocationDeduction east = 400000 := by decide
example : mobilityDeduction true [north, east] = 1000000 := by decide

-- A job only 80 km farther from home than the lodging is not an eligible temporary relocation.
def tooClose : Relocation := { north with eligible := false }
example : mobilityDeduction true [tooClose] = 0 := by decide

example : (explain jo).conclusion = true := by decide
