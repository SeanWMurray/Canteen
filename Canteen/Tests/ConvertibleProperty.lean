import Canteen.ITA.S51.ConvertibleProperty

/-!
# Tests: convertible property (51(1), (2), (4))

A shareholder converts class A shares of Opco (cost $50,000, worth $200,000) into class B shares.
Constructed examples.
-/

namespace Canteen.Tests.ConvertibleProperty

open Canteen Canteen.ITA Canteen.ITA.ConvertibleProperty

def classB (v : Cents) : TransferToCorporation.ShareClass := { name := "class B shares", fairMarketValue := v }
def conversion : Facts :=
  { description := "the class A shares of Opco", adjustedCostBase := 5000000, fairMarketValue := 20000000, newShares := [classB 20000000] }

-- Not a disposition; the class B shares cost $50,000.
example : disposition conversion = none ∧ cost conversion (classB 20000000) = 5000000 := by decide
-- A convertible debenture converted into shares: the same.
example : disposition { conversion with description := "the convertible debenture" } = none := by decide
-- Cash as well: not 51(1), a disposition at value.
example : ((disposition { conversion with onlyShares := false }).map (·.gain)) = some 15000000 := by decide
-- 51(4): not where section 86 applies.
example : applies { conversion with otherRollover := true } = false := by decide
-- Class B shares worth only $150,000, the $50,000 a benefit to related persons: proceeds of $100,000, a $50,000 gain.
def gifting : Facts := { conversion with newShares := [classB 15000000], benefit := .judged "J-51-2" true }
example : gift gifting = 5000000 ∧ ((disposition gifting).map (·.gain)) = some 5000000 ∧ costTotal gifting = 5000000 := by decide

/-! ## 51(1)(d.1) to (f), 51(3) -/

-- (d.1), (d.2): $1,000 of 53(2)(g.1) amounts on the class A shares: $1,000 off the class B shares and back on.
example : g1Deduction conversion 100000 20000000 = 100000 ∧ afterG1 conversion 5000000 100000 20000000 = 5000000 := by decide
-- (e): the conversion is a transfer to the corporation for 74.4; not where 86 applies.
example : transferFor74_4 conversion = true ∧ transferFor74_4 { conversion with otherRollover := true } = false := by decide
-- (f): class A shares that were taxable Canadian property: the class B shares are, for 59 months, then not by deeming.
example : deemedTCP conversion true 59 = true ∧ deemedTCP conversion true 60 = false ∧ deemedTCP conversion false 1 = false := by
  decide
-- 51(3): class A shares with $100 of paid-up capital, class B issued with $200,000 of stated capital: ground to $100.
def stepped : Facts := { conversion with paidUpCapital := 10000, newShares := [{ classB 20000000 with paidUpCapitalIncrease := 20000000 }] }
example : pucReduction stepped { classB 20000000 with paidUpCapitalIncrease := 20000000 } = 19990000 ∧
    paidUpCapitalOf stepped { classB 20000000 with paidUpCapitalIncrease := 20000000 } = 10000 := by decide
-- Redeemed later, with a $199,900 84(3) dividend that the grind caused: all added back.
example : paidUpCapitalOf stepped { classB 20000000 with paidUpCapitalIncrease := 20000000 } 19990000 0 = 20000000 := by decide
-- Debt converted: no grind.
example : pucReduction { stepped with isShare := false } { classB 20000000 with paidUpCapitalIncrease := 20000000 } = 0 := by decide

end Canteen.Tests.ConvertibleProperty
