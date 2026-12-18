import Canteen.ITA.S110_7.NorthernResidents

/-!
# Tests: the northern residents deduction (110.7)

Constructed examples.
-/

namespace Canteen.Tests.NorthernResidents

open Canteen Canteen.ITA Canteen.ITA.NorthernResidents

-- Mary lives all year in Iqaluit (a northern zone), keeping her own apartment, and earns $90,000: $22 a day, $8,030.
def mary : Facts :=
  { consecutiveMonths := 12, income := 9000000, periods := [{ zone := .northern, days := 365, householdDays := 365 }] }
example : residency mary = 803000 := by decide

-- Living in a room in a co-worker's house (no household of her own): $11 a day, $4,015.
example : residency { mary with periods := [{ zone := .northern, days := 365 }] } = 401500 := by decide

-- In an intermediate zone: half, $4,015.
example : residency { mary with periods := [{ zone := .intermediate, days := 365, householdDays := 365 }] } = 401500 := by
  decide

-- A summer student earning $10,000 is held to 20% of income: $2,000.
example : residency { mary with income := 1000000 } = 200000 := by decide

-- Five months is not enough.
example : deduction { mary with consecutiveMonths := 5 } = 0 := by decide

-- Travel: Mary has no employer travel benefit. She flies south three times ($900, $1,100, $700) and once for surgery
-- ($2,500). The two first ordinary trips and the medical one count, but with no employer benefit she is held to the
-- $1,200 standard amount.
def trips : List Trip :=
  [⟨"Mary", 90000, false⟩, ⟨"Mary", 110000, false⟩, ⟨"Mary", 70000, false⟩, ⟨"Mary", 250000, true⟩]
example : travel { mary with trips := trips } = 120000 := by decide
-- With an employer travel benefit, the three countable trips: $4,500.
example : travel { mary with trips := trips, withEmployerBenefit := ["Mary"] } = 450000 := by decide

-- Her son also travels once ($800): each person has their own limit, $1,200 + $800.
example : travel { mary with trips := trips ++ [⟨"Son", 80000, false⟩] } = 200000 := by decide

#guard (explain mary).conclusion

end Canteen.Tests.NorthernResidents
