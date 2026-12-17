import Canteen.ITA.S149.PensionCorporations

/-!
# Tests: pension corporations (149(1)(o.1) to (o.3) and Regulation 4802(1))

Constructed examples.
-/

namespace Canteen.Tests.PensionCorporations

open Canteen Canteen.ITA Canteen.ITA.PensionCorporations

-- A real estate holding company owned 60% by a registered pension plan's trust and 40% by the Canada Pension Plan
-- Investment Board, holding only office towers and pension-permitted investments, borrowing only for the towers: exempt.
def towers : Corporation :=
  { kind := .realProperty true true true, ownership := .shares [.rppTrust, .cppib] }
example : towers.o2 = true ∧ towers.exempt = true := by decide
-- It sells 1% to a private developer: no longer exempt.
example : ({ towers with ownership := .shares [.rppTrust, .cppib, .other] }).exempt = false := by decide
-- It starts developing condos for sale (activities not limited): not exempt.
example : ({ towers with kind := .realProperty false true true }).exempt = false := by decide

-- A resource company owned by a provincial pension investment body and a workers' compensation board: exempt.
example : (Corporation.mk false false (.resource true true true) (.shares [.provincialPensionBody, .workersCompensation]) false).exempt
  = true := by decide

-- An investment holding company with 99% investments and 99.5% investment income, owned by a corporation all of whose
-- shares are held by pension plans: exempt.
def holdco : Corporation :=
  { kind := .investment true true 9900 9950, ownership := .shares [.ownedCorporation true] }
example : holdco.exempt = true := by decide
-- Its assets fall to 97% investments: not exempt.
example : ({ holdco with kind := .investment true true 9700 9950 }).exempt = false := by decide
-- It issues bonds: not exempt.
example : ({ holdco with kind := .investment true false 9900 9950 }).exempt = false := by decide

-- A plan's administration company accepted as its funding medium: exempt under (o.1); not yet accepted: not exempt.
example : ({ administersPlanOnly := true, fundingMedium := true } : Corporation).o1 = true := by decide
example : ({ administersPlanOnly := true } : Corporation).exempt = false := by decide

-- A non-share pension corporation whose property is held only for registered pension plans.
example : (Corporation.mk false false .pre1978Administration (.noShareCapital true) false).exempt = true := by decide

-- An ordinary corporation that is a non-profit club under 149(1)(l) is exempt under 149(1) on that ground instead.
example : exemptUnder149 {} (some (.nonProfit false false false)) = true := by decide
example : exemptUnder149 {} none = false := by decide

#guard (explain towers).conclusion
