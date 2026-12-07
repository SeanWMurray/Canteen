import Canteen.ITA.S127.FarmFuelCharge

/-!
# Tests: 127.42, 127.421(6) to (11)

Constructed examples. Rates are illustrative.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.FarmFuelCharge

open Canteen Canteen.ITA Canteen.ITA.FarmFuelCharge

-- 127.42(1): a farm corporation with $500,000 of farming deductions and 60% of its taxable income allocated to
-- Ontario: $300,000 of eligible expenses; a hobby farm with $20,000: nil.
example : eligibleExpenses 500000_00 (relevantProportion 600000_00 1000000_00 0) = 300000_00 := by decide
example : eligibleExpenses 20000_00 (1, 1) = 0 := by decide
-- (8): a loss year: the proportion of a notional $1,000,000 (here $600,000).
example : relevantProportion 0 0 600000_00 = (600000_00, 1000000_00) := by decide

-- (2): a calendar 2024 year, $500,000 of expenses all in one province at $4.12 per $1,000: $2,060.
def calendar : List Province := [{ expenses := 500000_00, rates := [(2024, 4120)] }]
example : deemedPaid true ⟨2024, 1, 1⟩ ⟨2024, 12, 31⟩ calendar = 2060_00 := by decide
example : deemedPaid false ⟨2024, 1, 1⟩ ⟨2024, 12, 31⟩ calendar = 0 := by decide
-- A July-to-June year straddling 2023 ($3.00 per $1,000) and 2024 ($4.12): 184 and 182 of 366 days on $300,000.
def ontario : List Province := [{ expenses := 300000_00, rates := [(2023, 3000), (2024, 4120)] }]
example : days ⟨2023, 7, 1⟩ ⟨2024, 6, 30⟩ = 366 ∧ daysIn ⟨2023, 7, 1⟩ ⟨2024, 6, 30⟩ 2023 = 184 := by decide
example : deemedPaid true ⟨2023, 7, 1⟩ ⟨2024, 6, 30⟩ ontario = 1067_07 := by decide
-- (6): a province with no rate specified for a year: nil for that year.
example : deemedPaid true ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ontario = 0 := by decide

-- (3), (4): a 25% partner gets $266.76; through a 40% interest in a partnership holding 50%: 20%.
example : memberPaid true ⟨2023, 7, 1⟩ ⟨2024, 6, 30⟩ ontario 250000 = 266_76 := by decide
example : tieredProportion 400000 500000 = 200000 := by decide

-- 127.421(6): the small business carbon rebate is not income.
example : rebateIncluded 5000_00 = 0 := by decide
-- (9): a 2024 amalgamation: no employees for 2024; (8): a pre-2023 amalgamation registered under the BN continues.
example : employeesCounted 2024 true 40 = 0 ∧ employeesCounted 2022 true 40 = 40 := by decide
example : continuesPredecessor true true = true := by decide
-- (10): a sales rep paid $30,000 in Manitoba (46) and $50,000 in Saskatchewan (47): Saskatchewan only.
example : provinceOf [(46, 30000_00), (47, 50000_00)] = some 47 := by decide
example : provinceOf [(46, 50000_00), (47, 30000_00)] = some 46 := by decide
-- (11): year-ends on 2024-03-31 and 2024-12-31 (after a change): the March year.
example : particularYear [⟨2024, 12, 31⟩, ⟨2024, 3, 31⟩, ⟨2023, 12, 31⟩] 2024 = some ⟨2024, 3, 31⟩ := by decide

example : (explain true ⟨2024, 1, 1⟩ ⟨2024, 12, 31⟩ calendar).conclusion = true := by decide

end Canteen.Tests.FarmFuelCharge
