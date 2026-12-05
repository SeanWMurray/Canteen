import Canteen.ITA.S27_1.EmissionsAllowances

/-!
# Tests: 27.1

Constructed examples.
-/

namespace Canteen.Tests.EmissionsAllowances

open Canteen Canteen.ITA Canteen.ITA.EmissionsAllowances

-- (2): 1,000 allowances at $30 each, then 500 more for $18,000 ($36 each): 1,500 at $32.
def pool : Pool := ⟨1000, 30_00⟩
example : (pool.acquire 500 18000_00).count = 1500 ∧ (pool.acquire 500 18000_00).unitCost = 32_00 := by decide
-- (1): at year-end the market is $20: still valued at cost, $48,000.
example : yearEndValue (pool.acquire 500 18000_00) 20_00 = 48000_00 := by decide
-- (5): 400 surrendered: proceeds $12,800 at cost, no gain; 1,100 remain at $32.
example : surrenderProceeds (pool.acquire 500 18000_00) 400 = 12800_00 := by decide
example : ((pool.acquire 500 18000_00).remove 400).count = 1100 := by decide
-- 100 sold for $4,000: $800 of business income.
example : sale (pool.acquire 500 18000_00) 100 4000_00 = (800_00, 0) := by decide
-- (6): before a loss restriction event at $20: written down to $20 each.
example : (lossRestriction (pool.acquire 500 18000_00) 20_00).unitCost = 20_00 := by decide

-- (3): an obligation for 2,000 allowances; 400 used ($12,800), 1,100 held ($35,200); 500 still needed at $40: cap
-- $68,000; $75,000 accrued: $68,000 deductible, included next year as the obligation is unsettled.
def obligation : Obligation where
  required := 2000
  used := 400
  usedCost := 12800_00
  held := 1100
  heldCost := 35200_00
  marketUnit := 40_00
  claimed := 75000_00

example : obligation.shortfall = 500 ∧ obligation.cap = 68000_00 := by decide
example : obligation.deduction = 68000_00 ∧ obligation.reversal = 68000_00 := by decide
-- Settled within the year: nothing comes back.
example : ({ obligation with settled := true } : Obligation).reversal = 0 := by decide
-- Holding more than needed: no shortfall.
example : ({ obligation with held := 1700, heldCost := 54400_00 } : Obligation).cap = 67200_00 := by decide

example : (explain obligation).conclusion = true := by decide

end Canteen.Tests.EmissionsAllowances
