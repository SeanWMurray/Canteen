import Canteen.ITA.S12.BadDebtRecovery

/-!
# Tests: recovering a bad debt on class 14.1 property, 12(1)(i.1) and 39(11)

Constructed examples.
-/

namespace Canteen.Tests.BadDebtRecovery

open Canteen Canteen.ITA Canteen.ITA.BadDebtRecovery

-- A corporation sold goodwill (class 14.1, under 13(39)) for a $40,000 note that went bad: 20(4.2) allowed $30,000.
-- Two years later the buyer pays $12,000: half, $6,000, is income; no gain.
def recent : Facts := ofDisposition 12000_00 40000_00
example : recent.deducted = 30000_00 := by decide
example : income recent = 6000_00 ∧ gain recent = 0 := by decide

-- A pre-2017 bad debt: $15,000 deducted and $5,000 deemed an allowable capital loss. $10,000 recovered: of the $5,000
-- half, 3/4 ($3,750) is income and $1,250 a taxable capital gain.
def older : Facts := { received := 10000_00, deducted := 15000_00, deemedLoss := 5000_00 }
example : income older = 3750_00 ∧ gain older = 1250_00 := by decide
example : income older + gain older = half older := income_add_gain older

-- No 20(4.2) deduction: nothing here (12(1)(i) or 39 governs).
example : income { received := 1000_00, deducted := 0 } = 0 := by decide

example : (explain older).conclusion = true := by decide

end Canteen.Tests.BadDebtRecovery
