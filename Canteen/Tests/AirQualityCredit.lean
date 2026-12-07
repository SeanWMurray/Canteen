import Canteen.ITA.S127.AirQualityCredit

/-!
# Tests: 127.43

Constructed examples.
-/

set_option maxRecDepth 4000

namespace Canteen.Tests.AirQualityCredit

open Canteen Canteen.ITA Canteen.ITA.AirQualityCredit

-- 127.43(1): a CCPC with $4,000,000 of taxable capital and an associated company with $12,000,000: not qualifying;
-- with $9,000,000: qualifying. A trust is not an eligible entity.
example : qualifyingCorporation true 4000000_00 [12000000_00] = false := by decide
example : qualifyingCorporation true 4000000_00 [9000000_00] = true := by decide
example : (Entity.corporation true).eligible = true ∧ Entity.trust.eligible = false := by decide
-- The qualifying period; a dentist's office qualifies, a home is not a qualifying location.
example : inPeriod ⟨2022, 3, 15⟩ = true ∧ inPeriod ⟨2023, 1, 2⟩ = false := by decide
example : qualifyingLocation true true false = true ∧ qualifyingLocation true true true = false := by decide

-- A restaurant: $14,000 of HVAC upgrades at one location with $2,000 of provincial assistance ($10,000 cap), and $6,000
-- at another: $16,000; 25% is $4,000.
def downtown : Location := { expenditures := 14000_00, assistance := 2000_00 }
def suburb : Location := { expenditures := 6000_00 }
example : downtown.expense = 10000_00 ∧ suburb.expense = 6000_00 := by decide
example : totalVentilation [downtown, suburb] (share false none) 0 = 16000_00 := by decide
example : deemedPaid true true 16000_00 = 4000_00 := by decide
-- The suburb location's second year after $6,000 was claimed: $4,000 of room.
example : ({ expenditures := 7000_00, priorClaimed := 6000_00 } : Location).expense = 4000_00 := by decide

-- A chain of eight $10,000 locations: capped at $50,000, so $12,500.
def chain : List Location := List.replicate 8 { expenditures := 10000_00 }
example : totalVentilation chain 10000 0 = 50000_00 ∧ deemedPaid true true 50000_00 = 12500_00 := by decide
-- An affiliated pair with a filed 60/40 agreement: $30,000 for the 60% entity; a 110% agreement or none: nil.
example : share true (some ⟨6000, true, 10000⟩) = 6000 ∧ totalVentilation chain 6000 0 = 30000_00 := by decide
example : share true (some ⟨6000, true, 11000⟩) = 0 ∧ share true none = 0 := by decide

-- (3), (4): a 30% partner of a partnership with a $20,000 total ventilation expense: $1,500; through tiers 50% × 60%.
example : memberPaid true 20000_00 300000 = 1500_00 ∧ tieredProportion 500000 600000 = 300000 := by decide
-- (6): two corporations each affiliated with the same individual are affiliated.
example : affiliated false true true = true := by decide

example : (explain true 16000_00).conclusion = true := by decide

end Canteen.Tests.AirQualityCredit
