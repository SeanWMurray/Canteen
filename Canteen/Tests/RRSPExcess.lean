import Canteen.ITA.S204_1.RRSPExcess

/-!
# Tests: RRSP over-contributions and the Part X.1 tax (204.1, 204.2)

Constructed examples.
-/

namespace Canteen.Tests.RRSPExcess

open Canteen Canteen.ITA Canteen.ITA.RRSPExcess

-- Leo ended 2025 with $1,000 of room and earned $50,000 in 2025, so 2026 brings $9,000 more; with the $2,000 cushion he
-- may hold $12,000 of undeducted premiums. He pays $10,000 in February and $8,000 in May, then withdraws $6,000 in
-- September.
def leo : Year :=
  { facts := { unusedRoom := 100000, dollarLimit := 3381000, earnedIncomePrior := 5000000 },
    events := [(2, .premium 1000000), (5, .premium 800000), (9, .withdrawal 600000)] }
example : leo.allowance = 1200000 := by decide
-- $6,000 too much from May to August: $60 a month, $240.
example : monthlyExcess leo = [0, 0, 0, 0, 600000, 600000, 600000, 600000, 0, 0, 0, 0] := by decide
example : tax leo = 24000 := by decide

-- Without the withdrawal the excess stays all year: $480.
example : tax { leo with events := leo.events.take 2 } = 48000 := by decide

-- $12,000 of premiums uses the room and the $2,000 cushion exactly: no excess. $14,000 is $2,000 over.
example : cumulativeExcess { leo with events := [(2, .premium 1200000)] } 12 = 0 := by decide
example : cumulativeExcess { leo with events := [(2, .premium 1400000)] } 12 = 200000 := by decide

-- A 17-year-old with no room has no cushion: a $1,000 premium is all excess.
def minor : Year :=
  { facts := { dollarLimit := 3381000 }, adultBefore := false, events := [(1, .premium 100000)] }
example : cumulativeExcess minor 12 = 100000 := by decide

-- A pension adjustment cuts the new room: $9,000 less a $5,000 pension adjustment leaves $4,000.
example : ({ leo with facts := { leo.facts with pensionAdjustment := 500000 } } : Year).allowance = 700000 := by decide

#guard !(explain leo).conclusion

end Canteen.Tests.RRSPExcess
