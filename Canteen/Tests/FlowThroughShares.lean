import Canteen.ITA.S66.FlowThroughShares

/-!
# Tests: flow-through shares, 66(12.6) to (12.73) and Part XII.6

An investor pays $1,000,000 for flow-through shares of a junior miner, which spends $1,200,000 on exploration ($100,000
of it overhead) and has a $5,000,000 exploration pool. Constructed examples.
-/

namespace Canteen.Tests.FlowThroughShares

open Canteen Canteen.ITA Canteen.ITA.FlowThroughShares

def share : Renunciation := { specified := 120000000, excluded := 10000000, consideration := 100000000, pool := 500000000, purported := 100000000 }

-- The $1,000,000 consideration is the cap; the investor gets $1,000,000 of expense, the corporation's pool falls to $4 million.
example : share.cap = 100000000 ∧ share.renounced = 100000000 ∧ share.poolAfter = 400000000 := by decide
-- (12.73): purporting to renounce $1,200,000, $200,000 is taken off.
example : ({ share with purported := 120000000 }).renounced = 100000000 ∧ ({ share with purported := 120000000 }).excess = 20000000 := by decide
-- (e): a pool of only $800,000 caps it; (a) to (b.2): $500,000 of assistance and overhead leaves $700,000.
example : ({ share with pool := 80000000 }).renounced = 80000000 := by decide
example : ({ share with excluded := 50000000 }).renounced = 70000000 := by decide
-- (12.67), (12.71): barred.
example : ({ share with barred := true }).renounced = 0 := by decide

-- (12.66): the look-back, unless the investor is not at arm's length.
example : ({} : LookBack).applies = true ∧ ({ armsLength := false } : LookBack).applies = false := by decide

-- 211.91: $1,000,000 renounced under the look-back, nothing spent by the end of February, at 4%: $3,333.33.
example : monthTax 100000000 0 { spentA := 0, rateBp := 400 } = 333333 := by decide
-- December with $400,000 unspent: one month's interest and 10%: $41,333.33.
example : monthTax 100000000 0 { spentA := 60000000, rateBp := 400, december := true } = 4133333 := by decide
-- Renounced in a province with its own tax: half.
example : monthTax 0 100000000 { spentA := 0, rateBp := 400 } = 166666 := by decide
-- All spent by the end of March: tax only for February.
example : tax 100000000 0 [{ spentA := 0, rateBp := 400 }, { spentA := 100000000, rateBp := 400 }] = 333333 := by decide

end Canteen.Tests.FlowThroughShares
