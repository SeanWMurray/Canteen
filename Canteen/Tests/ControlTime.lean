import Canteen.ITA.S88.ControlTime

/-!
# Tests: when the parent last acquired control (88(1)(d.1) to (d.3))

Constructed examples.
-/

namespace Canteen.Tests.ControlTime

open Canteen Canteen.ITA Canteen.ITA.ControlTime

-- Holdco bought Subco from a stranger in 2010; in 2025 Holdco sold Subco to its sister Newco, which winds it up:
-- Newco is deemed to have acquired control in 2010, so the bump looks to 2010 values.
def chain : List Acquisition := [{ at_ := ⟨2010, 3, 1⟩ }, { at_ := ⟨2025, 6, 1⟩, fromRelatedVendor := true }]
example : lastAcquired chain = some ⟨2010, 3, 1⟩ := by decide
-- Bought from a stranger in 2025: 2025.
example : lastAcquired [{ at_ := ⟨2010, 3, 1⟩ }, { at_ := ⟨2025, 6, 1⟩ }] = some ⟨2025, 6, 1⟩ := by decide
-- Three related steps back to the 2010 purchase.
example : lastAcquired (chain ++ [{ at_ := ⟨2026, 1, 1⟩, fromRelatedVendor := true }]) = some ⟨2010, 3, 1⟩ := by decide
-- (d.3): the founder died in 2020 and her estate's corporation took control: a fresh start in 2020, then the related
-- transfer in 2025 looks back to it.
example : lastAcquired [{ at_ := ⟨2010, 3, 1⟩ }, { at_ := ⟨2020, 9, 15⟩, onDeath := true, fromRelatedVendor := true },
    { at_ := ⟨2025, 6, 1⟩, fromRelatedVendor := true }] = some ⟨2020, 9, 15⟩ := by decide
-- (d.1): no 84(2) dividend on an 88(1) winding-up.
example : windingUpDividend true = false ∧ windingUpDividend false = true := by decide

end Canteen.Tests.ControlTime
