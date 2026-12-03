import Canteen.ITA.S95.AffiliateGainCurrency

/-!
# Tests: computing a foreign affiliate's gains, and in what currency, 95(2)(f), (f.1), (f.12) to (f.15), (i)

Constructed examples (rates in Canadian cents per unit, times one million).
-/

namespace Canteen.Tests.AffiliateGainCurrency

open Canteen Canteen.ITA Canteen.ITA.AffiliateGainCurrency

-- (f.12), (f.14): excluded property gains and active business income in the calculating currency; other gains in
-- Canadian dollars.
example : Item.currency .excludedGain = .calculating ∧ Item.currency .activeBusiness = .calculating ∧
    Item.currency .other = .canadian := by decide

-- A US-dollar affiliate buys portfolio shares for US$1,000 at C$1.30 and sells them for US$1,200 at C$1.40: (f.14) a
-- C$380 gain (C$1,680 less C$1,300), of which C$100 is the currency movement on the cost.
example : canadianGain 120000 100000 1400000 1300000 = 38000 := by decide
-- Had they been excluded property: US$200 in the calculating currency, C$280 at the day's rate (f.13).
example : calculatingGain 120000 100000 1400000 = 28000 := by decide

-- (f.1): a $500 gain, $200 of which had accrued before the affiliate became related: $300 counts. A loss counts whole;
-- an earlier accrual larger than the gain leaves nothing.
example : specifiedAccrual 50000 20000 = 30000 ∧ specifiedAccrual (-10000) 20000 = -10000 ∧ specifiedAccrual 50000 70000 = 0 := by
  decide

-- (i): a $5,000 currency gain on repaying a loan 95% used in the active business: not foreign accrual property income;
-- half used for portfolio investments: it is; a hedge of a qualifying loan: not.
example : fapiFromDebt 500000 9500 false false = 0 ∧ fapiFromDebt 500000 5000 false false = 500000 ∧ fapiFromDebt 500000 5000 false true = 0 := by
  decide

end Canteen.Tests.AffiliateGainCurrency
