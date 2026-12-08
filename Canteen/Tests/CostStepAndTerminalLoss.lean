import Canteen.ITA.S13.CostStepAndTerminalLoss

/-!
# Tests: 13(7)(e)(iii), 13(7)(f) and 20(16.1)

Constructed examples.
-/

namespace Canteen.Tests.CostStepAndTerminalLoss

open Canteen Canteen.ITA Canteen.ITA.CostStepAndTerminalLoss

-- A father sells his son's company a machine that cost him $100,000 (UCC $40,000) for its $60,000 value. The company's
-- capital cost is $100,000, $40,000 deemed allowed: $60,000 enters its class. Sold later for $90,000, $30,000 is
-- recaptured, not a capital gain.
def machine : ChangeOfUse.Transfer := { cost := 60000_00, transferorCost := 100000_00, transferorProceeds := 60000_00 }
example : capitalCost machine = 100000_00 ∧ deemedAllowed machine = 40000_00 ∧ uccAddition machine = 60000_00 := by
  decide
example : laterRecapture machine 90000_00 = 30000_00 := by decide
-- Bought at more than his cost, (e)(i) applies instead: $100,000 + half the $20,000 gain.
example : capitalCost { machine with cost := 120000_00, transferorProceeds := 120000_00 } = 110000_00 := by decide

-- On an acquisition of control the corporation designates $500,000 for a building that cost $300,000 (value $700,000):
-- reacquired at $300,000 + $100,000 = $400,000.
def building : LossRestriction.CapitalProperty := { description := "building", depreciable := true, acb := 300000_00,
                                                     value := 700000_00, designation := some 500000_00 }
example : bumpedCapitalCost building = some 400000_00 := by decide
-- Land is not depreciable: no 13(7)(f) cost.
example : bumpedCapitalCost { building with depreciable := false } = none := by decide

-- 20(16.1): a $50,000 balance left with no property.
def emptyClass : ClassEnd := { excess := 50000_00 }
example : emptyClass.terminalLoss = 50000_00 := by decide
-- Goodwill (Class 14.1) while the business continues: none; after it ceases: the loss.
example : ({ emptyClass with class14_1 := true } : ClassEnd).terminalLoss = 0 := by decide
example : ({ emptyClass with class14_1 := true, ceasedBusiness := true } : ClassEnd).terminalLoss = 50000_00 := by
  decide
-- A deemed-owned franchise replaced by a sister company within 24 months for the same location: none.
example : ({ emptyClass with deemedFranchise := true, similarWithin24Months := true, similarOwnedAtYearEnd := true }
    : ClassEnd).terminalLoss = 0 := by decide
-- The replacement already sold again by the year's end: the loss stands.
example : ({ emptyClass with deemedFranchise := true, similarWithin24Months := true } : ClassEnd).terminalLoss =
    50000_00 := by decide

example : (explain machine emptyClass).conclusion = true := by decide

end Canteen.Tests.CostStepAndTerminalLoss
