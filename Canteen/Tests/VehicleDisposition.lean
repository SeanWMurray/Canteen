import Canteen.ITA.S13.VehicleDisposition

/-!
# Tests: passenger vehicles over the cost limit on disposal and transfer

Constructed examples. Sales taxes 13% (Ontario HST).
-/

namespace Canteen.Tests.VehicleDisposition

open Canteen Canteen.ITA Canteen.ITA.VehicleDisposition

-- A $90,000 car bought in 2023 (limit $36,000 + 13% = $40,680), UCC $28,476 at the start of 2026, sold for $50,000.
-- The credit is the $40,680 capital cost; the $12,204 excess is not income; half a year's allowance, $4,271.40.
def car : Facts := { cost := 90000_00, year := 2023, openingUcc := 28476_00, proceeds := 50000_00 }
example : limit car = 40680_00 ∧ class10_1 car = true := by decide
example : credited car = 40680_00 ∧ excess car = 12204_00 ∧ recapture car = 0 := by decide
example : disposalYearCca car = 4271_40 := by decide
-- Sold for $10,000: no terminal loss.
example : terminalLoss { car with proceeds := 10000_00 } = 0 := by decide
-- Bought and sold in the same year: no allowance.
example : disposalYearCca { car with ownedLastYear := false } = 0 := by decide
-- A bad debt on the sale proceeds is not deductible under 20(4).
example : badDebtAllowed car = false := by decide

-- A $30,000 car is Class 10 (no limit): $40,000 proceeds credit its $30,000 cost; recapture $10,000 on a $20,000 UCC.
def cheap : Facts := { cost := 30000_00, year := 2023, openingUcc := 20000_00, proceeds := 40000_00 }
example : class10_1 cheap = false ∧ recapture cheap = 10000_00 ∧ badDebtAllowed cheap = true := by decide

-- Bought from the owner's brother for $45,000 (his cost amount $25,000): capital cost $25,000.
example : capitalCost { car with relatedAcquisition := some (45000_00, 25000_00) } = 25000_00 := by decide

-- A $90,000 zero-emission car bought in 2023 (limit $61,000 + 13% = $68,930), sold at arm's length for $45,000:
-- $45,000 × 68,930 / 90,000 = $34,465 is credited.
def ev : Facts := { cost := 90000_00, year := 2023, zeroEmission := true, openingUcc := 30000_00, proceeds := 45000_00 }
example : credited ev = 34465_00 ∧ recapture ev = 4465_00 := by decide
-- Sold to the owner's company: B is C, so the whole $45,000 is credited.
example : credited { ev with armsLengthDisposal := false } = 45000_00 := by decide

-- 85(1)(e.4): the Class 10.1 car rolled into the owner's corporation at its $28,476 UCC; the corporation's capital cost
-- (13(7)(h)) is the least of its $50,000 value, that UCC and the limit.
example : transferElectedAmount car = some 28476_00 ∧ transfereeCapitalCost car 50000_00 = 28476_00 := by decide

example : (explain car).conclusion = true := by decide

end Canteen.Tests.VehicleDisposition
