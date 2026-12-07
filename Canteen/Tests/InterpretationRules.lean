import Canteen.ITA.S248.InterpretationRules

/-!
# Tests: 248(2), (4), (4.1), (6), (7), (13), (14), (29)

Constructed examples.
-/

namespace Canteen.Tests.InterpretationRules

open Canteen Canteen.ITA Canteen.ITA.InterpretationRules

-- (2): $50,000 assessed, varied on appeal to $35,000.
example : taxPayable 50000_00 (some 35000_00) = 35000_00 ∧ taxPayable 50000_00 none = 50000_00 := by decide
-- (4): a ground lease is an interest in real property; a mortgage is not.
example : RealInterest.leasehold.counts = true ∧ RealInterest.securityOnly.counts = false := by decide
-- (6): Series 2 of the Class A preferred shares is its own class.
example : classOf 1 (some 2) ≠ classOf 1 (some 3) := by decide
-- (7): an objection mailed on 2026-06-29 is received that day; source deductions mailed on 2026-07-14 and received on
-- 2026-07-17 are remitted on the 17th.
example : receivedOn .mail ⟨2026, 6, 29⟩ ⟨2026, 7, 2⟩ = ⟨2026, 6, 29⟩ := by decide
example : receivedOn .remittance ⟨2026, 7, 14⟩ ⟨2026, 7, 17⟩ = ⟨2026, 7, 17⟩ := by decide
-- (13): a holder through a partnership of a trust is a beneficiary for the term preferred share rules.
example : deemedMember false true = true := by decide
-- (14): two insurers kept apart to avoid 112(2.1): related.
example : deemedRelated false true = true := by decide
-- (29): a wharf used 30% for a fishing boat and 30% for the farm: principally in farming or fishing.
example : farmingOrFishing 30 30 = true ∧ farmingOrFishing 30 10 = false := by decide

example : (explain .mail ⟨2026, 6, 29⟩ ⟨2026, 7, 2⟩).conclusion = true := by decide

end Canteen.Tests.InterpretationRules
