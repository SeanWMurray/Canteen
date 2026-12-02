import Canteen.ITA.S87.AmalgamationPools

/-!
# Tests: reserves, pools and carryforwards on an amalgamation, 87(2)(h), (i), (l), (m), (v), (z)

Two corporations amalgamate. Constructed examples.
-/

namespace Canteen.Tests.AmalgamationPools

open Canteen Canteen.ITA Canteen.ITA.AmalgamationPools

def a : Predecessor := { receivables := 50000000, doubtfulReserve := 2000000, scientificPool := 30000000, capitalGainsReserve := 8000000, gifts := [(2022, 1000000)] }
def b : Predecessor := { instalmentReserve := 1500000, scientificPool := 10000000, foreignTaxCredits := [(2023, 400000)] }

-- The reserves come back into income: $20,000 + $15,000 + $80,000.
example : reservesIncluded [a, b] = 11500000 := by decide
-- (l): the SR&ED pools combine.
example : scientificPool [a, b] = 40000000 := by decide
-- (m): the new corporation claims $60,000 of the $80,000 reserve again (within a $70,000 limit).
example : capitalGainsReserve [a, b] 6000000 7000000 = 6000000 ∧ capitalGainsReserve [a, b] 9000000 7000000 = 7000000 := by decide
-- (v), (z): the carryforwards keep their years.
example : gifts [a, b] = [(2022, 1000000)] ∧ foreignTaxCredits [a, b] = [(2023, 400000)] := by decide

end Canteen.Tests.AmalgamationPools
