import Canteen.ITA.S127.InvestmentCredits

/-!
# Tests: the Atlantic investment tax credit and the apprenticeship job creation credit, 127(9)

Constructed examples.
-/

namespace Canteen.Tests.InvestmentCredits

open Canteen Canteen.ITA Canteen.ITA.InvestmentCredits

-- A Nova Scotia fish plant buys $500,000 of new processing equipment: 10%, $50,000; in Ontario, nothing.
example : atlanticCredit true 50000000 = 5000000 ∧ atlanticCredit false 50000000 = 0 := by decide
-- A Newfoundland mine's equipment: 10% in 2013, 5% in 2015, nil in 2016 unless grandfathered, nil from 2017.
example : resourceCredit true 2013 false 100000000 = 10000000 ∧ resourceCredit true 2015 false 100000000 = 5000000 := by decide
example : resourceCredit true 2016 false 100000000 = 0 ∧ resourceCredit true 2016 true 100000000 = 10000000 := by decide
example : resourceCredit true 2017 true 100000000 = 0 := by decide

-- Apprentices paid $35,000, $15,000 and $8,000 in their first two years: $2,000 + $1,500 + $800.
example : apprenticeships [3500000, 1500000, 800000] = 430000 := by decide

end Canteen.Tests.InvestmentCredits
