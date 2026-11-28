import Canteen.ITA.S100.InterestDisposition

/-!
# Tests: disposing of a partnership interest (100(2) to (5))

D bought a partnership interest for $100,000; its share of income added $50,000 and its drawings and
losses took off $190,000. D sells the interest for $10,000, with $1,000 of selling costs. Constructed
examples.
-/

namespace Canteen.Tests.InterestDisposition

open Canteen Canteen.ITA Canteen.ITA.InterestDisposition

def sale : Facts := { proceeds := 1000000, outlays := 100000, cost := 10000000, additions := 5000000, deductions := 19000000 }

-- The adjusted cost base is nil: the 40(1) gain is $9,000, and 100(2) adds the $40,000 negative: $49,000.
example : acb sale = 0 ∧ gain40 sale = 900000 ∧ negative sale = 4000000 ∧ gain sale = 4900000 ∧ loss sale = 0 := by decide
-- With $120,000 of deductions instead, the cost is $30,000: a $21,000 capital loss.
def lossSale : Facts := { sale with deductions := 12000000 }
example : gain lossSale = 0 ∧ loss lossSale = 2100000 := by decide
-- 100(4): $5,000 of it would have been denied under 112(3.1) on shares the partnership holds: $16,000.
example : loss { lossSale with stopLoss := 500000 } = 1600000 := by decide
-- 100(3): an heir who does not become a member holds a right to the partnership's property, at the deceased's
-- 70(5)(a) proceeds; one who becomes a member holds the interest.
example : ({ deceasedProceeds := 8000000 } : Inherited).cost = some 8000000 := by decide
example : ({ deceasedProceeds := 8000000, member := true } : Inherited).cost = none := by decide
-- 100(5): $15,000 paid after leaving, under the partnership agreement, to restore capital: a capital loss.
example : ({ amount := 1500000 } : Payment).capitalLoss = 1500000 ∧ ({ amount := 1500000, legallyObliged := false } : Payment).capitalLoss = 0 := by decide
-- 100(2.1): on an amalgamation with an unrelated new corporation, the interest passes at its adjusted cost base.
example : amalgamationProceeds 3000000 false = some 3000000 ∧ amalgamationProceeds 3000000 true = none := by decide

end Canteen.Tests.InterestDisposition
