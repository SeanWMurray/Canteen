import Canteen.ITA.S88.AmalgamationControl

/-!
# Tests: an amalgamation is not an acquisition of control, for the bump (88(4))

Constructed examples.
-/

namespace Canteen.Tests.AmalgamationControl

open Canteen Canteen.ITA Canteen.ITA.AmalgamationControl Canteen.ITA.ControlTime

-- Parentco buys Target at arm's length on March 1, 2022; Target amalgamates with Parentco's other subsidiary on
-- January 1, 2024. For a later winding-up, control was last acquired on March 1, 2022, not on the amalgamation.
def bought : Event := .acquired { at_ := ⟨2022, 3, 1⟩ }
def ordinary : Event := .amalgamated ⟨2024, 1, 1⟩ false true
#guard lastAcquired [bought, ordinary] == some ⟨2022, 3, 1⟩
#guard !isAcquisition ordinary
-- A triangular (87(9)) amalgamation of Parentco's subsidiary with Outsider, which Parentco did not control: control of
-- Outsider's predecessor is deemed acquired immediately before the amalgamation.
#guard lastAcquired [.amalgamated ⟨2025, 7, 1⟩ true false] == some ⟨2025, 7, 1⟩
#guard isAcquisition (.amalgamated ⟨2025, 7, 1⟩ true false)
-- A triangular amalgamation of a predecessor the parent already controlled: the earlier time stands.
#guard lastAcquired [bought, .amalgamated ⟨2025, 7, 1⟩ true true] == some ⟨2022, 3, 1⟩
-- A related-party transfer after the amalgamation keeps the original time (88(1)(d.2) through `ControlTime`).
#guard lastAcquired [bought, ordinary, .acquired { at_ := ⟨2026, 2, 1⟩, fromRelatedVendor := true }] ==
  some ⟨2022, 3, 1⟩
-- An arm's length sale after the amalgamation starts afresh.
#guard lastAcquired [bought, ordinary, .acquired { at_ := ⟨2026, 2, 1⟩ }] == some ⟨2026, 2, 1⟩
-- No acquisition at all (an amalgamation alone): control was never acquired.
#guard lastAcquired [ordinary] == none
example : deemedAcquisition true false = true ∧ deemedAcquisition false false = false := by decide

end Canteen.Tests.AmalgamationControl
