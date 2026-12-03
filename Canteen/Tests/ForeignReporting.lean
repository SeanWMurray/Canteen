import Canteen.ITA.S233.ForeignReporting

/-!
# Tests: foreign property and foreign affiliate reporting, 233.3, 233.4; penalties, 162(7), (10), (10.1), (10.2)

Constructed examples. The year runs from day 0 to day 364.
-/

namespace Canteen.Tests.ForeignReporting

open Canteen Canteen.ITA Canteen.ITA.ForeignReporting

set_option maxRecDepth 8000

-- A corporation's $60,000 US brokerage account all year; a $50,000 foreign condominium held from day 100 to day 200;
-- $500,000 of shares of its foreign affiliate; and $300,000 of equipment used in its active business abroad.
def holdings : List Holding :=
  [ { cost := 6000000, start := 0, stop := 364 },
    { cost := 5000000, start := 100, stop := 200 },
    { cost := 50000000, start := 0, stop := 364, affiliate := true },
    { cost := 30000000, start := 0, stop := 364, activeBusiness := true } ]

-- Only the account and the condominium count: $110,000 while both were held, so it reports for the year.
example : totalOn holdings 50 = 6000000 ∧ totalOn holdings 150 = 11000000 ∧ peak holdings 0 364 = 11000000 := by decide
example : reportingEntity true holdings 0 364 = true := by decide
-- Without the condominium it does not; nor does an entity that is not a specified Canadian entity.
example : reportingEntity true (holdings.eraseIdx 1) 0 364 = false := by decide
example : reportingEntity (specifiedTaxpayer true true) holdings 0 364 = false := by decide

-- A partnership 95% of whose income goes to non-residents is not a specified Canadian entity; at 80% it is; with nil
-- income it is.
example : partnershipTest 9500000 10000000 = false ∧ partnershipTest 8000000 10000000 = true ∧
    partnershipTest 0 0 = true := by decide

-- 233.4: three foreign affiliates, three returns; none for a tax-exempt taxpayer.
example : affiliateReturns true false 3 = 3 ∧ affiliateReturns true true 3 = 0 := by decide

-- 162(7): 30 days late, $750; 2 days late, the $100 minimum; 200 days, the $2,500 maximum.
example : penalties 30 0 false false 0 = 75000 ∧ penalties 2 0 false false 0 = 10000 ∧
    penalties 200 0 false false 0 = 250000 := by decide
-- 162(10): knowingly 10 months late after a demand: $500 × 10 × 2, $10,000 in all with the (7) penalty.
example : penalties 300 10 true true 0 = 1000000 := by decide
-- 162(10.1): knowingly 30 months late, with $1 million of specified foreign property: 5%, $50,000 in all; with $110,000
-- the $12,000 monthly penalty is greater.
example : penalties 900 30 true false 100000000 = 5000000 ∧ penalties 900 30 true false 11000000 = 1200000 := by decide
-- 162(10.2): $100,000 held directly and $50,000 by a controlled foreign affiliate: $110,000.
example : affiliateCost 10000000 5000000 = 11000000 := by decide

end Canteen.Tests.ForeignReporting
