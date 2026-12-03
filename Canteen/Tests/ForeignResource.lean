import Canteen.ITA.S66.ForeignResource

/-!
# Tests: foreign resource expenses, 66.21

A Canadian resource company with $1 million of foreign resource expense pool in each of two countries. Constructed
examples.
-/

namespace Canteen.Tests.ForeignResource

open Canteen Canteen.ITA Canteen.ITA.ForeignResource

def x : Country := { name := "Country X", acfre := 100000000, income := 40000000 }
def y : Country := { name := "Country Y", acfre := 100000000 }

-- One country with $400,000 of income from it: 30% of the pool, $300,000.
def one : Facts := { countries := [x], totalIncome := 40000000, base66_4 := 40000000 }
example : paraA one x = 30000000 := by decide
-- Only $50,000 of income there: the 10% floor, $100,000.
example : paraA { one with totalIncome := 5000000 } { x with income := 5000000 } = 10000000 := by decide
-- Emigrating: the whole pool, up to the income: $400,000.
example : paraA { one with emigrating := true } x = 40000000 := by decide

-- Two countries: X $300,000 and Y $100,000 under (a); a global limit of $200,000 designated to Y.
def two : Facts := { countries := [x, { y with designated := 20000000 }], totalIncome := 40000000, base66_4 := 90000000 }
example : totalA two = 40000000 ∧ globalLimit two = 20000000 := by decide
example : deduction two { y with designated := 20000000 } = 30000000 := by decide
-- Designating more than the limit: not valid.
example : deduction { two with countries := [x, { y with designated := 25000000 }] } { y with designated := 25000000 } = 10000000 := by decide
-- (3): a pool $50,000 negative.
example : negative 100000000 105000000 = 5000000 := by decide

end Canteen.Tests.ForeignResource
