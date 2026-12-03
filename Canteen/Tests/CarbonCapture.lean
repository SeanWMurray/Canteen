import Canteen.ITA.S127_44.CarbonCapture

/-!
# Tests: the CCUS tax credit and its recovery, 127.44, 211.92

A project spends $100 million on capture equipment and $40 million on transportation and storage in 2025, 90% of the
captured carbon expected to go to eligible storage. Constructed examples.
-/

namespace Canteen.Tests.CarbonCapture

open Canteen Canteen.ITA Canteen.ITA.CarbonCapture

def project : List Expenditure := [{ kind := .otherCapture, year := 2025, amount := 10000000000 }, { kind := .transportStorageUse, year := 2025, amount := 4000000000 }]

-- 50% and 37.5%, at 90%: $45 million + $13.5 million.
example : credit 9000 project = 5850000000 := by decide
-- Direct air capture: 60% to 2035, 30% to 2040, nil after.
example : credit 10000 [{ kind := .directAirCapture, year := 2025, amount := 1000000000 }] = 600000000 := by decide
example : credit 10000 [{ kind := .directAirCapture, year := 2037, amount := 1000000000 }] = 300000000 := by decide
example : credit 10000 [{ kind := .directAirCapture, year := 2041, amount := 1000000000 }] = 0 := by decide

-- 211.92(4): 80% actual against 90% projected: the credit at 80% is $52 million, so $6.5 million is recovered.
example : recovery 9000 8000 project = 650000000 := by decide
-- 86%: within five points, nothing.
example : recovery 9000 8600 project = 0 := by decide
-- (3): 5% actual: treated as nil, the whole $58.5 million recovered.
example : recovery 9000 500 project = 5850000000 := by decide
-- (2): before operations, the cumulative credit falls from $58.5 million to $50 million.
example : preOperation 5850000000 5000000000 = 850000000 := by decide

end Canteen.Tests.CarbonCapture
