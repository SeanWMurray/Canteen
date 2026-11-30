import Canteen.ITA.S88.WindingUpCanadian

/-!
# Tests: winding up a Canadian corporation (88(2))

Windco, a private corporation with a $10,000 capital dividend account, distributes all its property on
winding up: land costing $100,000 and worth $300,000, and $200,000 of cash. Its winding-up dividend under
84(2) is $500,000. Constructed examples.
-/

namespace Canteen.Tests.WindingUpCanadian

open Canteen Canteen.ITA Canteen.ITA.WindingUpCanadian

def windco : Facts :=
  { cda := { capitalDividendsReceived := 1000000 }, distributed := [{ description := "land", proceeds := 30000000, adjustedCostBase := 10000000 }],
    dividend := 50000000 }

-- (a)(v): the land is deemed sold at $300,000; its $100,000 untaxed half joins the account: $110,000.
example : accountBefore windco = 22000000 := by decide
-- (b): $110,000 is a separate capital dividend; the other $390,000 a separate taxable dividend.
example : capitalPart windco = 22000000 ∧ notDividend windco = 0 ∧ taxablePart windco = 78000000 := by decide
-- (b)(ii): with $50,000 of pre-1972 capital surplus on hand, that much is not a dividend.
example : notDividend { windco with pre1972 := 5000000 } = 10000000 ∧ taxablePart { windco with pre1972 := 5000000 } = 68000000 := by decide
-- Without the 83(2) election, all of it is taxable.
example : capitalPart { windco with elected := false } = 0 ∧ taxablePart { windco with elected := false } = 100000000 := by decide
-- (b)(iv): a holder of 40 of the 100 shares receives $44,000 of capital dividend and $156,000 of taxable dividend.
example : portion (capitalPart windco) 40 100 = 8800000 ∧ portion (taxablePart windco) 40 100 = 31200000 := by decide
-- Not substantially all the property distributed: 88(2) does not apply.
example : capitalPart { windco with substantiallyAll := .judged "J-SUB" false } = 0 := by decide

end Canteen.Tests.WindingUpCanadian
