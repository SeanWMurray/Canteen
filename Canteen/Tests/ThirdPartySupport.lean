import Canteen.ITA.S56.ThirdPartySupport

/-!
# Tests: support paid to others, and before the order (56.1(1) to (3), 60.1(1) to (3))

Under a written separation agreement that says 56.1(2) and 60.1(2) apply, a payer pays for the former spouse:
$12,000 of rent, $3,000 of a child's tuition, $5,000 of furniture, and $10,000 of principal and interest on the
mortgage on the former spouse's home (a $40,000 loan). Constructed examples.
-/

namespace Canteen.Tests.ThirdPartySupport

open Canteen Canteen.ITA Canteen.ITA.ThirdPartySupport

def agreement : Facts :=
  { provides := true, homeLoans := [4000000],
    expenses := [⟨"rent", 1200000, .maintenance, true⟩, ⟨"tuition", 300000, .maintenance, true⟩,
      ⟨"furniture", 500000, .tangibleProperty, true⟩, ⟨"mortgage", 1000000, .recipientsHome, true⟩] }

-- A: $25,000 (not the furniture); B: $10,000 less a fifth of $40,000, $2,000; a $23,000 allowance.
example : paraA agreement = 2500000 ∧ paraB agreement = 200000 ∧ deemedAllowance agreement = 2300000 := by decide
-- Without the clause in the agreement: none.
example : deemedAllowance { agreement with provides := false } = 0 := by decide
-- An expense incurred two years before: not in A.
example : paraA { agreement with expenses := [⟨"old rent", 1200000, .maintenance, false⟩] } = 0 := by decide
-- The payer's own home: not in A.
example : paraA { agreement with expenses := [⟨"payer's rent", 1200000, .payersHome, true⟩] } = 0 := by decide

-- (3): an agreement made 2025-09-01 says payments from 2024 on count: $1,000 on 2024-03-01 and $1,000 on 2025-02-01;
-- one in December 2023 is too early. $2,000 is deemed paid under it, and it is deemed made on 2024-03-01.
def prior : Prior :=
  { payments := [(⟨2023, 12, 1⟩, 100000), (⟨2024, 3, 1⟩, 100000), (⟨2025, 2, 1⟩, 100000)], madeOn := ⟨2025, 9, 1⟩,
    precedingYearStart := ⟨2024, 1, 1⟩ }
example : prior.deemedPaid = 200000 ∧ prior.deemedMade = ⟨2024, 3, 1⟩ := by decide +kernel

end Canteen.Tests.ThirdPartySupport
