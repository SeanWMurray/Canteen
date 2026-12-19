import Canteen.ITA.S8.CommissionExpenses

/-!
# Tests: commissioned salespeople and employees' vehicles and aircraft (8(1)(f), (j))

Constructed examples.
-/

namespace Canteen.Tests.CommissionExpenses

open Canteen Canteen.ITA Canteen.ITA.CommissionExpenses

-- Raj sells equipment on the road and earns $18,000 of commissions; he spends $14,000 (including $9,000 of car and
-- travel costs, $3,000 of client entertainment after 67.1 and $2,000 of promotion), plus $2,500 of car loan interest
-- and capital cost allowance. Under (f) he deducts $14,000; under (h) only $9,000. He deducts $14,000 + $2,500.
def raj : Salesperson :=
  { commissions := 1800000, paysOwn := true, away := true, expenses := 1400000, travelAndVehicle := 900000,
    financing := 250000 }
example : commissionClaim raj = 1400000 := by decide
example : deduction raj = 1650000 := by decide

-- In a slow year with $6,000 of commissions, (f) is capped at $6,000, so (h) and (h.1) are better at $9,000.
def rajSlow : Salesperson := { raj with commissions := 600000 }
example : commissionClaim rajSlow = 600000 := by decide
example : deduction rajSlow = 1150000 := by decide

-- A salaried rep paid no commissions claims only under (h) and (h.1).
def salaried : Salesperson := { raj with onCommission := false }
example : deduction salaried = 1150000 := by decide

-- Given a tax-free per-kilometre allowance, neither (f) nor (h) is open, and with them (j).
def allowance : Salesperson := { raj with taxFreeAllowance := true }
example : deduction allowance = 0 := by decide

example : (explain raj).conclusion = true := by decide
