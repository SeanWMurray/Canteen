import Canteen.ITA.S138.InsuranceReserves

/-!
# Tests: insurers' policy reserves and the IFRS 17 transition, 138(3), (4), (12), (16) to (19); 20(7)(c), (22);
# 12(1)(e), (e.1); 140(1); ITR 1400, 1404

Constructed examples.
-/

namespace Canteen.Tests.InsuranceReserves

open Canteen Canteen.ITA Canteen.ITA.InsuranceReserves

-- Reg. 1404(3): $5 million remaining coverage, $2 million incurred claims, a $1 million margin, $500,000 of reinsurance
-- held with a $100,000 margin: 5 + 2 − 0.9 − (0.5 − 0.09) = $5.69 million.
def life : LifeGroups := { remainingCoverage := 500000000, incurredClaims := 200000000, margin := 100000000,
                            reinsuranceHeld := 50000000, reinsuranceMargin := 10000000 }
example : life.amount = 569000000 := by decide

-- Reg. 1400(3): $1 million remaining coverage, $2 million incurred claims (95%), a $200,000 mortgage insurance margin
-- (less 90%), a fidelity reserve of $50,000 reported but $40,000 reasonable, $300,000 of reinsurance held with a
-- $100,000 margin and $200,000 for incurred claims: 1 + 1.9 − 0.18 + 0.04 − (0.3 − 0.09 − 0.01) = $2.56 million.
def other : OtherGroups := { remainingCoverage := 100000000, incurredClaims := 200000000, specialMargin := 20000000,
                              specialReported := 5000000, specialReasonable := 4000000, reinsuranceHeld := 30000000,
                              reinsuranceMargin := 10000000, reinsuranceIncurred := 20000000 }
example : other.amount = 256000000 := by decide

-- 1404(1), (2): a positive amount may be claimed; a negative one is included.
example : maximum 569000000 = 569000000 ∧ negative 569000000 = 0 ∧ maximum (-1000000) = 0 ∧ negative (-1000000) = 1000000 :=
  by decide

-- Three years: a $5.69 million reserve; then a negative $100,000 (last year's reserve and the negative amount included:
-- $5.7 million); then $3 million available but $2 million claimed (that claimed, and last year's negative amount,
-- deducted: −$2.1 million). Net, $3.69 million: the opening reserve less the closing one.
def years : List Year := [{ amount := -10000000 }, { amount := 300000000, claim := some 200000000 }]
example : inclusions { amount := 569000000 } years = [579000000, -210000000] := by decide
example : (inclusions { amount := 569000000 } years).sum = 369000000 := by decide

-- 140(1): $50,000 of policy dividends paid within 12 months; $30,000 not.
example : policyDividends [(5000000, true), (3000000, false)] = 5000000 := by decide

-- 138(12): the base year's life reserve would have been $6 million under IFRS 17 against $5 million allowed: a $1
-- million transition amount, included in the transition year and deducted over five years, $200,000 a year.
def transition : Transition := { lifeUnderNew := 600000000, otherUnderNew := 0, lifeAllowed := 500000000,
                                 otherAllowed := 0 }
example : transition.amount = 100000000 := by decide
example : transitionSchedule 100000000 [365, 365, 365, 365, 365, 365] =
    [80000000, -20000000, -20000000, -20000000, -20000000, 0] := by decide
-- A short 200-day transition year: the reversals follow the days, the last year taking what is left of the 1,825.
example : reversals 100000000 [200, 365, 365, 365, 365, 365] =
    [-10958904, -20000000, -20000000, -20000000, -20000000, -9041095] := by decide
-- A negative amount is deducted, and included back.
example : transitionSchedule (-100000000) [365, 365, 365, 365, 365] =
    [-80000000, 20000000, 20000000, 20000000, 20000000] := by decide

end Canteen.Tests.InsuranceReserves
