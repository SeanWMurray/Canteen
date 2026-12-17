import Canteen.ITA.S52.StockDividendCost

/-!
# Tests: the amount and cost of a stock dividend, and a converted obligation (248(1), 52(3), 51.1)

Constructed examples.
-/

namespace Canteen.Tests.StockDividendCost

open Canteen Canteen.ITA Canteen.ITA.StockDividendCost

-- Opco pays a stock dividend of preferred shares worth $500,000, adding $100 to their paid-up capital.
def sd : StockDividend := { pucIncrease := 10000, value := 50000000 }
-- Its amount is the paid-up capital increase, $100; where 112(2.1) applies, the greater, $500,000.
example : sd.amount = 10000 ∧ ({ sd with context := .specialRule } : StockDividend).amount = 50000000 := by decide
-- Under 191.1, the greater for Part VI.1, and the paid-up capital increase for anything else.
example : ({ sd with context := .partVI1 true } : StockDividend).amount = 50000000 ∧
    ({ sd with context := .partVI1 false } : StockDividend).amount = 10000 := by decide

-- An individual shareholder: the shares cost $100, the amount.
example : cost sd { individual := true } = 10000 := by decide
-- The same, with $500,000 also included under 15(1.1): $500,100.
example : cost sd { individual := true, included151 := 50000000 } = 50010000 := by decide

-- Holdco, a corporation, deducts the $100 under 112(1), all within safe income: the shares cost $100.
def holdco : Shareholder := { individual := false, deductible := 10000, safePart := 10000 }
example : cost sd holdco = 10000 ∧ (explain sd holdco).conclusion = true := by decide
-- None of it within safe income: (A) is nil; with a $499,900 reduction under 55(2.3)(b), the shares cost $499,900.
example : cost sd { holdco with safePart := 0 } = 0 := by decide
example : cost sd { holdco with safePart := 0, reduction55 := 49990000 } = 49990000 := by decide
-- With a $499,900 gain deemed by 55(2)(c) instead: the same cost.
example : cost sd { holdco with safePart := 0, gain55c := 49990000 } = 49990000 := by decide
-- Not a dividend: nil.
example : cost { sd with isDividend := false } holdco = 0 := by decide

-- A $1,000,000 convertible debenture with an adjusted cost base of $950,000 is converted, under its terms, into a new
-- $1,000,000 debenture of the same debtor worth $1,100,000: proceeds and cost $950,000, no gain.
def conv : Conversion :=
  { sameDebtorCapital := true, underItsTerms := true, oldPrincipal := 100000000, newPrincipal := 100000000,
    acb := 95000000, valueOtherwise := 110000000 }
example : conv.amount = 95000000 ∧ conv.gain = 0 := by decide
-- A new principal of $1,100,000: 51.1 does not apply, and the $150,000 gain is realized.
example : ({ conv with newPrincipal := 110000000 } : Conversion).gain = 15000000 := by decide

end Canteen.Tests.StockDividendCost
