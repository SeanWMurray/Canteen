import Canteen.ITA.S248.SalesTaxCredits

/-!
# Tests: 248(15) to (18.1)

Constructed examples.
-/

namespace Canteen.Tests.SalesTaxCredits

open Canteen Canteen.ITA Canteen.ITA.SalesTaxCredits

set_option maxRecDepth 8000

-- 248(16)(a)(i): GST paid on equipment on February 10, 2025, claimed in the quarter ending March 31, 2025: assistance
-- on February 10.
def claim : Claim :=
  { paid := ⟨2025, 2, 10⟩, payable := ⟨2025, 2, 10⟩, periodStart := ⟨2025, 1, 1⟩, periodEnd := ⟨2025, 3, 31⟩,
    claimed := ⟨2025, 4, 30⟩, threshold := 2000000_00, normalEnd := ⟨2028, 6, 30⟩ }
example : claim.receivedOn = some ⟨2025, 2, 10⟩ := by decide
-- Claimed late, in the quarter ending September 30, 2026, by a large registrant well within the reassessment period:
-- still February 10, 2025.
def late : Claim := { claim with periodStart := ⟨2026, 7, 1⟩, periodEnd := ⟨2026, 9, 30⟩, claimed := ⟨2026, 10, 31⟩ }
example : late.receivedOn = some ⟨2025, 2, 10⟩ := by decide
-- (ii): a small registrant ($300,000 threshold) claiming late: the end of the claim's reporting period.
example : ({ late with threshold := 300000_00 } : Claim).receivedOn = some ⟨2026, 9, 30⟩ := by decide
-- (iii): a large registrant claiming in May 2028, less than 120 days before its 2025 reassessment period ends: the last
-- day of 2026 (whose reassessment period runs to 2029).
def veryLate : Claim :=
  { late with
    periodStart := ⟨2028, 4, 1⟩, periodEnd := ⟨2028, 6, 30⟩, claimed := ⟨2028, 5, 15⟩,
    laterYears := [(⟨2026, 12, 31⟩, ⟨2030, 6, 30⟩), (⟨2027, 12, 31⟩, ⟨2031, 6, 30⟩)] }
example : veryLate.receivedOn = some ⟨2026, 12, 31⟩ := by decide
-- (b): a rebate credited on August 1, 2025.
example : rebateReceivedOn ⟨2025, 8, 1⟩ = ⟨2025, 8, 1⟩ := by decide

-- (17): a passenger vehicle's credit, the tax payable in the period: the start of the next year.
example : vehicleReceivedOn true ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ := by decide
example : vehicleReceivedOn false ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = ⟨2025, 12, 31⟩ := by decide
-- (17.2): a 296(5) credit allowed on an assessment of August 20, 2026: the July to September 2026 period.
example : deemedClaimPeriod [(⟨2026, 4, 1⟩, ⟨2026, 6, 30⟩), (⟨2026, 7, 1⟩, ⟨2026, 9, 30⟩)] ⟨2026, 8, 20⟩ = some (⟨2026, 7, 1⟩, ⟨2026, 9, 30⟩) := by decide

-- (16), (18): $100,000 of equipment, a $5,000 credit, $2,000 recaptured on a change to exempt use: $97,000.
example : netCost 100000_00 5000_00 2000_00 = 97000_00 := by decide
-- (15): $6,500 of GST on converting a rental building to commercial use: added to the cost.
example : costAfterChangeOfUse 1300000_00 6500_00 = 1306500_00 := by decide

example : (explain claim).conclusion = true := by decide

end Canteen.Tests.SalesTaxCredits
