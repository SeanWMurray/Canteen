import Canteen.ITA.S52.CostRules

/-!
# Tests: 52(1), (2), (7), (8), 69(14)

Constructed examples.
-/

namespace Canteen.Tests.CostRules

open Canteen Canteen.ITA Canteen.ITA.CostRules

-- 52(1): a shareholder taxed on a $30,000 15(1) benefit for a car bought from the company for $10,000: cost $40,000;
-- under section 7 (stock options): no addition here; an annuity contract: none.
example : costWithInclusion 10000_00 30000_00 false false .ordinary = 40000_00 := by decide
example : costWithInclusion 10000_00 30000_00 false true .ordinary = 10000_00 := by decide
example : costWithInclusion 10000_00 30000_00 false false .annuityContract = 10000_00 := by decide

-- 52(2): a holding company distributes land worth $500,000 (cost $200,000) as a dividend: the shareholder's cost and the
-- company's proceeds are $500,000, a $300,000 gain to the company.
example : inKind 500000_00 false = some (500000_00, 500000_00) ∧ corporationGain 500000_00 200000_00 = 300000_00 := by
  decide

-- 52(7): a branch's property worth $5,000,000 transferred for shares adding $3,000,000 of paid-up capital: $3,000,000.
example : branchShareCost 5000000_00 3000000_00 = 3000000_00 := by decide

-- 52(8): a US company continuing into Canada: its US shareholder's shares (cost $100,000, worth $900,000) cost $900,000;
-- a Canadian shareholder keeps $100,000.
example : immigrationCost 100000_00 900000_00 true false = 900000_00 := by decide
example : immigrationCost 100000_00 900000_00 false false = 100000_00 := by decide

-- 69(14): a corporation formed mid-series by the vendor's parent is affiliated with the vendor from before the series.
example : affiliatedBeforeSeries true true false false = true ∧ affiliatedBeforeSeries true true true false = false := by
  decide

example : (explain 500000_00 200000_00).conclusion = true := by decide

end Canteen.Tests.CostRules
