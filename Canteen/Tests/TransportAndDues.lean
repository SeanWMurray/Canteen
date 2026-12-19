import Canteen.ITA.S8.TransportAndDues

/-!
# Tests: railway and transport employees, RCA contributions, dues and aircraft (8(1)(e), (g), (m.2), 8(5), (9))

Constructed examples.
-/

namespace Canteen.Tests.TransportAndDues

open Canteen Canteen.ITA Canteen.ITA.TransportAndDues

-- A long-haul driver for a trucking company spends $9,000 on meals (after 67.1) and $4,000 on motels on the road,
-- and is reimbursed $3,000: $10,000.
example : travelDeduction true 1300000 300000 = 1000000 := by decide

-- A railway track maintainer away from home pays $2,500 of lodging, unreimbursed.
example : travelDeduction true 250000 0 = 250000 := by decide

-- A city bus driver, never away from the municipality: nothing.
example : travelDeduction false 150000 0 = 0 := by decide

-- An executive required to contribute $10,000 to an RCA with a Canadian custodian to which the employer adds $10,000:
-- deductible. With $15,000 of her own: not.
example : rcaDeductible (.rca true true 1000000 1000000) = true := by decide
example : rcaDeductible (.rca true true 1500000 1000000) = false := by decide

-- A provincial judges' prescribed plan: deductible.
example : rcaDeductible .prescribed = true := by decide

-- Union dues of $1,200, of which $200 funds a members' life insurance plan: $1,000.
def union : Dues := { amount := 120000, nonOperating := 20000 }
example : deductibleDues union = 100000 := by decide

-- A sales manager flies his own plane at $6,000 where a commercial flight would have cost $1,500: $1,500.
example : aircraftDeduction 600000 150000 = 150000 := by decide

example : (explain union).conclusion = true := by decide
