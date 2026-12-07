import Canteen.ITA.S115_2.InvestmentServices

/-!
# Tests: 115.2, 115(2.1), (2.2), (4) to (6), 115.1

Constructed examples.
-/

namespace Canteen.Tests.InvestmentServices

open Canteen Canteen.ITA Canteen.ITA.InvestmentServices

-- 115.2(1): listed shares of a Canadian REIT held at 5%: qualified; 30%: not; private Canadian real estate shares:
-- not; bonds and currency: qualified.
example : (Investment.equity true 500 true).qualified = true ∧ (Investment.equity true 3000 true).qualified = false := by decide
example : (Investment.equity false 0 true).qualified = false ∧ (Investment.equity false 0 false).qualified = true := by decide
example : Investment.debt.qualified = true ∧ Investment.currency.qualified = true := by decide
example : Service.marketingToNonResidents.designated false = false ∧ Service.management.designated false = true := by decide

-- (2)(b): a Cayman fund managed from Toronto, never marketed to Canadians, 10% owned by the manager's affiliates after
-- three years: safe; 30%: not; a Canadian prospectus: not.
def services : List Service := [.management, .trading, .administration]
example : safeHarbour true services true (.fund false false false 1100 10_00 100_00) = true := by decide
example : safeHarbour true services true (.fund false false false 1100 30_00 100_00) = false := by decide
example : safeHarbour true services true (.fund false false true 1100 10_00 100_00) = false := by decide
-- In its first year, seed money of 100% is allowed.
example : safeHarbour true services true (.fund false false false 200 100_00 100_00) = true := by decide
-- (2)(a): an affiliated individual: not.
example : safeHarbour true services true (.individual true) = false := by decide
-- (2)(c): a two-year-old partnership whose affiliated investors hold 20%, the member affiliated: safe; 30%: not.
example : safeHarbour true services true (.partnership 730 100_00 20_00 true) = true := by decide
example : safeHarbour true services true (.partnership 730 100_00 30_00 true) = false := by decide
-- Other services (e.g. trading for its own account): not.
example : safeHarbour true [.management, .other] true (.individual false) = false := by decide

-- 115(2.1), (2.2): a US actor's $200,000 under 212(5.1) without a 216.1 election: excluded; the loan-out corporation's
-- later $180,000 payment: neither deductible nor taxable.
example : actorIncluded 200000_00 false = 0 ∧ actorIncluded 200000_00 true = 200000_00 := by decide
example : actorPayment true 180000_00 = (0, 0) := by decide

-- 115(4): a US oil company closing its Calgary office with properties costing $3,000,000 worth $5,000,000: $2,000,000
-- of gains in the deemed year and a new $5,000,000 cost; resuming in the year: nothing.
def closing : Cessation := { properties := [(3000000_00, 5000000_00)] }
example : closing.gains = 2000000_00 ∧ closing.newCosts = [5000000_00] := by decide
example : ({ closing with resumed := true } : Cessation).gains = 0 := by decide

-- 115.1: a transferee of an advance pricing arrangement with the Minister's concurrence.
example : binding true false true = true ∧ binding true false false = false := by decide

example : (explain true services true (.individual false)).conclusion = true := by decide

end Canteen.Tests.InvestmentServices
