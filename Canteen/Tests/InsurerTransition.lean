import Canteen.ITA.S142.InsurerTransition

/-!
# Tests: 142.5(8.1), (8.2), 142.51

Constructed examples.
-/

namespace Canteen.Tests.InsurerTransition

open Canteen Canteen.ITA Canteen.ITA.InsurerTransition

-- 142.51(1) to (3): an insurer's bonds worth $9,000,000 against a cost amount of $10,000,000 at the end of 2022, newly
-- marked to market in 2023 (plus $500,000 of bonds already marked to market): a transition amount of -$1,000,000, so
-- $1,000,000 is included in 2023.
def bonds : List Holding := [{ value := 9000000_00, costAmount := 10000000_00 }, { value := 500000_00, costAmount := 400000_00, transition := false }]
example : transitionAmount bonds = -1000000_00 ∧ transitionYearAdjustment bonds = 1000000_00 := by decide
-- Bonds that had risen to $10,500,000: $500,000 deducted.
example : transitionYearAdjustment [{ value := 10500000_00, costAmount := 10000000_00 }] = -500000_00 := by decide

-- (4): $200,000 deducted for each 365-day year; a 1,825-day span reverses it all.
example : reversal 1000000_00 365 = -200000_00 ∧ reversal 1000000_00 1825 = -1000000_00 := by decide
-- (5): the $500,000 deduction comes back at $100,000 a year.
example : reversal (-500000_00) 365 = 100000_00 := by decide
-- (11): ceasing to be an insurer after two years ($400,000 reversed): the other $600,000 is deducted at once.
example : remaining 1000000_00 (-400000_00) = -600000_00 := by decide

-- (6) to (9): a winding-up into an insurer carries on; a qualifying 85(1) transfer of the business does; a
-- non-insurer parent does not.
example : Successor.windingUp.continues true = true ∧ (Successor.businessTransfer true).continues true = true ∧
    Successor.windingUp.continues false = false := by decide
-- (13), (13.1): transition bonds moved out of mark-to-market treatment: accelerated.
example : acceleratedByStatusChange true true false = true ∧ acceleratedByStatusChange true true true = false := by decide

-- 142.5(8.2): $80,000 of 20(1)(l) reserves and 20(1)(p) write-offs on a bond deemed disposed of, $30,000 recovered
-- under 12(1)(d), (i): $50,000 of income; where 12.4 applies, none.
example : reserveRecapture false 80000_00 30000_00 = 50000_00 ∧ reserveRecapture true 80000_00 30000_00 = 0 := by decide

example : (explain bonds).conclusion = true := by decide

end Canteen.Tests.InsurerTransition
