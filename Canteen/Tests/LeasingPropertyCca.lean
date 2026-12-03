import Canteen.ITA.S13.LeasingPropertyCca

/-!
# Tests: leasing property and specified leasing property, ITR 1100(1.1) to (1.12), (15) to (17)

Constructed examples.
-/

namespace Canteen.Tests.LeasingPropertyCca

open Canteen Canteen.ITA Canteen.ITA.LeasingPropertyCca

-- 1100(15): $50,000 of allowance on leased equipment earning $30,000 net: $30,000; a leasing company: all of it.
example : leasingAllowed 5000000 3000000 0 false = 3000000 ∧ leasingAllowed 5000000 3000000 0 true = 5000000 := by decide
-- 1100(16)(a): 95% of gross revenue from leasing: a leasing corporation; 85%: not.
example : leasingCorporation 9500 = true ∧ leasingCorporation 8500 = false := by decide

-- 1100(1.11): $100,000 of equipment leased for five years to an arm's length lessee: specified leasing property; a
-- ten-month lease, or $20,000 of property, is not.
example : specified true true 60 10000000 = true ∧ specified true true 10 10000000 = false ∧ specified true true 60 2000000 = false := by
  decide
-- 1100(1.1): a notional $100,000 loan at 6%, two semi-annual payments of $11,700: $17,661 of principal repaid.
example : amortize 600 10000000 [1170000, 1170000] = (1766100, 8233900) := by decide
-- So the allowance is limited to $17,661 (or the $10,000 otherwise allowed, if less).
example : specifiedAllowed 2000000 10000000 600 [1170000, 1170000] 0 = 1766100 := by decide
example : specifiedAllowed 1000000 10000000 600 [1170000, 1170000] 0 = 1000000 := by decide
-- 1100(1.12): acquired and leased in the same year without prior use: nil.
example : specifiedAllowed 2000000 10000000 600 [1170000, 1170000] 0 true = 0 := by decide

end Canteen.Tests.LeasingPropertyCca
