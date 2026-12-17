import Canteen.ITA.S13.AdditionalAllowances

/-!
# Tests: new purpose-built residential rentals and the Class 29 allowance (Regulations 1100(1)(a.4), (ta), 1101(1ac.1),
# 1104(2))

Constructed examples.
-/

namespace Canteen.Tests.AdditionalAllowances

open Canteen Canteen.ITA Canteen.ITA.AdditionalAllowances

-- A 40-unit apartment building, all self-contained, leased by the year, begun in September 2024 and available in 2026:
-- a new purpose-built residential rental. On $10,000,000 of undepreciated capital cost the additional allowance is
-- $600,000.
def tower : Rental := { units := 40, selfContained := 40, longTerm := true, started := 20240901, available := 20260301 }
example : tower.new = true ∧ rentalAllowance true 1000000000 = 60000000 := by decide
-- Begun in March 2024: not new. Rented by the night as a hotel: not purpose-built.
example : ({ tower with started := 20240301 } : Rental).new = false := by decide
example : ({ tower with longTerm := false } : Rental).purposeBuilt = false := by decide
-- A fourplex with four self-contained units qualifies; a nine-room rooming house with shared kitchens does not; a
-- ten-room one does.
example : ({ units := 4, selfContained := 4, longTerm := true, started := 20250101 } : Rental).purposeBuilt = true := by
  decide
example : ({ units := 9, selfContained := 0, longTerm := true, started := 20250101 } : Rental).purposeBuilt = false := by
  decide
example : ({ units := 10, selfContained := 0, longTerm := true, started := 20250101 } : Rental).purposeBuilt = true := by
  decide
-- An office tower converted to apartments, renovations begun in 2025 and available in 2037: too late.
example : ({ tower with converted := true, started := 20250101, available := 20370101 } : Rental).new = false := by decide

-- A $100,000 Class 29 machine bought in year 1 (not designated): $25,000, then $50,000, then $25,000.
def y1 : Class29Year := { ucc := 10000000, otherNow := 10000000 }
def y2 : Class29Year := { ucc := 7500000, otherPrior := 10000000 }
def y3 : Class29Year := { ucc := 2500000 }
example : y1.maximum = 2500000 ∧ y2.maximum = 5000000 ∧ y3.maximum = 2500000 := by decide
-- Designated property of $100,000 (acquired from a related person outside the half-year rule): $50,000 and $50,000.
example : ({ ucc := 10000000, designatedNow := 10000000 } : Class29Year).maximum = 5000000 := by decide
example : ({ ucc := 5000000, designatedPrior := 10000000 } : Class29Year).maximum = 5000000 := by decide
-- The same designated property, acquired on an amalgamation (a specified transaction): the second year allows only
-- what the class still holds over half of it, here $50,000 all the same.
example : ({ ucc := 5000000, designatedPrior := 10000000, designatedPriorSpecified := 10000000 } : Class29Year).maximum =
    5000000 := by decide

#guard (explain y2).steps.getLast!.claim == "The Class 29 allowance is at most $50,000.00."

end Canteen.Tests.AdditionalAllowances
