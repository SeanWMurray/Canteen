import Canteen.ITA.S138.InsurerCarryingCost

/-!
# Tests: a life insurer's carrying cost on idle land and construction, Regulation 2410

Constructed examples.
-/

namespace Canteen.Tests.InsurerCarryingCost

open Canteen Canteen.ITA Canteen.ITA.InsurerCarryingCost

-- Land held for future development, cost $10,000,000 all year, no debt, the prescribed rate 5% throughout, earning
-- $100,000 as a parking lot: the carrying cost is $500,000 and the prescribed amount $400,000, added to the land's
-- cost.
def land : Period := { days := 365, rates := [⟨365, 500⟩], costAtStart := 10000000_00, income := 100000_00 }
example : land.carrying = 500000_00 ∧ land.prescribed = 400000_00 := by decide
example : (land.toPeriod .idleLand).included = 400000_00 ∧
    (land.toPeriod .idleLand).addedTo = MultinationalInsurers.AddedTo.landCost := by decide
-- Earning $600,000, nothing is prescribed.
example : ({ land with income := 600000_00 }).prescribed = 0 := by decide

-- A building under construction: cost $2,000,000 at the start, $3,650,000 spent on day 182 (183 days to go), and
-- $1,000,000 of fair-rate construction debt. Average cost $3,830,000, average debt $1,000,000; the rate is 5% for 181
-- days and 6% for 184: carrying cost $155,766.30.
def tower : Period := { days := 365, rates := [⟨181, 500⟩, ⟨184, 600⟩], costAtStart := 2000000_00,
                        expenditures := [⟨182, 3650000_00⟩], debtAtStart := 1000000_00 }
example : tower.averageCost = 3830000_00 ∧ tower.averageDebt = 1000000_00 ∧ tower.averageRateBp = 550 ∧
    tower.prescribed = 155766_30 := by decide
-- Borrowing another $1,000,000 on day 100 and repaying $500,000 on day 300: average debt $1,636,986.30 and carrying
-- cost $120,705.87.
def financed : Period := { tower with borrowings := [⟨100, 1000000_00⟩], repayments := [⟨300, 500000_00⟩] }
example : financed.averageDebt = 1636986_30 ∧ financed.prescribed = 120705_87 := by decide
-- Fully debt-financed: nil.
example : ({ tower with debtAtStart := 6000000_00 }).prescribed = 0 := by decide

-- Lent to an affiliate that builds it, with the joint election: the insurer includes the amount and it is added to the
-- affiliate's capital cost of the building; without the election, to the cost of the insurer's shares of it.
example : (tower.toPeriod .buildingUnderConstruction false true true).included = 155766_30 ∧
    (tower.toPeriod .buildingUnderConstruction false true true).addedTo =
      MultinationalInsurers.AddedTo.transfereeBuildingCapitalCost ∧
    (tower.toPeriod .buildingUnderConstruction false true false).addedTo =
      MultinationalInsurers.AddedTo.sharesOfTransferee := by decide
-- Property outside the Canadian insurance business, not transferred: nothing is included.
example : (tower.toPeriod .buildingUnderConstruction false).included = 0 := by decide

example : (explain tower).conclusion = true := by decide

end Canteen.Tests.InsurerCarryingCost
