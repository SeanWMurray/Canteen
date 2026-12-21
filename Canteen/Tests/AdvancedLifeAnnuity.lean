import Canteen.ITA.S146_5.AdvancedLifeAnnuity

/-!
# Tests: advanced life deferred annuities

Constructed examples.
-/

namespace Canteen.Tests.AdvancedLifeAnnuity

open Canteen Canteen.ITA Canteen.ITA.AdvancedLifeAnnuity

-- Priya transfers $150,000 from a RRIF at 71 to an ALDA starting at 85, indexed to the CPI, with a return-of-premium
-- death benefit.
def priya : Contract :=
  { licensedIssuer := true, statedIntent := true, startAge := 85, lifeOrJointLives := true, indexing := .cpi,
    spouseStartsNoLater := true, deathBenefitLimited := true, refundsOnlyForPartXI := true,
    commutationAtPresentValue := true, nonAssignable := true, noOtherPayments := true }
example : qualifies priya = true := by decide

-- Payments starting at 86, or indexed at 3% a year, do not qualify.
def late : Contract := { priya with startAge := 86 }
example : qualifies late = false := by decide
def steep : Contract := { priya with indexing := .fixed 300 }
example : qualifies steep = false := by decide
def gentle : Contract := { priya with indexing := .fixed 200 }
example : qualifies gentle = true := by decide

-- Dying at 87 after $30,000 of payments, the death benefit can be at most $120,000.
example : maxDeathBenefit 15000000 3000000 = 12000000 := by decide

-- Paid to a surviving spouse: taxed to the spouse. Paid to an adult child who is independent: taxed to the deceased.
example : deathBenefitToRecipient .spouse false false = true := by decide
example : deathBenefitToRecipient .other false false = false := by decide
-- Paid through the estate to a dependent grandchild: taxed to the grandchild only if designated.
example : deathBenefitToRecipient .dependentChild true false = false := by decide
example : deathBenefitToRecipient .dependentChild true true = true := by decide

-- A $5,000 refund of an excess transfer paid to Priya is income; transferred back to the RRIF it is not.
example : refundIncome 500000 false = 500000 := by decide
example : refundIncome 500000 true = 0 := by decide

-- Amending the contract to allow assignment disqualifies it: $160,000 fair market value is income.
def assignable : Contract := { priya with nonAssignable := false }
example : amendmentInclusion priya assignable 16000000 = 16000000 := by decide

example : (explain late).conclusion = false := by decide
