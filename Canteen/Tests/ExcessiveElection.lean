import Canteen.ITA.S184.ExcessiveElection

/-!
# Tests: Part III tax on an excessive capital dividend election (184(2) to (5))

Privco has a $30,000 capital dividend account (from capital dividends it received) and elects under
83(2) on the full amount of a $50,000 dividend. Constructed examples.
-/

namespace Canteen.Tests.ExcessiveElection

open Canteen Canteen.ITA Canteen.ITA.ExcessiveElection

def privco : Facts := { cda := { capitalDividendsReceived := 3000000 }, dividend := 5000000 }

-- $30,000 is a capital dividend; the $20,000 excess bears Part III tax of 3/5: $12,000.
example : capitalPart privco = 6000000 ∧ excess privco = 4000000 ∧ tax privco = 1200000 := by decide
-- 184(3), with every shareholder concurring in time: no tax, and the $20,000 is a separate taxable dividend.
def split : Facts := { privco with election := some {} }
example : tax split = 0 ∧ taxablePart split = 4000000 := by decide
-- (d)(ii): a holder of 30 of the 100 shares receives $6,000 of it.
example : portion (taxablePart split) 30 100 = 1200000 := by decide
-- (b): identifying $5,000 and electing on it again: the account is used up, so it too is taxable.
example : identifiedCapital { privco with election := some { identified := 500000, reElected := true } } = 0 ∧
    taxablePart { privco with election := some { identified := 500000, reElected := true } } = 4000000 := by decide
-- (4)(a): without the shareholders' concurrence, the election is invalid: the tax stands.
example : tax { privco with election := some { concurrence := false } } = 1200000 := by decide
-- (4)(b): after 30 months, valid only if every shareholder concurs.
example : tax { privco with election := some { within30Months := false } } = 1200000 := by decide
example : tax { privco with election := some { within30Months := false, allShareholdersConcur := true } } = 0 := by decide
-- (5): all exempt shareholders: no concurrence needed, but only within 30 months.
example : tax { privco with election := some { allExempt := true, concurrence := false } } = 0 := by decide
example : tax { privco with election := some { allExempt := true, within30Months := false, allShareholdersConcur := true } } = 1200000 := by decide
-- Within the account: no tax.
example : tax { privco with dividend := 3000000 } = 0 := by decide

end Canteen.Tests.ExcessiveElection
