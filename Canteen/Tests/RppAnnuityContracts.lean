import Canteen.ITA.S147_4.RppAnnuityContracts

/-!
# Tests: annuity contracts bought with RPP benefits

Constructed examples.
-/

namespace Canteen.Tests.RppAnnuityContracts

open Canteen Canteen.ITA Canteen.ITA.RppAnnuityContracts

-- A wound-up defined benefit plan buys a life annuity from an insurer for a retired member, worth $400,000.
def buyout : Purchase :=
  { fromLicensedProvider := true, isAlda := false, notMateriallyDifferent := true, noFurtherPremiums := true,
    planInGoodStanding := true, viaRrspOrRrif := false }
example : receivedOnPurchase buyout 40000000 = 0 := by decide

-- The same purchase with richer rights than the plan's: the $400,000 is received.
def richer : Purchase := { buyout with notMateriallyDifferent := false }
example : receivedOnPurchase richer 40000000 = 40000000 := by decide

-- Amending the contract to start payments at 69 instead of 65 is free; adding a cash-out option is not.
example : amend .deferToSeventyOne true 40000000 41000000 = { received := 0, newCost := none } := by decide
example : amend .other true 40000000 41000000 = { received := 40000000, newCost := some 41000000 } := by decide
example : amend .other false 40000000 41000000 = { received := 0, newCost := none } := by decide

-- A demutualizing insurer replaces the contract with one carrying a small bonus: a continuation.
example : (substitute true true 40000000).received = 0 := by decide
example : (substitute true false 40000000).received = 40000000 := by decide

-- A transfer to a former spouse under a separation agreement is treated as from the plan.
example : treatedAsFromPlan buyout .breakdown = true := by decide
example : treatedAsFromPlan buyout .other = false := by decide
example : (explain richer).conclusion = false := by decide
