import Canteen.ITA.S37.ResearchExpenditures

/-!
# Tests: SR&ED expenditures, 37(8), (9) to (9.3); 127(9), (18), (26); ITR 2900(4) to (10)

Constructed examples, with the 2025 Year's Maximum Pensionable Earnings ($71,300).
-/

namespace Canteen.Tests.ResearchExpenditures

open Canteen Canteen.ITA Canteen.ITA.ResearchExpenditures

-- An engineer paid $100,000 and a $10,000 bonus, 95% on SR&ED: all $110,000 counts; the proxy base excludes the bonus.
example : Employee.expenditure 7130000 { wages := 10000000, bonus := 1000000, srBp := 9500 } = 11000000 ∧
    Employee.proxyBase 7130000 { wages := 10000000, bonus := 1000000, srBp := 9500 } = 10000000 := by decide
-- Half time: half of each.
example : Employee.expenditure 7130000 { wages := 10000000, bonus := 1000000, srBp := 5000 } = 5500000 ∧
    Employee.proxyBase 7130000 { wages := 10000000, bonus := 1000000, srBp := 5000 } = 5000000 := by decide
-- An owner-manager (a specified employee) paid $500,000, all on SR&ED: $356,500 counts (5 × $71,300); in the proxy
-- base, $178,250 (2.5 × $71,300, less than 75%).
example : Employee.expenditure 7130000 { wages := 50000000, srBp := 10000, specified := true } = 35650000 ∧
    Employee.proxyBase 7130000 { wages := 50000000, srBp := 10000, specified := true } = 17825000 := by decide
-- Specified for half the year (182 days): $177,761.64.
example : Employee.expenditure 7130000 { wages := 50000000, srBp := 10000, specified := true, specifiedDays := 182 } = 17776164 := by decide

-- The proxy method: the engineer, $20,000 of materials, $30,000 of shared leases (half counts), $50,000 to an arm's
-- length contractor and $40,000 to a related one: current expenditures $235,000; qualified $145,000 in-house, $40,000
-- (80%) of the arm's length contract, and a $55,000 proxy amount: $240,000.
example : ({ ympe := 7130000, proxy := true, employees := [{ wages := 10000000, bonus := 1000000, srBp := 9500 }], materials := 2000000, sharedLeases := 3000000, contractsArmsLength := 5000000, contractsNonArmsLength := 4000000 } : Facts).current = 23500000 := by
  decide
example : ({ ympe := 7130000, proxy := true, employees := [{ wages := 10000000, bonus := 1000000, srBp := 9500 }], materials := 2000000, sharedLeases := 3000000, contractsArmsLength := 5000000, contractsNonArmsLength := 4000000 } : Facts).qualifiedCurrent = 24000000 := by
  decide
-- 2900(6): other business deductions of only $30,000: the proxy amount is $30,000.
example : ({ ympe := 7130000, proxy := true, employees := [{ wages := 10000000, bonus := 1000000, srBp := 9500 }], materials := 2000000, sharedLeases := 3000000, contractsArmsLength := 5000000, overheadCap := some 3000000 } : Facts).qualifiedCurrent = 21500000 := by
  decide
-- The traditional method: $80,000 of overhead directly attributable instead of the proxy amount: $250,000.
example : ({ ympe := 7130000, proxy := false, employees := [{ wages := 10000000, bonus := 1000000, srBp := 9500 }], materials := 2000000, otherCurrent := 8000000, contractsArmsLength := 5000000 } : Facts).qualifiedCurrent = 25000000 := by
  decide
-- 127(18), (26): $10,000 of provincial assistance, and $10,000 of salary unpaid 180 days after the year end: $230,000
-- and $220,000.
example : ({ ympe := 7130000, proxy := false, employees := [{ wages := 10000000, bonus := 1000000, srBp := 9500 }], materials := 2000000, otherCurrent := 8000000, contractsArmsLength := 5000000, assistance := 1000000, unpaid := 1000000 } : Facts).qualifiedCurrent = 23000000 := by
  decide

end Canteen.Tests.ResearchExpenditures
