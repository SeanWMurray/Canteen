import Canteen.ITA.S13.ChangeOfUse

/-!
# Tests: change of use, mixed use and non-arm's length transfers (13(7)(a) to (e))

Constructed examples.
-/

namespace Canteen.Tests.ChangeOfUse

open Canteen Canteen.ITA Canteen.ITA.ChangeOfUse

-- (a): a rental condominium worth $400,000 becomes the owner's home: disposed of and reacquired at $400,000.
example : toPersonal 40000000 = (40000000, 40000000) := by decide
-- (b): a cottage bought for $200,000 is rented out when worth $300,000: the capital cost is $200,000 plus half the
-- $100,000 gain, $250,000.
example : toIncome 30000000 20000000 0 = 25000000 := by decide
-- With a $25,000 capital gains deduction claimed on that gain: $200,000 plus half of ($100,000 - $50,000), $225,000.
example : toIncome 30000000 20000000 2500000 = 22500000 := by decide
-- Worth less than it cost: the value, $150,000.
example : toIncome 15000000 20000000 0 = 15000000 := by decide
-- (c): a $40,000 car used 60% in the business: $24,000 of capital cost; sold for $10,000, $6,000 of proceeds.
example : mixedUse ⟨3, 5⟩ 4000000 1000000 = (2400000, 600000) := by decide
-- (d)(i): business use of a building rises by 20%: cost $80,000, value $100,000, 45(1)(c)(ii) proceeds $20,000:
-- $16,000 plus half of $4,000, $18,000.
example : increase ⟨1, 5⟩ 10000000 8000000 2000000 0 = 1800000 := by decide
-- (d)(ii): it falls by 25% of a $120,000 value: $30,000 of proceeds.
example : decrease ⟨1, 4⟩ 12000000 = 3000000 := by decide
-- (e)(i): a father sells his rental building (cost $100,000) to his son for $300,000: the son's capital cost is
-- $100,000 plus half the $200,000 gain, $200,000; with a $50,000 capital gains deduction claimed, $150,000.
def toSon : Transfer := { cost := 30000000, transferorCost := 10000000, transferorProceeds := 30000000 }
example : toSon.capitalCost = 20000000 ∧ ({ toSon with cgDeduction := 5000000 } : Transfer).capitalCost = 15000000 := by decide
-- (e)(ii): from a corporation: no capital gains deduction to account for.
example : ({ toSon with residentIndividual := false, cgDeduction := 5000000 } : Transfer).capitalCost = 20000000 := by decide
-- Bought at the transferor's cost: unchanged.
example : ({ toSon with cost := 10000000 } : Transfer).capitalCost = 10000000 := by decide

end Canteen.Tests.ChangeOfUse
