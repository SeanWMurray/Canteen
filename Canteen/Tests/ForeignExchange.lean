import Canteen.ITA.S39.ForeignExchange

/-!
# Tests: foreign exchange gains and losses, 39(1.1), (2), (2.01) to (2.03), 40(10), (11)

Constructed examples. Rates in millionths of a Canadian dollar per unit.
-/

namespace Canteen.Tests.ForeignExchange

open Canteen Canteen.ITA Canteen.ITA.ForeignExchange

-- US$100,000 at C$1.35: C$135,000.
example : toCanadian 10000000 1350000 = 13500000 := by decide
-- 39(2): a US$1,000,000 capital loan taken at C$1.30 and repaid at C$1.40: a C$100,000 capital loss; repaid at C$1.25: a
-- C$50,000 capital gain.
example : debtGain 100000000 1300000 1400000 = -10000000 ∧ debtGain 100000000 1300000 1250000 = 5000000 := by decide
-- On income account (trade payables of a business), 39(2) does not apply.
example : capital 5000000 true false = 0 ∧ capital 5000000 false false = 5000000 := by decide
-- 39(1.1): an individual's $1,000 of currency gains and $300 of losses: $500; $150 of gains: nothing; $1,000 of losses: −$800.
example : individualNet 100000 30000 = 50000 ∧ individualNet 15000 0 = 0 ∧ individualNet 0 100000 = -80000 := by decide

-- 39(2.02): a related company buys the arm's length lender's US$1,000,000 debt to avoid the gain: parked.
example : parked true true (.judged "J-PARKED-PURPOSE" true) = true := by decide
-- 39(2.01): incurred at C$1.30 (C$1,300,000), bought by the related holder for US$900,000 at C$1.35 (C$1,215,000): a
-- C$85,000 gain.
example : parkingGain 100000000 1300000 90000000 1350000 = 8500000 := by decide

-- 40(11): a C$50,000 loss on repayment, of which C$30,000 was realized under 111(12) on an acquisition of control: −C$20,000.
example : adjusted (-5000000) 3000000 0 = -2000000 := by decide
-- A C$40,000 gain after a C$10,000 111(12) gain: C$30,000.
example : adjusted 4000000 0 1000000 = 3000000 := by decide

end Canteen.Tests.ForeignExchange
