import Canteen.ITA.S95.BaseErosion

/-!
# Tests: the base erosion rules, 95(2)(a.1) to (a.4), (b)

Constructed examples.
-/

namespace Canteen.Tests.BaseErosion

open Canteen Canteen.ITA Canteen.ITA.BaseErosion

-- (a.1): an affiliate buys from its Canadian parent and resells to arm's length customers: the 90% test is met; nothing.
example : salesIncluded [{ income := 10000000, grossRevenue := 100000000, canadianCost := .fact true, armsLength := true }] = 0 := by decide
-- An affiliate buys abroad and sells to its Canadian parent (whose cost it becomes): $100,000 of foreign accrual
-- property income.
example : salesIncluded [{ income := 10000000, grossRevenue := 100000000, canadianCost := .judged "J-COST-RELEVANT" true, armsLength := false }] = 10000000 := by
  decide
-- (ii)(A): goods it manufactures in its own country, sold to the parent: not caught.
example : salesIncluded [{ income := 10000000, grossRevenue := 100000000, canadianCost := .fact true, localProperty := true, armsLength := false }] = 0 := by
  decide
-- 85% of sales at arm's length is not enough: the $20,000 earned on sales to the parent is caught.
example : salesIncluded [{ income := 5000000, grossRevenue := 85000000, canadianCost := .fact false, armsLength := true },
    { income := 2000000, grossRevenue := 15000000, canadianCost := .fact true, armsLength := false }] = 2000000 := by decide

-- (a.2): $50,000 from insuring Canadian risks; 95% of premiums are foreign arm's length: nothing; 80%: all of it.
example : insuranceIncluded 5000000 0 100000000 95000000 = 0 ∧ insuranceIncluded 5000000 0 100000000 80000000 = 5000000 := by decide
-- (a.3): $30,000 of interest from Canadian borrowers; 96% of debt revenue from arm's length non-residents: nothing; 80%:
-- all of it.
example : debtIncluded 3000000 50000000 48000000 = 0 ∧ debtIncluded 3000000 50000000 40000000 = 3000000 := by decide
-- (a.4): $100,000 of interest from a foreign partnership 60% of whose income goes to Canadians: $60,000.
example : partnershipDebtIncluded 10000000 6000 false = 6000000 := by decide

-- (b): $200,000 of management fees deductible by the Canadian parent, and $300,000 from arm's length foreign clients:
-- $200,000 is not active business income.
example : servicesIncluded [{ income := 20000000, deductibleInCanada := .fact true }, { income := 30000000, deductibleInCanada := .fact false }] = 20000000 := by
  decide
-- (b)(ii): services performed by the parent's own employees for foreign clients: caught too.
example : servicesIncluded [{ income := 30000000, deductibleInCanada := .fact false, performedByCanadian := true }] = 30000000 := by decide

end Canteen.Tests.BaseErosion
