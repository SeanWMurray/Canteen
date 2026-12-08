import Canteen.ITA.S66.ResourceControlTiming

/-!
# Tests: resource property bought shortly before a loss restriction event, 66(11.4), (11.5)

Constructed examples.
-/

namespace Canteen.Tests.ResourceControlTiming

open Canteen Canteen.ITA Canteen.ITA.ResourceControlTiming

-- A holding company (not a principal-business corporation) is taken over on June 30, 2026. It bought an oil and gas
-- lease for $2,000,000 in March 2026 and a mineral claim for $500,000 in May 2025; a gas lease bought in January 2026
-- was sold in April 2026; a royalty it got in February 2026 from its affiliate, which had held it for years, keeps its
-- date.
def lease : Property := { description := "oil and gas lease", cost := 2000000_00, acquired := ⟨2026, 3, 1⟩ }
def claim : Property := { description := "mineral claim", cost := 500000_00, acquired := ⟨2025, 5, 1⟩ }
def sold : Property := { description := "gas lease", cost := 300000_00, acquired := ⟨2026, 1, 15⟩,
                         disposed := some ⟨2026, 4, 1⟩ }
def royalty : Property := { description := "royalty", cost := 100000_00, acquired := ⟨2026, 2, 1⟩,
                            heldByAffiliate := true }
def takeover : Facts := { event := ⟨2026, 6, 30⟩, properties := [lease, claim, sold, royalty] }

example : timing takeover lease = .atEvent := by decide
example : timing takeover claim = .asAcquired ⟨2025, 5, 1⟩ := by decide
example : timing takeover sold = .beforeDisposition ⟨2026, 4, 1⟩ := by decide
example : timing takeover royalty = .asAcquired ⟨2026, 2, 1⟩ := by decide
example : deferredCost takeover = 2000000_00 ∧ preEventCost takeover = 900000_00 := by decide
-- An oil company (a principal-business corporation before the 12 months): nothing deferred.
example : deferredCost { takeover with principalBusinessBefore := true } = 0 := by decide
-- Bought exactly 12 months before (June 30, 2025): in the period.
example : caught takeover { lease with acquired := ⟨2025, 6, 30⟩ } = true := by decide
example : caught takeover { lease with acquired := ⟨2025, 6, 29⟩ } = false := by decide

example : (explain takeover).conclusion = true := by decide

end Canteen.Tests.ResourceControlTiming
