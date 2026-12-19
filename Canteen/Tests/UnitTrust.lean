import Canteen.ITA.S108.UnitTrust

/-!
# Tests: when a trust is a unit trust (108(2), (2.1))

Constructed examples.
-/

namespace Canteen.Tests.UnitTrust

open Canteen Canteen.ITA Canteen.ITA.UnitTrust

-- An open-end mutual fund whose units are all redeemable on demand: a unit trust.
def fund : Facts := { redeemableValue := 100000000, allUnitsValue := 100000000 }
example : unitTrust fund = true := by decide
-- Only 90% redeemable, and it carries on an operating business: not.
example : unitTrust { fund with redeemableValue := 90000000, investingOnly := false } = false := by decide

-- A closed-end bond fund: 98% of property in bonds and cash, all its income from them, no issuer over 6%.
def bonds : Facts :=
  { redeemableValue := 0, allUnitsValue := 100000000, qualifyingProperty := 98000000, allProperty := 100000000,
    qualifyingIncome := 500000, allIncome := 500000, largestIssuer := 6000000 }
example : unitTrust bonds = true := by decide
-- With 15% in one company's bonds it fails the 10% test.
example : unitTrust { bonds with largestIssuer := 15000000 } = false := by decide

-- A closed-end real estate trust whose property is mostly Canadian buildings qualifies only if its units are listed.
def reit : Facts := { bonds with realProperty := 85000000 }
example : unitTrust reit = false := by decide
example : unitTrust { reit with listed := true } = true := by decide

-- A testamentary trust described by units is not a unit trust.
example : unitTrust { fund with interVivos := false } = false := by decide

#guard (explain fund).conclusion

end Canteen.Tests.UnitTrust
