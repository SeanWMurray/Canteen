import Canteen.ITA.S147_3.PlanToPlanTransfers

/-!
# Tests: other transfers between registered plans, and when an RPP transfer makes the plan revocable

Constructed examples.
-/

namespace Canteen.Tests.PlanToPlanTransfers

open Canteen Canteen.ITA Canteen.ITA.PlanToPlanTransfers

-- A member's $80,000 money purchase balance moves directly to buy past service under a new employer's DB plan: (2).
def buyBack : Transfer :=
  { amount := 8000000, single := true, direct := true, source := .moneyPurchase, dest := .rppDefinedBenefit,
    surplus := false, benefitsMoved := false, ippForFormerEmployer := false, allocatedToMembers := false,
    pre1991Refund := false, survivingSpouse := false, conversionAccepted := false, otherwiseSheltered := false }
example : accordingTo buyBack = ["ITA 147.3(2)"] := by decide
example : makesRevocable buyBack false = false := by decide

-- A merger moves a DB plan's assets to the acquirer's DB plan, which takes over the benefits: (3).
def merger : Transfer := { buyBack with amount := 500000000, source := .definedBenefit, benefitsMoved := true }
example : accordingTo merger = ["ITA 147.3(3)"] := by decide

-- Surplus moved to the money purchase side in an accepted conversion: (4.1) and (8).
def dbToMp : Transfer := { buyBack with source := .definedBenefit, dest := .rppMoneyPurchase, surplus := true }
def conversion : Transfer := { dbToMp with allocatedToMembers := true, conversionAccepted := true }
example : accordingTo conversion = ["ITA 147.3(4.1)", "ITA 147.3(8)"] := by decide

-- A surviving spouse's commuted value goes straight to the spouse's RRSP: (7).
def dbToRrsp : Transfer := { buyBack with source := .definedBenefit, dest := .rrsp }
def widow : Transfer := { dbToRrsp with survivingSpouse := true }
example : accordingTo widow = ["ITA 147.3(7)"] := by decide

-- A pre-1991 contribution refund to an RRIF: (6).
def refund : Transfer := { buyBack with source := .definedBenefit, dest := .rrif, pre1991Refund := true }
example : accordingTo refund = ["ITA 147.3(6)"] := by decide

-- A transfer of a DB commuted value to a sibling's RRSP fits nothing and makes the plan revocable.
def stray : Transfer := dbToRrsp
example : makesRevocable stray false = true := by decide
-- Unless the pension standards law requires it to stay locked in.
def locked : Transfer := { stray with otherwiseSheltered := true }
example : makesRevocable locked false = false := by decide

-- The plan is revocable at year end for the member's excess pension credit: of a $50,000 (1) transfer, $12,000 came
-- from this year's allocations and is deemed not in accordance.
example : taintedPart 5000000 1200000 true false = 1200000 := by decide
example : taintedPart 5000000 1200000 true true = 0 := by decide

example : (explain stray false).conclusion = true := by decide
