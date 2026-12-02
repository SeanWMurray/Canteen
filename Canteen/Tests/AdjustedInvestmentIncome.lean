import Canteen.ITA.S125.AdjustedInvestmentIncome

/-!
# Tests: aggregate and adjusted aggregate investment income, 129(4), 125(7)

A holding company earns $40,000 of interest and $30,000 of portfolio dividends, a $20,000 taxable gain on its investment
portfolio and a $100,000 taxable gain selling shares of a connected small business corporation (an active asset), and
deducts $5,000 of net capital losses. Constructed examples.
-/

namespace Canteen.Tests.AdjustedInvestmentIncome

open Canteen Canteen.ITA Canteen.ITA.AdjustedInvestmentIncome

def holdco : Facts := { passiveGains := 2000000, activeGains := 10000000, netCapitalLossDeducted := 500000, propertyIncome := 7000000, portfolioDividends := 3000000 }

-- 129(4): all the gains less the loss deduction, and the interest (dividends being deductible): $155,000.
example : aii holdco = 15500000 := by decide
-- 125(7): only the passive gain, and the interest and portfolio dividends: $90,000.
example : aaii holdco = 9000000 := by decide
-- 125(5.1)(b): $40,000 over $50,000, times 5: the $500,000 limit falls by $200,000.
example : BusinessLimit.limit (toBusinessLimit [holdco] {}) = 30000000 := by decide
-- (d): FAPI's 91(4) deduction is added back.
example : aaii { holdco with foreignTaxDeduction := 1000000 } = 10000000 := by decide
-- Property losses of $80,000 come off the gains too: AII $75,000.
example : aii { holdco with propertyLosses := 8000000 } = 7500000 := by decide

end Canteen.Tests.AdjustedInvestmentIncome
