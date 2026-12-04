import Canteen.ITA.S127_46.LabourRequirements

/-!
# Tests: labour requirements and partnership allocations for the clean economy credits, 127.46 and 127.47

Constructed examples: $10,000,000 of clean technology property, a $3,000,000 credit at 30% and $2,000,000 at 20%.
-/

namespace Canteen.Tests.LabourRequirements

open Canteen Canteen.ITA Canteen.ITA.LabourRequirements

-- 10,000 Red Seal hours, 800 by apprentices (1,000 required); one worker underpaid for 15 days.
def site : Site := { workers := [{ daysUnderpaid := 15 }], redSealHours := 10000, apprenticeHours := 800 }
def claim : Claim := { sites := [site], elected := true, regularCredit := 300000000, reducedCredit := 200000000 }
example : claim.credit = 300000000 ∧ claim.wageTax = 30000 ∧ claim.apprenticeTax = 1000000 := by decide
-- (16): job postings deem 200 more hours met.
example : ({ claim with sites := [{ site with deemedHours := 200 }] } : Claim).apprenticeTax = 0 := by decide
-- (5)(b): a collective agreement caps apprentices at 5%: 500 required.
example : ({ claim with sites := [{ site with restrictedPercent := some 5 }] } : Claim).apprenticeTax = 0 := by decide
-- (9): gross negligence: the reduced rate and a $500,000 penalty, without the daily and hourly amounts.
def negligent : Claim := { claim with grossNegligence := .judged "knowingly failed" true }
example : negligent.credit = 200000000 ∧ negligent.negligencePenalty = 50000000 ∧ negligent.wageTax = 0 := by decide
-- (10): not for a CCUS refurbishment credit.
example : ({ negligent with refurbishment := true } : Claim).negligencePenalty = 0 := by decide
-- Not elected: the reduced rate, nothing added.
example : ({ claim with elected := false } : Claim).credit = 200000000 ∧
    ({ claim with elected := false } : Claim).apprenticeTax = 0 := by decide
-- (15): Class 56 property: the regular rate without the requirements.
example : ({ claim with elected := false, excludedClass := true } : Claim).credit = 300000000 := by decide

-- (11) to (13): notified; a worker owed $50,000 got $45,000, interest $300: a $5,300 top-up, or a $6,360 penalty.
def short : Worker := { prevailing := 5000000, received := 4500000, interest := 30000 }
example : short.topUp = 530000 := by decide
def notified : Claim := { claim with notified := true, sites := [{ site with workers := [short] }] }
example : notified.topUpPenalty = 636000 := by decide
example : ({ notified with sites := [{ site with workers := [{ short with toppedUp := true }] }] } : Claim).topUpPenalty = 0 := by
  decide

-- 127.47(3): a limited partner allocated $500,000 with $300,000 at risk gets $300,000.
example : memberCredit 50000000 none true 30000000 = 30000000 := by decide
-- (2): an unreasonable $500,000 share is replaced by the reasonable $400,000.
example : memberCredit 50000000 (some 40000000) false 0 = 40000000 := by decide
-- (4.1): the CCUS and clean hydrogen credits together, yes; two others, no.
example : allowedCombination [.ccus, .cleanHydrogen] = true ∧ allowedCombination [.cleanTechnology, .manufacturing] = false := by
  decide

example : (explain negligent).reliesOn = ["knowingly failed"] := by decide

end Canteen.Tests.LabourRequirements
