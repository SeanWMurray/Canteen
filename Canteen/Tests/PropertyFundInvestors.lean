import Canteen.ITA.S218_3.PropertyFundInvestors

/-!
# Tests: 218.3

Constructed examples.
-/

namespace Canteen.Tests.PropertyFundInvestors

open Canteen Canteen.ITA Canteen.ITA.PropertyFundInvestors

-- 218.3(1): a TSX-listed REIT unit worth $20, $15 of it Canadian real estate, qualifies; one with $9 does not; an
-- unlisted fund does not.
def reit : Investment := { listed := true, fairMarketValue := 20_00, canadianPropertyValue := 15_00 }
example : reit.qualifies = true := by decide
example : ({ reit with canadianPropertyValue := 9_00 } : Investment).qualifies = false := by decide
example : ({ reit with listed := false } : Investment).qualifies = false := by decide
-- Exactly half is not more than 50%.
example : ({ reit with canadianPropertyValue := 10_00 } : Investment).qualifies = false := by decide

-- A $10,000 return of capital, $2,000 of it already subject to Part XIII: $8,000 assessable, $1,200 withheld.
example : assessable 10000_00 2000_00 = 8000_00 := by decide
example : withheld 8000_00 = 1200_00 ∧ flatTax 8000_00 = 1200_00 := by decide

-- The investor sold units at a $5,000 loss, having received $3,000 of assessable distributions on them: a $3,000 fund
-- loss if it files on time, none otherwise.
example : fundLoss true 5000_00 3000_00 = 3000_00 ∧ fundLoss false 5000_00 3000_00 = 0 := by decide

-- 218.3(3) to (5): $8,000 of distributions, $3,000 of losses and $1,000 unused: tax 15% of $4,000 = $600; of $1,200
-- withheld, $600 is refunded.
def year : Year := { distributions := 8000_00, losses := 3000_00, unused := 1000_00 }
example : year.electiveTax = 600_00 ∧ year.refund 1200_00 = 600_00 := by decide

-- 218.3(6): a year with $2,000 of distributions and $10,000 of losses, $900 of earlier tax unrefunded: the lesser of
-- $900 and 15% of $8,000 ($1,200), $900.
def lossYear : Year := { distributions := 2000_00, losses := 10000_00, unused := 0, priorTaxUnrefunded := 900_00 }
example : lossYear.carrybackRefund = 900_00 := by decide
-- (7): a $500 refund out of $300 (three years ago) and $600 (two years ago): $0 and $400 remain.
example : applyRefund [300_00, 600_00] 500_00 = [0, 400_00] := by decide

-- 218.3(9): a resident member with a 25% share of a partnership's $4,000 of Part XIII.2 tax claims $1,000 against
-- Part I.
example : memberCredit 4000_00 1 4 = 1000_00 := by decide

example : (explain year 1200_00).conclusion = true := by decide

end Canteen.Tests.PropertyFundInvestors
