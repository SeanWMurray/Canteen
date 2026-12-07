import Canteen.ITA.S220.TaxpayerRelief

/-!
# Tests: 220(2.1) to (4.2), (6), (7)

Constructed examples.
-/

namespace Canteen.Tests.TaxpayerRelief

open Canteen Canteen.ITA Canteen.ITA.TaxpayerRelief

-- (2.1), (2.2): a missing T2 schedule may be waived; an SR&ED form filed after its 37(11) deadline may not.
example : mayWaiveForm false = true ∧ mayWaiveForm true = false := by decide

-- (3.1): a corporation's March 31, 2017 year: relief requested by December 31, 2027 cancels $12,000 of its $15,000 of
-- arrears interest; requested in 2028: nothing.
example : reliefDeadline ⟨2017, 3, 31⟩ = ⟨2027, 12, 31⟩ := by decide
example : afterRelief ⟨2017, 3, 31⟩ ⟨2027, 6, 1⟩ 15000_00 12000_00 = 3000_00 := by decide
example : afterRelief ⟨2017, 3, 31⟩ ⟨2028, 1, 2⟩ 15000_00 12000_00 = 15000_00 := by decide

-- (3.2), (3.5): a late section 97(2) election due June 30, 2024, applied for on March 15, 2025: available, 8 complete
-- months, $800.
example : lateElectionAvailable true ⟨2023, 12, 31⟩ ⟨2025, 3, 15⟩ = true := by decide
example : completeMonths ⟨2024, 6, 30⟩ ⟨2025, 3, 15⟩ = 8 ∧ lateElectionPenalty ⟨2024, 6, 30⟩ ⟨2025, 3, 15⟩ = 800_00 := by decide
-- Seven years late: capped at $8,000.
example : lateElectionPenalty ⟨2017, 6, 30⟩ ⟨2024, 7, 1⟩ = 8000_00 := by decide
-- A non-prescribed provision: no.
example : lateElectionAvailable false ⟨2023, 12, 31⟩ ⟨2025, 3, 15⟩ = false := by decide
-- (3.4): the years beginning before the application are reassessed.
example : yearsReassessed [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩] ⟨2025, 3, 15⟩ = [⟨2024, 1, 1⟩, ⟨2025, 1, 1⟩] := by decide

-- (4.1): $4,000,000 in controversy: security for all of it; for a large corporation, 120 days after the notice, half.
example : securityRequired false 4000000_00 4000000_00 ⟨2026, 3, 3⟩ ⟨2026, 7, 1⟩ = 4000000_00 := by decide
example : securityRequired true 4000000_00 4000000_00 ⟨2026, 3, 3⟩ ⟨2026, 7, 1⟩ = 2000000_00 := by decide
-- (4.2): $5,000,000 of security for $3,500,000 payable: $1,500,000 back.
example : surrendered 5000000_00 3500000_00 = 1500000_00 := by decide
-- (6), (7).
example : crownBound true = false := by decide

example : (explain ⟨2024, 6, 30⟩ ⟨2025, 3, 15⟩).conclusion = true := by decide

end Canteen.Tests.TaxpayerRelief
