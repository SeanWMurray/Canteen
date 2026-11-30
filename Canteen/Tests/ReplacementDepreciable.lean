import Canteen.ITA.S13.ReplacementDepreciable

/-!
# Tests: replacement of depreciable property (13(4), (4.1); 44(2), (4) to (6))

A farmer's barn burns down. The insurance pays $300,000; the class's undepreciated capital cost was $100,000.
Constructed examples.
-/

namespace Canteen.Tests.ReplacementDepreciable

open Canteen Canteen.ITA Canteen.ITA.ReplacementDepreciable

def barn : Facts := { kind := .involuntary, proceeds := 30000000, ucc := 10000000, usedInTime := 25000000 }

-- 13(4): a new barn bought in time for $250,000: the whole $200,000 recapture is deferred; $100,000 is credited to the
-- old class and $200,000 to the new barn's.
example : recapture barn = 20000000 ∧ reduction barn = 20000000 ∧ creditedProceeds barn = 10000000 ∧ replacementCredit barn = 20000000 := by decide
-- Only $150,000 spent: $150,000 deferred, $50,000 recaptured.
example : reduction { barn with usedInTime := 15000000 } = 15000000 := by decide
-- No election, or an ordinary sale (not a former business property), or a replacement for another use: none.
example : reduction { barn with elected := false } = 0 ∧ reduction { barn with kind := .other } = 0 := by decide
example : reduction { barn with replacement := { sameUse := false } } = 0 := by decide

-- 44(2): the barn burned on 2024-05-10 and the insurer agreed the claim on 2025-02-01: disposed of then.
example : ({ lostOn := ⟨2024, 5, 10⟩, agreedOn := some ⟨2025, 2, 1⟩ } : Timing).disposedOn = some ⟨2025, 2, 1⟩ := by decide +kernel
-- No agreement, no proceedings: two years after the loss.
example : ({ lostOn := ⟨2024, 5, 10⟩ } : Timing).disposedOn = some ⟨2026, 5, 10⟩ := by decide +kernel
-- Proceedings taken, compensation determined on 2027-03-01: then.
example : ({ lostOn := ⟨2024, 5, 10⟩, proceedingsTaken := true, determinedOn := some ⟨2027, 3, 1⟩ } : Timing).disposedOn = some ⟨2027, 3, 1⟩ := by decide +kernel

-- 44(6): a business building sold for $500,000 (cost $300,000) with its land for $100,000 (cost $150,000): $50,000 of the
-- building's gain may be moved to the land, $450,000 and $150,000.
example : reallocate 50000000 30000000 10000000 5000000 = (45000000, 15000000) := by decide

end Canteen.Tests.ReplacementDepreciable
