import Canteen.ITA.S147_5.PrppRegistration

/-!
# Tests: pooled registered pension plans, registration, revocable plans and revocation

Constructed examples. Dates are day numbers.
-/

namespace Canteen.Tests.PrppRegistration

open Canteen Canteen.ITA Canteen.ITA.PrppRegistration

-- A plan offered by a federally regulated administrator meets every condition.
def good : Terms :=
  { appliedInPrescribedManner := true, retirementPurpose := true, separateAccounts := true,
    accountBasedBenefits := true, earningsAllocatedAnnually := true, holdingAcceptable := true, nonAssignable := true,
    vestsImmediately := true, permitsPartX1Refunds := true, deathPaymentsPrompt := true, noExpectedRevocation := true,
    meetsPrescribed := true }
example : registrable good = true := by decide

-- An amendment adding a two-year vesting period is refused.
def vesting : Terms := { good with vestsImmediately := false }
example : amendmentAccepted true vesting = false := by decide
example : amendmentAccepted true good = true := by decide

-- A quiet year: member and employer contributions, $5,000 from the employer against a $33,810 limit, minimum met.
def quiet : Year :=
  { contributions := [.member, .employer], memberContributionAfter71 := false, employerContributions := 500000,
    rrspDollarLimit := 3381000, memberDirected := false, improperDistribution := false,
    knownRestrictedInvestment := false, designatedEmployerHolding := false, rightLinkedToSuchProperty := false,
    borrowed := false, prescribedBreach := false, distributed := 0, minimumAmount := 0 }
example : revocable quiet = false := by decide

-- The employer puts in $40,000 on its own initiative and the administrator borrows: (3)(c) and (g).
def bad : Year := { quiet with employerContributions := 4000000, borrowed := true }
example : revocableEvents bad = ["ITA 147.5(3)(c)", "ITA 147.5(3)(g)"] := by decide

-- The same $40,000 at the member's direction is fine.
def directed : Year := { quiet with employerContributions := 4000000, memberDirected := true }
example : revocable directed = false := by decide

-- A retired member's account pays out $3,000 when the minimum is $4,200: (4).
def shortfall : Year := { quiet with distributed := 300000, minimumAmount := 420000 }
example : revocableEvents shortfall = ["ITA 147.5(4)"] := by decide

-- The breach was on day 100; notice of intent mailed day 120 with effect from day 100; revocation given on day 151
-- effective day 100 is valid, but on day 150 it is too soon.
example : revocationValid 100 100 120 151 100 = true := by decide
example : revocationValid 100 100 120 150 100 = false := by decide
-- The notice of intent cannot reach back before the breach.
example : revocationValid 100 90 120 160 90 = false := by decide

example : requestedRevocationValid 365 365 = true := by decide
example : (explain vesting).conclusion = false := by decide
