import Canteen.ITA.S67.JointVehiclesAndFines

/-!
# Tests: 67.4, 67.41, 67.6

Constructed examples.
-/

namespace Canteen.Tests.JointVehiclesAndFines

open Canteen Canteen.ITA Canteen.ITA.JointVehiclesAndFines

-- Two partners each own half of a car bought in 2025 for $60,000 plus 13% HST ($33,900 each). The $38,000 limit with
-- tax, $42,940, is halved: each has a capital cost of $21,470. A sole owner would have $42,940.
example : capitalCost 33900_00 2025 1300 false 1 2 = 21470_00 := by decide
example : PassengerVehicles.capitalCost 67800_00 2025 1300 = 42940_00 := by decide
-- A zero-emission vehicle: half of $61,000 with tax, $34,465.
example : capitalCost 40000_00 2025 1300 true 1 2 = 34465_00 := by decide

-- Interest: half of $350 a month, $2,129.16 for the year against $3,000 paid.
example : interest 3000_00 2025 365 1 2 = 2129_16 := by decide

-- A joint lease from 2025, each paying $9,000 of the charges on a car listed at $70,000: the monthly limit ($621.50 for
-- a half share) allows $7,561.58, but the cost limit allows $3,247.56.
def lease : PassengerVehicles.Lease := { year := 2025, taxBp := 1300, charges := 9000_00, daysToDate := 365,
                                         listPrice := 70000_00 }
example : leaseDeductible lease 1 2 = 3247_56 := by decide
-- The same lease held alone: the full limits.
example : leaseDeductible lease 2 2 = PassengerVehicles.Lease.deductible lease := by decide

-- 67.6: $5,000 of repairs, a $1,200 overweight fine and a $300 prescribed penalty: $5,300 is deductible.
example : deductible [.ordinary 5000_00, .fine 1200_00 false, .fine 300_00 true] = 5300_00 := by decide

example : (explain 33900_00 2025 1300 false 1 2).conclusion = true := by decide

end Canteen.Tests.JointVehiclesAndFines
