import Canteen.ITA.Reg5900.SurplusReorganizations

/-!
# Tests: surplus on transfers within a Canadian group, designated liquidations, and exempt deficits pushed down,
# Regulation 5905(5), (7) to (7.4)

Constructed examples.
-/

namespace Canteen.Tests.SurplusReorganizations

open Canteen Canteen.ITA Canteen.ITA.SurplusReorganizations
open Canteen.ITA.SurplusAccounts (Accounts)

-- 5905(5): Canco sells its 60% of an affiliate to its Canadian sister, which already holds the other 40%. The
-- affiliate has $1,000,000 of exempt surplus and a $200,000 taxable deficit in respect of each. The sister's opening
-- accounts are 60% of Canco's and 40% of its own, over its 100% after: the same $1,000,000 and −$200,000.
def accounts : Accounts := { exempt := 1000000_00, taxable := -200000_00 }
def sale : Transfer := { disposer := accounts, acquirer := accounts, disposerSep := 600000, acquirerSepBefore := 400000,
                         acquirerSepAfter := 1000000 }
example : sale.opening.exempt = 1000000_00 ∧ sale.opening.taxable = -200000_00 := by decide
-- Selling only half of its 60% (30% of the affiliate) to a sister holding nothing: 1,000,000 × 30 / 30.
example : ({ disposer := accounts, disposerSep := 300000, acquirerSepAfter := 300000 } : Transfer).opening.exempt
    = 1000000_00 := by decide

-- 5905(7): an affiliate holding 60% of one being liquidated, with $500,000 of net surplus: a $300,000 dividend.
example : liquidationDividend 500000_00 600000 = 300000_00 := by decide

-- 5905(7.1), (7.2): Holdco has a $300,000 exempt deficit and owns all of Opco, whose tax-free surplus balance is
-- $1,000,000. Opco's shares are moved up to Canco: Opco's exempt surplus falls by $300,000, and Holdco's deficit is
-- gone.
def opco : Acquired := { name := "Opco", deficitSepBefore := 1000000, deficitSepAfter := 0, toCorporation := true,
                         taxFreeSurplus := 1000000_00 }
def pushDown : Facts := { deficit := 300000_00, acquired := [opco] }
example : pushDown.reductions = [300000_00] ∧ pushDown.deficitAfter = 0 := by decide
-- If Holdco held only half of Opco: Opco's surplus falls by 300,000 / 50% = $600,000, which at 50% clears the deficit.
example : ({ pushDown with acquired := [{ opco with deficitSepBefore := 500000 }] } : Facts).reductions = [600000_00] :=
  by decide
-- Opco moves to a sister affiliate but Holdco keeps the same percentage in it: (7.1) does not apply.
example : ({ opco with toCorporation := false, deficitSepAfter := 1000000 } : Acquired).caught = false := by decide

-- Two acquired affiliates, balances of $200,000 and $500,000, each designated at only $100,000: (7.3) applies, since
-- the lesser of the $300,000 deficit and $700,000 exceeds $200,000, and the Minister's amounts are used.
def a1 : Acquired := { name := "A1", deficitSepBefore := 1000000, deficitSepAfter := 0, toCorporation := true,
                       taxFreeSurplus := 200000_00, designated := some 100000_00 }
def a2 : Acquired := { a1 with name := "A2", taxFreeSurplus := 500000_00, subordinates := [400000] }
def two : Facts := { deficit := 300000_00, acquired := [a1, a2] }
example : two.shortfall = true ∧ two.reductions = [100000_00, 100000_00] := by decide
example : ({ two with ministerAmounts := some [200000_00, 100000_00] } : Facts).reductions = [200000_00, 100000_00] ∧
    ({ two with ministerAmounts := some [200000_00, 100000_00] } : Facts).deficitAfter = 0 := by decide
-- (7.2)(c): a subordinate affiliate holding A2 directly at 40% adds $40,000.
example : two.subordinateAdditions = [[], [40000_00]] := by decide

example : (explain pushDown).conclusion = true := by decide

end Canteen.Tests.SurplusReorganizations
