import Canteen.ITA.S127_49.CleanManufacturing

/-!
# Tests: the clean technology manufacturing credit, 127.49, and one credit per property, 127.47

A battery manufacturer buys $20 million of production equipment. Constructed examples.
-/

namespace Canteen.Tests.CleanManufacturing

open Canteen Canteen.ITA Canteen.ITA.CleanManufacturing

def line : Property := { year := 2026, capitalCost := 2000000000 }

-- 30% through 2031: $6 million; then 20%, 10%, 5%, nil.
example : line.credit = 600000000 ∧ ({ line with year := 2032 }).credit = 400000000 := by decide
example : ({ line with year := 2033 }).credit = 200000000 ∧ ({ line with year := 2034 }).credit = 100000000 := by decide
example : ({ line with year := 2035 }).credit = 0 ∧ ({ line with year := 2023 }).credit = 0 := by decide
-- (12): exported within 10 years when worth $5 million: a quarter of the credit.
example : recapture 600000000 500000000 2000000000 = 150000000 := by decide
-- One credit per property: equipment eligible for this (30%) and the clean technology credit (30%) gets one, not both.
example : best [600000000, 600000000] = 600000000 ∧ best [600000000, 300000000] = 600000000 := by decide
-- 127.47(3): a limited partner allocated $2 million of credits with $1.5 million at risk.
example : limitedPartnerCap 200000000 150000000 = 150000000 := by decide

end Canteen.Tests.CleanManufacturing
