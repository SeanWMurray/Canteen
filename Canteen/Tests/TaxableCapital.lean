import Canteen.ITA.S181.TaxableCapital

/-!
# Tests: taxable capital employed in Canada, 181.2

Opco has $8 million of equity, a $4 million bank loan and $2 million of bonds, and holds $1 million of shares of another
corporation; 90% of its taxable income is earned in Canada. Constructed examples.
-/

namespace Canteen.Tests.TaxableCapital

open Canteen Canteen.ITA Canteen.ITA.TaxableCapital

def opco : Facts := { equity := 800000000, loans := 400000000, bonds := 200000000, investments := 100000000, canadianBp := 9000 }

example : capital opco = 1400000000 ∧ taxableCapital opco = 1300000000 ∧ employedInCanada opco = 1170000000 := by decide
-- A $500,000 deficit and a $200,000 deferred tax debit come off.
example : capital { opco with deficit := 50000000, deferredTaxDebit := 20000000 } = 1330000000 := by decide
-- A holding company whose capital is all in shares of its subsidiaries: none.
example : taxableCapital { equity := 300000000, investments := 300000000 } = 0 := by decide

-- 125(5.1): Opco (assigned the whole business limit) and an associated corporation with $5 million: $16.7 million in all;
-- the $500,000 limit is ground by $83,750.
def limit : BusinessLimit.Facts := toBusinessLimit [opco, { equity := 500000000 }] { associated := true, assigned := some 10000 }
example : limit.taxableCapital = 1670000000 ∧ BusinessLimit.limit limit = 41625000 := by decide

end Canteen.Tests.TaxableCapital
