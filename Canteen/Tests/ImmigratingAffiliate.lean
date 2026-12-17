import Canteen.ITA.Reg5900.ImmigratingAffiliate

/-!
# Tests: the FAPI of a foreign affiliate that becomes resident in Canada (Regulations 5907(13) to (15))

Constructed examples.
-/

namespace Canteen.Tests.ImmigratingAffiliate

open Canteen Canteen.ITA Canteen.ITA.ImmigratingAffiliate

-- Pubco's Irish affiliate moves its central management to Canada. At the end of its last foreign year it has
-- $1,000,000 of taxable surplus and $125,000 of underlying foreign tax; its 128.1(1)(b) deemed dispositions would
-- have attracted $40,000 of Irish tax ($10,000 of it relieved by treaty).
def irish : Accounts :=
  { taxableSurplus := 100000000, gainTax := [⟨4000000, 1000000⟩], underlyingForeignTax := 12500000 }
example : total irish.gainTax = 3000000 := by decide
-- X(a) = 1,000,000 − 30,000 = 970,000; G = 125,000 + 30,000 = 155,000; X(b) = 155,000 × 3 = 465,000.
example : irish.xa = 97000000 ∧ irish.g = 15500000 := by decide
example : irish.xb 40 = 46500000 := by decide
-- X = 505,000, and with no hybrid surplus the prescribed amount is $505,000.
example : prescribed irish true = 50500000 := by decide
-- A CCPC (relevant tax factor 1.9): X(b) = 155,000 × 0.9 = 139,500, so X = 830,500.
example : prescribed irish false = 83050000 := by decide
-- $600,000 of earlier 92(1)(a) additions (FAPI already taxed) more than covers the rest: nothing is prescribed.
example : prescribed { irish with additions92 := 60000000 } true = 0 := by decide

-- Hybrid surplus of $400,000 with $20,000 of hybrid underlying tax: Y(a) = 400,000; Y(b) = 20,000 × 3.5 + 200,000 =
-- 270,000; Y = 130,000.
def hybrid : Accounts := { taxableSurplus := 0, hybridSurplus := 40000000, hybridUnderlyingTax := 2000000 }
example : hybrid.yb 40 = 27000000 := by decide
example : prescribed hybrid true = 13000000 := by decide

-- The prescribed amount is added to the affiliate's FAPI for the year ending just before.
example : (withPrescribed { propertyIncome := 1000000 } irish true).fapi = 51500000 := by decide

#guard (explain irish true).conclusion
#guard !(explain { taxableSurplus := 0 } true).conclusion
