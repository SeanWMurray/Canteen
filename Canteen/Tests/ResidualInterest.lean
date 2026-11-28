import Canteen.ITA.S98.ResidualInterest

/-!
# Tests: a residual interest in a partnership (98.1)

C retires from a partnership on 2025-03-31; its fiscal period ends on 2025-12-31. Constructed examples.
-/

namespace Canteen.Tests.ResidualInterest

open Canteen Canteen.ITA Canteen.ITA.ResidualInterest

def retire : Facts := { ceasedOn := ⟨2025, 3, 31⟩, periodEnd := ⟨2025, 12, 31⟩ }

-- (b): paid out in full on 2025-06-30: disposed of only at the period's end, 2025-12-31. In between, (d)(i): not a
-- member, except for gifts (110.1(4), 118.1(8)).
def paidEarly : Facts := { retire with satisfiedOn := some ⟨2025, 6, 30⟩ }
example : disposedOn paidEarly = some ⟨2025, 12, 31⟩ := by decide +kernel
example : member paidEarly ⟨2025, 9, 1⟩ .gifts = true ∧ member paidEarly ⟨2025, 9, 1⟩ .section85_3 = false := by decide +kernel
-- (a): paid out on 2026-05-31: disposed of then. On 2026-01-15, (d)(ii): not a member, except for 85(3).
def paidLate : Facts := { retire with satisfiedOn := some ⟨2026, 5, 31⟩ }
example : disposedOn paidLate = some ⟨2026, 5, 31⟩ := by decide +kernel
example : member paidLate ⟨2026, 1, 15⟩ .section85_3 = true ∧ member paidLate ⟨2026, 1, 15⟩ .other = false := by decide +kernel
example : hasResidualInterest paidLate ⟨2026, 6, 1⟩ = false := by decide +kernel
-- Not yet paid: the interest continues.
example : hasResidualInterest retire ⟨2030, 1, 1⟩ = true ∧ disposedOn retire = none := by decide +kernel
-- Subject to section 70: C dies on 2025-08-01, before being paid: disposed of then.
example : disposedOn { paidLate with otherwiseDisposedOn := some ⟨2025, 8, 1⟩ } = some ⟨2025, 8, 1⟩ := by decide +kernel
-- 98.1(2): another partnership whose members agree to pay C continues the original.
example : continuation true true = true ∧ continuation true false = false := by decide

end Canteen.Tests.ResidualInterest
