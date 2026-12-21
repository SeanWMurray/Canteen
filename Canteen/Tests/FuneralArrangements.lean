import Canteen.ITA.S148_1.FuneralArrangements

/-!
# Tests: eligible funeral arrangements

Constructed examples.
-/

namespace Canteen.Tests.FuneralArrangements

open Canteen Canteen.ITA Canteen.ITA.FuneralArrangements

-- A prepaid funeral of $12,000 with a licensed funeral home.
def prepaid : Arrangement :=
  { byQualifyingPerson := true, residentCustodians := true, allForServices := true, coverage := .funeralOnly,
    contributions := 1200000 }
example : eligible prepaid = true := by decide
-- $18,000 for funeral services only is over the $15,000 limit; with cemetery services too it is fine.
def large : Arrangement := { prepaid with contributions := 1800000 }
example : eligible large = false := by decide
def combined : Arrangement := { large with coverage := .both }
example : eligible combined = true := by decide
example : (explain large).conclusion = false := by decide

-- The family cancels after the death: the $12,000 contributed grew to $15,000 and is refunded: $3,000 is income.
def cancelled : Refund :=
  { distribution := 1500000, balance := 1500000, paidForServices := 0, contributions := 1200000 }
example : cancelled.income = 300000 := by decide
-- Services cost $13,000 and the $2,000 left over is refunded: the formula gives 2,000 + 13,000 − 12,000 = $3,000,
-- so all $2,000 is income.
def leftover : Refund :=
  { distribution := 200000, balance := 200000, paidForServices := 1300000, contributions := 1200000 }
example : leftover.income = 200000 := by decide

-- Moving a parent's whole plan to a new provider and closing the old one is not a distribution.
example : deemedDistribution true true true = false := by decide
-- Moving part of it to a sibling's plan is.
example : deemedDistribution false false false = true := by decide
