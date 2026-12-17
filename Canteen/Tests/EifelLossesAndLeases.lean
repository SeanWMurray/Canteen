import Canteen.ITA.S18.EifelLossesAndLeases

/-!
# Tests: specified pre-regime losses, the (h) and (i) add-backs, excluded leases and special purpose loss corporations
# (18.2(1))

Constructed examples.
-/

namespace Canteen.Tests.EifelLossesAndLeases

open Canteen Canteen.ITA Canteen.ITA.EifelLossesAndLeases

-- Opco deducts $400,000 of its 2020 non-capital loss of $1,000,000; in 2020 its interest and financing expenses and
-- capital cost allowance (W) were $700,000, its interest and financing revenues (X) $100,000: J = $600,000, and (h) adds
-- back $400,000 × $600,000 ÷ $1,000,000 = $240,000.
def loss2020 : LossClaim := { deducted := 40000000, loss := 100000000, w := 70000000, x := 10000000, lossYearEnd := 20201231 }
example : loss2020.preRegime = false ∧ loss2020.addition = 24000000 := by decide
-- Opco elects to treat it as a specified pre-regime loss: (i) adds back 25%, $100,000.
def elected : LossClaim := { loss2020 with elected := true }
example : elected.preRegime = true ∧ elected.addition = 10000000 := by decide
example : (explain elected).conclusion = true := by decide
-- A 2022 loss year ending December 31, 2022 cannot be elected on.
example : ({ loss2020 with lossYearEnd := 20221231, elected := true } : LossClaim).preRegime = false := by decide
-- Both claims together.
example : totalAddition [loss2020, { elected with deducted := 20000000 }] = 29000000 := by decide

-- Excluded leases: a $20,000 photocopier lease, a six-month lease and a 16.1 lease are excluded; a five-year lease of a
-- $2,000,000 machine is not, and its $90,000 lease financing amount counts.
example : ({ valueAtStart := 2000000 } : Lease).excluded = true := by decide
example : ({ valueAtStart := 200000000, shortTerm := true } : Lease).excluded = true := by decide
example : ({ valueAtStart := 200000000, s16_1 := true } : Lease).excluded = true := by decide
example : ({ valueAtStart := 200000000 } : Lease).counted 9000000 = 9000000 := by decide

-- A special purpose loss corporation needs all three conditions.
example : specialPurposeLossCorporation true true true = true ∧ specialPurposeLossCorporation true false true = false := by decide

end Canteen.Tests.EifelLossesAndLeases
