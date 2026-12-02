import Canteen.ITA.S125_4.FilmCredits

/-!
# Tests: film and video production credits, 125.4, 125.5

A Canadian production costing $2 million, with $200,000 of other assistance. Constructed examples.
-/

namespace Canteen.Tests.FilmCredits

open Canteen Canteen.ITA Canteen.ITA.FilmCredits

def film : Production := { labour := 90000000, cost := 200000000, assistance := 20000000 }

-- 125.4: $900,000 of labour, within 60% of the $1.8 million net cost: a $225,000 credit.
example : film.qualified = 90000000 ∧ film.credit = 22500000 := by decide
-- $1.5 million of labour: capped at $1.08 million: $270,000, 15% of the net cost.
example : ({ film with labour := 150000000 }).credit = 27000000 := by decide
-- (5): the credit reduces the production's cost: $1,575,000.
example : film.costAfterCredit = 157500000 := by decide
-- No certificate: no credit.
example : ({ film with certified := false }).credit = 0 := by decide
-- A second year: $400,000 more labour, with $900,000 qualified before, against the same cap.
example : ({ film with labour := 40000000, earlierLabour := 90000000, earlierQualified := 90000000 }).qualified = 18000000 := by decide

-- 125.5: a foreign studio's Canadian service work, $1 million of Canadian labour less $100,000 of assistance: 16%.
example : ({ canadianLabour := 100000000, assistance := 10000000 } : Services).credit = 14400000 := by decide

end Canteen.Tests.FilmCredits
