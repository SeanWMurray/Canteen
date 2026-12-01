import Canteen.ITA.S69.ShelteredDisposition

/-!
# Tests: dispositions below value to use another's deductions (69(11), (13))

Opco sells land worth $1,000,000 (cost $200,000) at its cost to Lossco, an unrelated corporation with large
non-capital losses, which sells it to a buyer eight months later. Constructed examples.
-/

namespace Canteen.Tests.ShelteredDisposition

open Canteen Canteen.ITA Canteen.ITA.ShelteredDisposition

def land : Facts := { proceeds := 20000000, fairMarketValue := 100000000, mainPurpose := .judged "J-69-11" true, daysToLater := some 240 }

-- A main purpose was to use Lossco's losses on the resale within three years: Opco is deemed to sell at $1,000,000.
example : deemedProceeds land = 100000000 ∧ (explain land).reliesOn = ["J-69-11"] := by decide
-- The resale four years later (and not arranged before): the $200,000 stands.
example : deemedProceeds { land with daysToLater := some 1460 } = 20000000 := by decide
-- No such purpose (judged): it stands.
example : deemedProceeds { land with mainPurpose := .judged "J-69-11" false } = 20000000 := by decide
-- Sold at value anyway: nothing to deem.
example : deemedProceeds { land with proceeds := 100000000 } = 100000000 := by decide
-- 69(13): on an amalgamation, at cost amount (resource property at nil).
example : amalgamationProceeds 20000000 false = 20000000 ∧ amalgamationProceeds 20000000 true = 0 := by decide

end Canteen.Tests.ShelteredDisposition
