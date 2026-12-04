import Canteen.ITA.S66.ResourcePoolRules

/-!
# Tests: sections 66.1 to 66.5, the rest

Constructed examples.
-/

namespace Canteen.Tests.ResourcePoolRules

open Canteen Canteen.ITA Canteen.ITA.ResourcePoolRules

-- 66.1(9): a well abandoned in 2026 without producing: $100,000 renounced to the taxpayer, $300,000 of its own 2025
-- drilling, $50,000 restricted, $40,000 of assistance: $360,000 becomes exploration expense.
def drilling : WellExpense := { amount := 300000_00, year := 2025 }
def restricted : WellExpense := { amount := 50000_00, year := 2025, restricted := true }
example : reclassified .abandoned 100000_00 0 [drilling, restricted] 2026 40000_00 = 360000_00 := by decide
-- The same well discovers a new reservoir: 2025 drilling is after 2018, left out.
example : reclassified .discovery 100000_00 0 [drilling] 2026 40000_00 = 60000_00 := by decide
-- Committed in writing in 2016, incurred in 2020: still counted.
example : reclassified .discovery 0 0 [{ drilling with year := 2020, committedBefore2017 := true }] 2026 0 = 300000_00 := by
  decide

-- 66.1(10): the well produced within 24 months: the certificate is void.
example : certificateStands true false = false ∧ certificateStands false false = true := by decide

-- 66.1(7), 66.2(6), 66.2(7): the member's year containing the partnership's year end, or the 115(4) deemed year end.
example : attributedYear 2026 none = 2026 ∧ attributedYear 2026 (some 2025) = 2025 := by decide
example : memberShare 800000_00 125000 = 100000_00 := by decide

-- 66.3(3): a flow-through share costs nil, and is capital property.
example : acquired false = { cost := 0, inventory := false } := by decide

-- 66.3(4): a flow-through share issued for $100,000, its paid-up capital up $100,000, $100,000 renounced: $50,000 ground.
example : grind 100000_00 100000_00 100000_00 = 50000_00 := by decide
-- Later, a $70,000 redemption deemed dividend that would have been $20,000 without the grind: $50,000 added back.
example : pucAfter 0 100000_00 100000_00 100000_00 50000_00 0 = 100000_00 := by decide
-- No extra dividends: paid-up capital of $50,000.
example : pucAfter 0 100000_00 100000_00 100000_00 0 0 = 50000_00 := by decide

-- 66.5: a $500,000 cumulative offset account, $200,000 used, a $400,000 claim: $300,000; after an acquisition of control
-- with $150,000 of production income: $150,000.
example : offsetDeduction false 500000_00 200000_00 400000_00 false 0 0 = 300000_00 := by decide
example : offsetDeduction false 500000_00 200000_00 400000_00 true 150000_00 0 = 150000_00 := by decide
-- A designation this year: no deduction.
example : offsetDeduction true 500000_00 200000_00 400000_00 false 0 0 = 0 := by decide

example : (explain 100000_00 100000_00 100000_00).conclusion = true := by decide

end Canteen.Tests.ResourcePoolRules
