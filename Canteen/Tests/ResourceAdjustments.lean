import Canteen.ITA.S66.ResourceAdjustments

/-!
# Tests: section 66 adjustments

Constructed examples.
-/

namespace Canteen.Tests.ResourceAdjustments

open Canteen Canteen.ITA Canteen.ITA.ResourceAdjustments

-- (12.1): $200,000 receivable for seismic data that cost exploration expense: to G of cumulative exploration expense.
def seismic : Receivable := { amount := 200000_00, primarily := .exploration }
example : seismic.toPool = some .exploration := by decide
-- For a share: nothing moves under (12.1).
example : { seismic with shareOrResource := true }.toPool = none := by decide
-- (12.5): a unitization payment for oil and gas property expense: to G of the property pool; the payer has the expense.
def unit : Receivable := { amount := 50000_00, primarily := .oilGasProperty, unitization := true }
example : unit.toPool = some .oilGasProperty ∧ payerExpense unit = some (.oilGasProperty, 50000_00) := by decide

-- (12.4): $500,000 receivable for foreign exploration work; $300,000 of expenses undeducted, $50,000 designated to a
-- country: $150,000 of income, nothing left, $50,000 to that country's G.
def abroad : ForeignRecovery := { amount := 500000_00, undeducted := 300000_00, designated := 50000_00 }
example : abroad.income = 150000_00 ∧ abroad.remaining = 0 ∧ abroad.toCountry = 50000_00 := by decide
-- A $100,000 recovery: $200,000 of expenses left.
example : ({ amount := 100000_00, undeducted := 300000_00 } : ForeignRecovery).remaining = 200000_00 := by decide

-- (12.42): a 25% member of a partnership receiving $400,000: $100,000.
example : memberShare 400000_00 250000 = 100000_00 := by decide

-- (13.1): a $365,000 limit in a 146-day year: $146,000.
example : shortYear 365000_00 146 false = 146000_00 ∧ shortYear 365000_00 146 true = 365000_00 := by decide

-- (14.2): $1,000,000 of prescribed development expense, $2,000,000 of pool, $400,000 deducted under 66.2(2):
-- lesser of $300,000 and $600,000 − $400,000 = $200,000.
def offset : Offset := { prescribedCde := 1000000_00, cumulativeCde := 2000000_00, adjustedCde := 2500000_00, deducted := some 400000_00 }
example : offset.room = 200000_00 ∧ offset.designate 500000_00 = 200000_00 := by decide
-- No 66.2(2) deduction: 30% of the adjusted pool, $750,000, against $300,000: $300,000.
example : { offset with deducted := none }.room = 300000_00 := by decide

-- (14.5): a $400,000 designation filed 5 months late: 0.0025 × 400,000 × 5 = $5,000 against $500: $500.
example : designationPenalty 400000_00 5 = 500_00 := by decide
-- A $10,000 change filed 2 months late: $50.
example : designationPenalty 10000_00 2 = 50_00 := by decide

-- (17): the partnership's look-back expense would otherwise be the corporation's and comes back to it: not arm's length.
example : armsLength17 true true = false ∧ armsLength17 true false = true := by decide

-- (18): incurred by the partnership on day 100, fiscal period ending on day 365: the member's on day 365.
example : incurredOn 100 365 = 365 := by decide

-- (21): three lithium brine wells feeding plant A and one feeding plant B, but the Minister made A and B one project.
example : mines [("A", none), ("A", none), ("B", none)] = ["A", "B"] := by decide
example : mines [("A", some "P"), ("B", some "P")] = ["P"] := by decide

example : (explain offset 500000_00).conclusion = true := by decide

end Canteen.Tests.ResourceAdjustments
