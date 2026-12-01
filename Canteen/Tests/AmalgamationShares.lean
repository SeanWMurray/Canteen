import Canteen.ITA.S87.AmalgamationShares

/-!
# Tests: amalgamations: paid-up capital, options, obligations, triangular mergers (87(3), (3.1), (5) to (7), (9))

Constructed examples.
-/

namespace Canteen.Tests.AmalgamationShares

open Canteen Canteen.ITA Canteen.ITA.AmalgamationShares

-- 87(3): the new corporation's common shares are given $1,000,000 of stated capital, but the predecessors' shares (not
-- held by each other) had $600 of paid-up capital: ground to $600.
def common : ShareClass := { name := "common", puc := 100000000 }
example : paidUpCapital [common] 60000 false common = 60000 := by decide
-- Two classes, $600,000 and $400,000 stated, against $200,000: $120,000 and $80,000.
def prefs : ShareClass := { name := "preferred", puc := 40000000 }
def common2 : ShareClass := { name := "common", puc := 60000000 }
example : paidUpCapital [common2, prefs] 20000000 false common2 = 12000000 ∧ paidUpCapital [common2, prefs] 20000000 false prefs = 8000000 := by
  decide
-- 87(3)(b): a later redemption makes $100,000 more of 84(3) dividends on the common: $100,000 added back.
example : paidUpCapital [common2, prefs] 20000000 false common2 10000000 0 = 22000000 := by decide
-- 87(3.1): identical classes carried over, on the election: no grind.
example : paidUpCapital [common] 60000 true common = 100000000 := by decide

-- 87(5): an option on a predecessor's shares with a $5,000 cost becomes one on the new corporation's: no gain.
def option : Exchange := { adjustedCostBase := 500000, valueReceived := 700000 }
example : option.proceeds = 500000 ∧ option.newCost = 500000 := by decide
-- Cash received too (not only the new option): disposed of at the value received.
example : ({ option with qualifies := false } : Exchange).proceeds = 700000 := by decide
-- The new option is taxable Canadian property for 59 months if the old was.
example : optionTCP option true 59 = true ∧ optionTCP option true 60 = false := by decide
-- 87(6): a bond for a bond paying more at maturity: not rolled.
example : ({ option with sameMaturityAmount := false } : Exchange).proceeds = 700000 := by decide

-- 87(9)(c): Parent owns all of the new corporation, whose money and cost amounts are $3,000,000 against $1,000,000 of
-- debts; Parent's cost of the predecessor shares it held was $1,200,000: $800,000 of room. The common shares cost
-- $500,000 under 87(4)(b) and are worth $1,500,000; Parent designates $900,000: $800,000 bumps the cost to $1,300,000.
def tri : Triangular := { moneyAndCostAmounts := 300000000, debts := 100000000, predecessorAcb := 120000000, classes := [(50000000, 150000000, 90000000)] }
example : tri.room = 80000000 ∧ tri.costs = [130000000] := by decide
-- Designating $1,200,000 against $1,000,000 of value over cost and $800,000 of room: still $800,000.
example : ({ tri with classes := [(50000000, 150000000, 120000000)] } : Triangular).costs = [130000000] := by decide
-- Not all the shares: no bump.
example : ({ tri with ownsAll := false } : Triangular).costs = [50000000] := by decide

end Canteen.Tests.AmalgamationShares
