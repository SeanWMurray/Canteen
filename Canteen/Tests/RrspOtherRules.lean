import Canteen.ITA.S146.RrspOtherRules

/-!
# Tests: RRSPs, security, non-arm's-length trades, estate designations and other rules

Constructed examples.
-/

namespace Canteen.Tests.RrspOtherRules

open Canteen Canteen.ITA Canteen.ITA.RrspOtherRules

-- A 2012 premium elected into the 2014 transfer year; a 2015 premium cannot be.
example : premiumYear 2012 2014 true = 2014 := by decide
example : premiumYear 2015 2016 true = 2015 := by decide

-- An employer suspends accruals mainly to free up RRSP room: an $18,000 claim is cut to the $6,000 otherwise available.
example : capByAvoidance 1800000 600000 true = 600000 := by decide
example : capByAvoidance 1800000 600000 false = 1800000 := by decide

example : prescribedDeduction 500000 200000 = 300000 := by decide

-- $30,000 was included when the trust pledged bonds; the loan ends and the trust lost $4,000 on the security.
example : loanEndDeduction 3000000 400000 = 2600000 := by decide

-- A home buyers' withdrawal found ineligible five years later can still be assessed.
example : assessable false true = true := by decide

-- An estate pays a $90,000 bequest to the deceased's 16-year-old grandchild; $80,000 of the RRSP payment is designated.
def grandchild : Designation := { designated := 8000000, estatePayment := 9000000, wouldBeRefund := true }
example : grandchild.shifted = 8000000 := by decide
-- Designating more than the estate paid fails.
def tooMuch : Designation := { grandchild with designated := 9500000 }
example : tooMuch.shifted = 0 := by decide
-- An adult independent child would not get a refund of premiums.
def adult : Designation := { grandchild with wouldBeRefund := false }
example : adult.valid = false := by decide

-- Spousal premiums of $3,000, $4,000 and $5,000 (earliest first); $6,000 is attributed.
example : attributeInOrder [300000, 400000, 500000] 600000 = [300000, 300000, 0] := by decide

-- The plan held private shares after the death: no post-death deduction unless waived.
example : postDeathAllowed true false false = false := by decide
example : postDeathAllowed true false true = true := by decide
example : postDeathAllowed false false false = true := by decide

-- The trust sells $50,000 of shares to the annuitant's brother for $30,000: $20,000 income.
example : offMarketInclusion 5000000 3000000 true = 2000000 := by decide
-- It buys $10,000 of bonds for $12,000: $2,000 income.
example : offMarketInclusion 1000000 1200000 false = 200000 := by decide

example : creditedReceived true false = true := by decide
example : premiums 1000000 250000 = 1250000 := by decide
example : movedToYearStart true 90 = true := by decide
example : movedToYearStart true 45 = false := by decide
example : (explain grandchild).conclusion = true := by decide
