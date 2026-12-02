import Canteen.ITA.S237_3.MandatoryDisclosure

/-!
# Tests: mandatory disclosure, 237.3, 237.4, 237.5

A planning arrangement with a fee contingent on its tax benefit of $1,000,000, not reported. Constructed examples.
-/

namespace Canteen.Tests.MandatoryDisclosure

open Canteen Canteen.ITA Canteen.ITA.MandatoryDisclosure

-- 237.3(1): an avoidance transaction (judged) with a contingent fee is reportable; without a hallmark, not.
example : ({ mainPurpose := .judged "J-MD" true, contingentFee := true } : Hallmarks).reportable = true := by decide
example : ({ mainPurpose := .judged "J-MD" true } : Hallmarks).reportable = false := by decide

-- (8)(a)(i): a large corporation 10 weeks late: $20,000; 100 weeks: $200,000.
def big : Failure := { role := .taxpayer, largeCorporation := true, weeksLate := 10, taxBenefit := 100000000 }
example : penalty big = 2000000 ∧ penalty { big with weeksLate := 100 } = 20000000 := by decide
-- 200 weeks: the cap, the greater of $100,000 and $250,000.
example : penalty { big with weeksLate := 200 } = 25000000 := by decide
-- (8)(a)(ii): anyone else, 100 weeks, no benefit: $25,000.
example : penalty { role := .taxpayer, weeksLate := 100 } = 2500000 := by decide
-- (8)(b): an advisor with $50,000 of fees, 30 days late: $90,000; 200 days: $160,000.
def advisor : Failure := { role := .advisor, fees := 5000000, daysLate := 30 }
example : penalty advisor = 9000000 ∧ penalty { advisor with daysLate := 200 } = 16000000 := by decide
-- (8.1): both roles: the greater.
example : penalty { big with role := .both, fees := 5000000, daysLate := 30 } = 9000000 := by decide
-- (11): due diligence; (15): less a tax shelter penalty of $5,000.
example : penalty { big with dueDiligence := true } = 0 ∧ penalty { big with otherPenalty := 500000 } = 1500000 := by decide

-- 237.3(6): unfiled and unpaid: GAAR applies to the avoidance transaction without a misuse or abuse.
def series : GeneralAntiAvoidance.Facts := { taxBenefit := 100000000, misuseOrAbuse := .judged "J-GAAR-4" false }
example : GeneralAntiAvoidance.applies series = false ∧ GeneralAntiAvoidance.applies (withoutAbuseTest series true) = true := by decide

-- 237.5: a reporting corporation, and a treatment unreported for 60 weeks: $100,000.
example : reportingCorporation true 5000000000 true = true ∧ reportingCorporation true 4999999999 true = false := by decide
example : uncertainPenalty 60 false = 10000000 ∧ uncertainPenalty 60 true = 0 := by decide

end Canteen.Tests.MandatoryDisclosure
