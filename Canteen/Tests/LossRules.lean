import Canteen.ITA.S111.LossRules

/-!
# Tests: 111(5.01), (6), (7), (9) and (11)

Constructed examples.
-/

namespace Canteen.Tests.LossRules

open Canteen Canteen.ITA Canteen.ITA.LossRules

-- (5.01): taxpayer 1 has $500,000 of excess capacity from its 2024 year and received $200,000 from taxpayer 2's 2024
-- year; $100,000 absorbed in 2025. Control of taxpayer 1 is acquired in mid-2025 (time 2025): its 2024 capacity is
-- gone; taxpayer 2's transferred capacity survives (2 is not the subject).
def caps : List Capacity := [⟨1, 2024, 500000_00, 0⟩, ⟨2, 2024, 200000_00, 0⟩, ⟨1, 2025, 0, 100000_00⟩]
example : plain caps = 600000_00 := by decide
example : cumulative caps 1 2025 = 100000_00 := by decide
-- Control of taxpayer 2 acquired instead: its own capacity goes.
example : cumulative caps 2 2025 = 400000_00 := by decide

-- (6), (7): a $40,000 farm loss, $15,000 added to the land's cost on its sale and $5,000 used under section 101.
example : farmLossRemaining 40000_00 15000_00 5000_00 = 20000_00 := by decide

-- (9): a US company with a Canadian branch losing $300,000, a US business losing $1,000,000 and $50,000 of Canadian rents
-- taxed under 115(1)(a): a $250,000 non-capital loss; a treaty-protected branch: none.
def items : List Item := [{ source := .canadianBusiness false, loss := 300000_00 },
  { source := .other, loss := 1000000_00 }, { source := .canadianIncome, income := 50000_00 }]
example : nonResidentLoss items false = 250000_00 := by decide
example : nonResidentLoss [{ source := .canadianBusiness true, loss := 300000_00 }] false = 0 := by decide
-- A part-year non-resident under 114: a loss from the resident part does not count here.
example : nonResidentLoss [{ source := .canadianBusiness false, loss := 300000_00, nonResidentPart := false }] true = 0 := by
  decide

-- (11): a $12,000 rebate, the member's share $30,000 of the partnership's $120,000 income: $3,000.
example : rebateShare 12000_00 30000_00 120000_00 = 3000_00 := by decide

example : (explain items false).conclusion = true := by decide

end Canteen.Tests.LossRules
