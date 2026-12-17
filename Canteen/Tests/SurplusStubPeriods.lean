import Canteen.ITA.Reg5900.SurplusStubPeriods

/-!
# Tests: foreign mergers and FAPI stub periods in the surplus computations (Regulations 5907(8), (8.1))

Constructed examples.
-/

namespace Canteen.Tests.SurplusStubPeriods

open Canteen Canteen.ITA Canteen.ITA.SurplusStubPeriods

-- Canco's affiliate's year ended at tick 100. Control of Canco is acquired at tick 250, and Canco would have a 91(1)
-- inclusion: 91(1.2) applies, and the stub period runs from tick 101 to tick 249.
example : applies true (.acquisitionOfControl true) = true := by decide
example : stubPeriod 250 100 none = (101, 249) := by decide
-- A second 91(1.2) event at tick 300: the next stub period runs from tick 251 to 299.
example : stubPeriod 300 100 (some 250) = (251, 299) := by decide

-- In the stub period: $200,000 of interest income (FAPI), $80,000 of active business income, a $50,000 gain on
-- excluded shares, and $30,000 of foreign tax on the interest. At the particular time: a $120,000 gain on
-- non-excluded land.
def amounts : List Amount :=
  [⟨.fapiRelevant, 150, 20000000⟩, ⟨.other, 160, 8000000⟩, ⟨.capitalGain true, 170, 5000000⟩,
   ⟨.foreignTax true, 180, 3000000⟩, ⟨.capitalGain false, 250, 12000000⟩]
example : attributedTotal amounts 101 250 = 35000000 := by decide
-- The land gain at the particular time is placed at the stub-period end time, in the year ending then.
example : (Amount.placed ⟨.capitalGain false, 250, 12000000⟩ true 101 250 400) = (249, 249) := by decide
-- The active business income keeps its time and the ordinary year end.
example : (Amount.placed ⟨.other, 160, 8000000⟩ true 101 250 400) = (160, 400) := by decide
-- A decrease matched by related Canadian taxpayers: 91(1.2) does not apply, and nothing moves.
example : applies true (.percentageChange true) = false := by decide

-- 5907(8)(a): a foreign merger at tick 500: the predecessor's year ends at 499, the new affiliate's starts at 500.
example : mergerYears 500 = (499, 500) := by decide

#guard (explain amounts 101 250).conclusion
#guard !(explain [⟨.other, 160, 8000000⟩] 101 250).conclusion
