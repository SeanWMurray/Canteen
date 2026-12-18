import Canteen.ITA.S122_3.OverseasEmployment

/-!
# Tests: the overseas employment tax credit (122.3)

Constructed examples.
-/

namespace Canteen.Tests.OverseasEmployment

open Canteen Canteen.ITA Canteen.ITA.OverseasEmployment

-- Tom, an engineer, works all of 2014 on a mine in Chile for a Canadian employer, earning $100,000 on a new contract.
-- His specified amount is $40,000 and percentage 40%: $40,000 of his $100,000 net income is eligible, so 40% of his
-- $20,000 tax, $8,000, is credited.
def tom : Facts := { year := 2014, days := 365, other := 10000000, netIncome := 10000000, tax := 2000000 }
example : specifiedAmount tom = 4000000 := by decide
example : eligible tom = 4000000 := by decide
example : credit tom = 800000 := by decide

-- Had the contract been signed before March 29, 2012, the full $80,000 and 80% would apply: $80,000 eligible, $16,000.
example : credit { tom with grandfathered := 10000000, other := 0 } = 1600000 := by decide

-- Only 219 days in 2014: $40,000 × 219 / 365 = $24,000 eligible.
example : eligible { tom with days := 219 } = 2400000 := by decide

-- In 2016 and later there is nothing.
example : credit { tom with year := 2016 } = 0 := by decide
-- Nor where he is an incorporated employee of his own small service company.
example : credit { tom with qualifies := false } = 0 := by decide

#guard (explain tom).conclusion

end Canteen.Tests.OverseasEmployment
