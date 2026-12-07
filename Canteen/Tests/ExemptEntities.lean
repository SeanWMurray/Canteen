import Canteen.ITA.S149.ExemptEntities

/-!
# Tests: 149(1)(c) to (e), (i) to (n), (1.1) to (4), (8), (9), (11)

Constructed examples.
-/

namespace Canteen.Tests.ExemptEntities

open Canteen Canteen.ITA Canteen.ITA.ExemptEntities

-- (d): a provincial Crown corporation, wholly owned; (d.1): 92% owned, the rest by employees.
def hydro : PublicCorp := { holdings := [(.crown, 10000)] }
example : hydro.exemptUnder = some .d := by decide
example : ({ holdings := [(.crown, 9200), (.other, 800)] } : PublicCorp).exemptUnder = some .d1 := by decide
-- (d.2), (d.4): a subsidiary of the Crown corporation, and its subsidiary.
example : ({ holdings := [(.publicCorp .d, 10000)] } : PublicCorp).exemptUnder = some .d2 := by decide
example : ({ holdings := [(.publicCorp .d1, 10000)] } : PublicCorp).exemptUnder = some .d4 := by decide
-- (d.3)(ii): 50% by a city and 45% by the province.
example : ({ holdings := [(.municipality, 5000), (.crown, 4500), (.other, 500)] } : PublicCorp).exemptUnder
    = some .d3 := by decide

-- (d.5): a city's 95%-owned utility with $10,000,000 of income, $800,000 from outside the city: exempt; $1,500,000:
-- not, unless (1.2) it is regulated utility income.
def utility (o : List (Outside × Cents)) : PublicCorp :=
  { holdings := [(.municipality, 9500), (.other, 500)], income := 10000000_00, outside := o }
example : (utility [(.other, 800000_00)]).exemptUnder = some .d5 := by decide
example : (utility [(.other, 1500000_00)]).exemptUnder = none := by decide
example : (utility [(.regulatedUtility, 1500000_00)]).exemptUnder = some .d5 := by decide
-- (d.6): wholly owned by the utility and the city.
example : ({ holdings := [(.publicCorp .d5, 6000), (.municipality, 4000)], income := 1 } : PublicCorp).exemptUnder
    = some .d6 := by decide

-- (1.3): a private investor with 15% of the votes; (1.1): a private option to buy 20%.
example : ({ hydro with privateVotesBp := 1500 } : PublicCorp).exemptUnder = none := by decide
example : ({ hydro with afterRights := some [(.crown, 8000), (.other, 2000)] } : PublicCorp).exemptUnder = none := by
  decide
-- An option over 5% only: still exempt.
example : ({ hydro with afterRights := some [(.crown, 9500), (.other, 500)] } : PublicCorp).exemptUnder = some .d := by
  decide

-- (l): a golf club operated as a non-profit: exempt; one paying out surplus to members: not.
example : (Organization.nonProfit false false false).exempt = true := by decide
example : (Organization.nonProfit false false true).exempt = false := by decide
-- (e): a chamber of commerce.
example : (Organization.agricultural false).exempt = true := by decide
-- (j): a research corporation spending $950,000 of $1,000,000 of gross revenue: exempt; $850,000: not; one carrying
-- on a business: not.
example : (Organization.research true false false false 950000_00 1000000_00 0).exempt = true := by decide
example : (Organization.research true false false false 850000_00 1000000_00 0).exempt = false := by decide
example : (Organization.research true false false true 950000_00 1000000_00 0).exempt = false := by decide
-- (8): control acquired only by buying shares; (9): $200,000 deducted this year, $150,000 added back.
example : acquiredControl 6000 true = true ∧ acquiredControl 6000 false = false := by decide
example : researchGross 1000000_00 100000_00 200000_00 150000_00 = 1050000_00 := by decide
-- (2): a $40,000 taxable capital gain is ignored in the tests.
example : incomeForTests 240000_00 40000_00 0 = 200000_00 := by decide

example : (explain hydro).conclusion = true := by decide

end Canteen.Tests.ExemptEntities
