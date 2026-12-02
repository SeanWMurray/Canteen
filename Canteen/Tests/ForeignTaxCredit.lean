import Canteen.ITA.S126.ForeignTaxCredit

/-!
# Tests: foreign tax credits, 126

A Canadian corporation with $1,000,000 of income, $400,000 of it from a U.S. branch that paid $120,000 of U.S. tax, and
$100,000 of U.S. portfolio dividends with $15,000 withheld; its tax otherwise payable is $250,000. Constructed examples.
-/

namespace Canteen.Tests.ForeignTaxCredit

open Canteen Canteen.ITA Canteen.ITA.ForeignTaxCredit

def corp : Facts := { nonBusinessTax := 1500000, nonBusinessIncome := 10000000, businessTax := 12000000, businessIncome := 40000000, denominator := 100000000, taxA := 25000000, taxB := 25000000, taxC := 25000000 }

-- 126(1): $15,000 withheld, within the $25,000 limit.
example : nonBusinessLimit corp = 2500000 ∧ nonBusinessCredit corp = 1500000 := by decide
-- $30,000 withheld: limited to $25,000.
example : nonBusinessCredit { corp with nonBusinessTax := 3000000 } = 2500000 := by decide
-- 126(2), (2.1): $120,000 of branch tax, limited to 25% of $400,000; $20,000 is carried.
example : businessLimit corp = 10000000 ∧ businessCredit corp = 10000000 ∧ unusedThisYear corp = 2000000 := by decide
-- (2.3): with $80,000 of tax this year and $30,000 and $10,000 unused from earlier years, this year's first, then the oldest.
def carried : Facts := { corp with businessTax := 8000000, unused := [3000000, 1000000] }
example : businessCredit carried = 10000000 ∧ fromCurrent carried = 8000000 ∧ unusedAfter carried = [1000000, 1000000] := by decide
-- (2)(c): tax of $110,000 less the $15,000 non-business credit caps it at $95,000.
example : businessCredit { corp with taxB := 11000000 } = 9500000 := by decide
-- A partial claim leaves more to carry.
example : businessCredit { corp with businessClaim := some 5000000 } = 5000000 ∧ unusedThisYear { corp with businessClaim := some 5000000 } = 7000000 := by
  decide

end Canteen.Tests.ForeignTaxCredit
