import Canteen.ITA.S12.PrescribedInducements

/-!
# Tests: amounts prescribed out of 12(1)(x) (Regulation 7300)

Constructed examples.
-/

namespace Canteen.Tests.PrescribedInducements

open Canteen Canteen.ITA Canteen.ITA.PrescribedInducements

-- A cement company receives $3,000,000 of emissions allowances under a provincial cap-and-trade law: prescribed, so
-- nothing is included under 12(1)(x).
def allowances : Inducements.Facts := { amount := 300000000 }
example : Inducements.inclusion allowances = 300000000 := by decide
example : Inducements.inclusion (withPrescribed allowances .emissionsAllowance) = 0 := by decide

-- An aboriginal capital corporation, owned by First Nations members' trusts, receives $500,000 to lend to aboriginal
-- businesses: prescribed. The same grant to a corporation with other shareholders is included.
def grant : Inducements.Facts := { amount := 50000000 }
example : Inducements.inclusion (withPrescribed grant (.aboriginalCapital .aboriginal true)) = 0 := by decide
example : Inducements.inclusion (withPrescribed grant (.aboriginalCapital .other true)) = 50000000 := by decide

-- A battery maker's contribution under its 2023 special contribution agreement is prescribed; a different production
-- subsidy is not.
example : (Kind.batteryContribution true).prescribed = true ∧ (Kind.batteryContribution false).prescribed = false := by
  decide

-- A forgiven Canada student loan is prescribed.
example : (Kind.studentLoanForgiveness true).prescribed = true := by decide

#guard (explain .emissionsAllowance).conclusion
