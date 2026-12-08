import Canteen.ITA.S15.ForeignDivisions

/-!
# Tests: 15(1.5), (2.12), (2.13), (2.15)

Constructed examples.
-/

namespace Canteen.Tests.ForeignDivisions

open Canteen Canteen.ITA Canteen.ITA.ForeignDivisions

-- 15(1.5)(a)(i): a German GmbH splits pro rata; the Canadian shareholder's new shares are worth $400,000: a dividend in
-- kind of $400,000.
def split : Division := { proRata := true, newSharesValue := 400000_00 }
example : split.treatment = .dividendInKind 400000_00 := by decide
-- (a)(ii): not pro rata: a $400,000 benefit.
example : ({ split with proRata := false } : Division).treatment = .benefit 400000_00 := by decide
-- 15(1)(a.1) or (b) applies: this subsection gives way.
example : ({ split with otherRuleApplies := true } : Division).treatment = .otherRule := by decide

-- (b), (c): nil gain on the distribution; a plant worth $2,000,000, cost $1,500,000, passes to the new corporation:
-- proceeds and new cost $2,000,000, a $500,000 gain to the original corporation.
example : distributionGain 400000_00 100_00 = 0 := by decide
example : proceeds 2000000_00 = 2000000_00 ∧ newCost 2000000_00 = 2000000_00 := by decide
example : propertyGain 2000000_00 1500000_00 = 500000_00 := by decide

-- 15(2.12), (2.13): an election due June 30 made in part of 8 months later costs $800; paid, it is on time; underpaid
-- or after three years, it is not.
example : penalty 8 = 800_00 := by decide
example : lateElectionValid true 8 800_00 = true := by decide
example : lateElectionValid true 8 700_00 = false := by decide
example : lateElectionValid false 40 4000_00 = false := by decide

-- 15(2.15): amalgamations and wind-ups continue the CRIC; a share sale does not.
example : continues .amalgamation87_1 = true ∧ continues .windUp88_1 = true ∧ continues .other = false := by decide

example : (explain split).conclusion = true := by decide

end Canteen.Tests.ForeignDivisions
