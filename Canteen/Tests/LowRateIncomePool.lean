import Canteen.ITA.S89.LowRateIncomePool

/-!
# Tests: the low rate income pool (89(1), (8))

A CCPC goes public (ceasing to be a CCPC) with income it earned at low rates. Constructed examples.
-/

namespace Canteen.Tests.LowRateIncomePool

open Canteen Canteen.ITA Canteen.ITA.LowRateIncomePool

-- 89(8): cost amounts $5,000,000 and money $500,000, less debts $2,000,000, paid-up capital $1,000,000, the capital
-- dividend account $300,000 (no longer private) and the general rate income pool $800,000: $1,400,000 added.
def ceasing : Ceasing := { costAmounts := 500000000, money := 50000000, debts := 200000000, paidUpCapital := 100000000, capitalDividendAccount := 30000000, grip := 80000000 }
example : ceasing.addition = 140000000 := by decide
-- Still private: the capital dividend account is not taken off: $1,700,000.
example : ({ ceasing with stillPrivate := true } : Ceasing).addition = 170000000 := by decide
-- A large general rate income pool: nothing (nil, not negative).
example : ({ ceasing with grip := 300000000 } : Ceasing).addition = 0 := by decide

def pubco : Facts := { additions := 140000000 }
-- $1,000,000 of eligible dividends: all within the pool, all excessive.
example : pool pubco = 140000000 ∧ excessive pubco 100000000 100000000 = 100000000 := by decide
-- $2,000,000: the excessive part is the $1,400,000 pool; of a $500,000 dividend among them, $350,000.
example : excessive pubco 200000000 200000000 = 140000000 ∧ excessive pubco 200000000 50000000 = 35000000 := by decide
-- After paying $1,400,000 of non-eligible dividends, the pool is empty: no eligible dividend is excessive.
example : excessive { pubco with nonEligiblePaid := 140000000 } 100000000 100000000 = 0 := by decide
-- D, E: as a substantive CCPC last year with $100,000 of investment income, $80,000; a $95,000 small business deduction
-- at 19%, $400,000.
example : ({ substantiveCcpcInvestmentIncome := 10000000 } : Facts).d = 8000000 ∧ ({ sbdDeducted := 9500000 } : Facts).e = 40000000 := by decide
-- (c): paid to artificially keep the pool down (judged): the whole dividend.
example : excessive { pubco with nonEligiblePaid := 140000000 } 100000000 100000000 (.judged "J-EEDD-c" true) = 100000000 := by decide

end Canteen.Tests.LowRateIncomePool
