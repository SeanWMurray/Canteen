import Canteen.ITA.S205.AldaExcessTax

/-!
# Tests: the tax on excess transfers to advanced life deferred annuities

Constructed examples. The ALDA dollar limit used, $170,000, is given rather than computed.
-/

namespace Canteen.Tests.AldaExcessTax

open Canteen Canteen.ITA Canteen.ITA.AldaExcessTax

-- Tomas's RRIF held $400,000 at the end of last year; a $100,000 ALDA transfer is exactly 25%: no excess.
def first : Transfer := { amount := 10000000, priorYearValue := 40000000, earlierYears := 0, earlier := 0 }
example : excessTransfer first = 0 := by decide

-- A second transfer of $30,000 the same year from the same RRIF: the room is $100,000 less $100,000, so all excess.
def second : Transfer := { amount := 3000000, priorYearValue := 40000000, earlierYears := 0, earlier := 10000000 }
example : excessTransfer second = 3000000 := by decide

-- Cumulative excess: the greater of $30,000 and $130,000 less $170,000, so $30,000; tax of $300 a month.
example : cumulativeExcess [first, second] 0 17000000 = 3000000 := by decide
example : monthlyTax [first, second] 0 17000000 = 30000 := by decide

-- Transfers from several plans can breach the dollar limit without any 25% excess: $90,000 from each of two RRSPs
-- worth $400,000 gives $10,000 over $170,000.
def rrspA : Transfer := { amount := 9000000, priorYearValue := 40000000, earlierYears := 0, earlier := 0 }
example : cumulativeExcess [rrspA, rrspA] 0 17000000 = 1000000 := by decide

-- Once the $30,000 is refunded, the tax stops.
example : cumulativeExcess [first, second] 3000000 17000000 = 0 := by decide

-- A waived month.
example : monthlyTax [first, second] 0 17000000 true = 0 := by decide

example : (explain [first, second] 0 17000000).conclusion = true := by decide
