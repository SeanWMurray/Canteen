import Canteen.ITA.S142.MarkToMarketChanges

/-!
# Tests: property moving in and out of mark-to-market, 142.5(1), (2); 142.6(1.3) to (1.6), (2), (3), (7)

Constructed examples.
-/

namespace Canteen.Tests.MarkToMarketChanges

open Canteen Canteen.ITA Canteen.ITA.MarkToMarketChanges

-- (1.4): a bank's $1,000 payment card corporation share, prescribed all of the first year (worth $1,500 at its end),
-- stops being prescribed in the second when worth $1,800: $800 on its own account, then $200 of income to the $2,000
-- year-end value; sold in the third for $1,700, a $300 loss on income account. $700 in all.
def card : List Year :=
  [ { markToMarket := false, endValue := 150000 },
    { markToMarket := true, endValue := 200000, became := some 180000 },
    { markToMarket := true, endValue := 170000 } ]
example : history 100000 card = [⟨0, 0⟩, ⟨20000, 80000⟩, ⟨-30000, 0⟩] := by decide
example : total (history 100000 card) = 70000 := by decide

-- (1.6): a $3,000 share of a corporation in which the bank had a significant interest during the first year, worth
-- $5,000 at its end and mark-to-market property after: $2,000 on its own account then; $500 of income lost in the
-- second year; $1,500 gained on the sale for $6,000 in the third.
def significant : List Year :=
  [ { markToMarket := false, endValue := 500000, significantInterest := true },
    { markToMarket := true, endValue := 450000 },
    { markToMarket := true, endValue := 600000 } ]
example : history 300000 significant = [⟨0, 200000⟩, ⟨-50000, 0⟩, ⟨150000, 0⟩] := by decide

-- Without a deeming rule: a bond that becomes fair value property in the second year brings its whole accrued gain
-- into income then.
example : history 100000 [{ markToMarket := false, endValue := 120000 }, { markToMarket := true, endValue := 130000 }] =
    [⟨0, 0⟩, ⟨30000, 0⟩] := by decide

-- A bond marked in the first year that stops being fair value property: its year-end value is its cost; the gain to
-- the $10,500 sale is recognized only on disposition.
example : history 1000000 [{ markToMarket := true, endValue := 1020000 }, { markToMarket := false, endValue := 1030000 },
    { markToMarket := false, endValue := 1050000 }] = [⟨20000, 0⟩, ⟨0, 0⟩, ⟨0, 30000⟩] := by decide

-- (3): inventory excludes specified debt obligations and mark-to-market property. (7): 18(13) does not apply to them.
example : inventory true false = false ∧ inventory false true = false ∧ inventory false false = true := by decide
example : superficialLossRule true true false = false ∧ superficialLossRule false true false = true := by decide

end Canteen.Tests.MarkToMarketChanges
