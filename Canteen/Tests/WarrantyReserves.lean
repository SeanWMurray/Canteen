import Canteen.ITA.S20.WarrantyReserves

/-!
# Tests: 20(1)(m.1), 20(6), (7)

Constructed examples.
-/

namespace Canteen.Tests.WarrantyReserves

open Canteen Canteen.ITA Canteen.ITA.WarrantyReserves

-- An appliance maker sells $500,000 of three-year extended warranties on its own products; a reasonable reserve is
-- $300,000, but it insured only $180,000 of the later liability with a Canadian insurer: $180,000.
def appliances : Warranty :=
  { armsLength := true, ownManufacture := true, reasonableReserve := 300000_00,
    insuredPortion := 180000_00 }
example : appliances.reserve = 180000_00 := by decide
-- Warranties on other makers' products, or sold to a related dealer: no reserve.
example : ({ appliances with ownManufacture := false } : Warranty).reserve = 0 := by decide
example : ({ appliances with armsLength := false } : Warranty).reserve = 0 := by decide

-- 20(6): an airline claims a $2,000,000 reserve for unflown tickets, having received $1,500,000 in the year for them:
-- $1,500,000.
example : foodOrTransportReserve 2000000_00 1500000_00 = 1500000_00 := by decide

-- 20(7): no reserve for warranties, cash-method farms or reclamation; a non-life insurer up to the prescribed amount.
example : allowed .warranty 100000_00 0 = 0 ∧ allowed .reclamation 100000_00 0 = 0 := by decide
example : allowed .cashMethodFarm 100000_00 0 = 0 := by decide
example : allowed (.insurance true) 100000_00 80000_00 = 80000_00 := by decide
example : allowed (.insurance false) 100000_00 80000_00 = 0 := by decide
example : allowed .goodsOrServices 100000_00 0 = 100000_00 := by decide

example : (explain appliances).conclusion = true := by decide

end Canteen.Tests.WarrantyReserves
