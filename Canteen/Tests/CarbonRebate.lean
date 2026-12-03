import Canteen.ITA.S127.CarbonRebate

/-!
# Tests: the Canada Carbon Rebate for Small Businesses, 127.421

Constructed examples (the per-employee amounts are illustrative, not the Minister's).
-/

namespace Canteen.Tests.CarbonRebate

open Canteen Canteen.ITA Canteen.ITA.CarbonRebate

-- A CCPC with 10 employees in Ontario ($400 each) and 3 in Alberta ($500 each) in a calendar year: $5,500.
example : CalendarYear.rebate true { provinces := [{ perEmployee := 40000, employees := 10 }, { perEmployee := 50000, employees := 3 }], employedInCanada := 13 } = 550000 := by
  decide
-- 600 employees across Canada: nothing for that year.
example : CalendarYear.rebate true { provinces := [{ perEmployee := 40000, employees := 600 }], employedInCanada := 600 } = 0 := by decide
-- Two years (2019 and 2020), the return for 2023 filed in time: both counted; filed late: nothing.
example : deemedPaid true true [{ provinces := [{ perEmployee := 40000, employees := 10 }], employedInCanada := 10 },
    { provinces := [{ perEmployee := 30000, employees := 12 }], employedInCanada := 12 }] = 760000 := by decide
example : deemedPaid true false [{ provinces := [{ perEmployee := 40000, employees := 10 }], employedInCanada := 10 }] = 0 := by decide
-- Not a CCPC throughout the year (C is nil): nothing.
example : deemedPaid false true [{ provinces := [{ perEmployee := 40000, employees := 10 }], employedInCanada := 10 }] = 0 := by decide
-- A province for which no amount was specified: nil (5).
example : CalendarYear.rebate true { provinces := [{ employees := 10 }], employedInCanada := 10 } = 0 := by decide

end Canteen.Tests.CarbonRebate
