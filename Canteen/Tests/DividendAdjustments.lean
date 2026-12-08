import Canteen.ITA.S82.DividendAdjustments

/-!
# Tests: 82(1)(a)(ii), (a.1)(ii), (e), 185.1(3), (4)

Constructed examples.
-/

namespace Canteen.Tests.DividendAdjustments

open Canteen Canteen.ITA Canteen.ITA.DividendAdjustments

-- An individual short seller receives $10,000 of eligible dividends and pays $3,000 of compensation to the lender of
-- shares it sold short: $7,000 is grossed up. A corporation nets nothing.
example : netDividends true 10000_00 3000_00 = 7000_00 ∧ netDividends false 10000_00 3000_00 = 10000_00 := by decide

-- 82(1)(e): a trust receives $50,000 of dividends, $20,000 of them reasonably included in a non-resident beneficiary's
-- income: $30,000 grossed up, $20,000 included without gross-up.
example : trustSplit 50000_00 20000_00 = (30000_00, 20000_00) := by decide

-- 185.1(3): an election 40 months after the dividend, all shareholders concurring: valid, and their years reopened.
def late : Election := { monthsAfterPayment := 40, allConcur := true }
example : late.valid = true ∧ late.reassessShareholders = true := by decide
-- Not every shareholder concurs: not valid.
example : ({ late with allConcur := false } : Election).valid = false := by decide
-- 185.1(4): shareholders all registered charities: valid within 30 months, not at 40.
example : ({ monthsAfterPayment := 24, allConcur := false, allExempt := true } : Election).valid = true := by decide
example : ({ late with allExempt := true } : Election).valid = false := by decide

example : (explain late).conclusion = true := by decide

end Canteen.Tests.DividendAdjustments
