import Canteen.ITA.S18_1.MatchableExpenditures

/-!
# Tests: matchable expenditures, 18.1

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.MatchableExpenditures

open Canteen Canteen.ITA Canteen.ITA.MatchableExpenditures

-- A partnership pays $1 million for a 10-year right to a share of a film's revenue, acquired at the start of April of its
-- first year. Year 1: 9 months, $50,000 of revenue: (a) is the lesser of $200,000 and 9/120 of $1 million ($75,000);
-- (b) $50,000; $50,000 is deducted and $25,000 of (a) carries. Year 2: $150,000 of revenue: (a) $100,000 + $25,000;
-- $125,000 deducted, $25,000 of (b) carrying. Year 3: $40,000 of revenue: (b) $65,000. Year 4: the right is sold for
-- $300,000 (income, with $20,000 of revenue): the whole $760,000 remainder is deducted.
def r : Right := { expenditure := 100000000, termMonths := some 120 }
def ys : List Year :=
  [ { monthsAfter := 9, income := 5000000, otherwiseDeductible := 100000000 },
    { monthsAfter := 12, income := 15000000 },
    { monthsAfter := 12, income := 4000000 },
    { monthsAfter := 12, income := 32000000, ends := true } ]
example : r.b = 120 ∧ r.aLimit { monthsAfter := 9 } = 7500000 := by decide
example : (run r {} ys).2 = [5000000, 12500000, 6500000, 76000000] := by decide
example : (run r {} ys).1.deducted = 100000000 := by decide

-- (8), (10): the partnership's affiliate buys the right back within 30 days and keeps it: in year 4 the least amount,
-- $135,000; in year 5 $100,000; in year 6 the affiliate sells it (the 30-day period begins): the $525,000 remainder.
def ys2 : List Year :=
  [ { monthsAfter := 9, income := 5000000, otherwiseDeductible := 100000000 },
    { monthsAfter := 12, income := 15000000 },
    { monthsAfter := 12, income := 4000000 },
    { monthsAfter := 12, income := 32000000, ends := true, substituted := true },
    { monthsAfter := 12 },
    { monthsAfter := 12, suspensionEnds := true } ]
example : (run r {} ys2).2 = [5000000, 12500000, 6500000, 13500000, 10000000, 52500000] := by decide

-- (5)(d): an indefinite term is 240 months: $37,500 in year 1, then $50,000 a year.
example : (run { r with termMonths := none } {} ys).2 = [3750000, 5000000, 5000000, 86250000] := by decide
-- (5)(b): a five-year right with renewals to 25 years: B is capped at 240.
example : ({ r with termMonths := some 300 } : Right).b = 240 := by decide

-- (17): $850,000 of revenue in the first year (over 80%): no (a) limit; the $850,000 of (b) is deducted.
example : (run { r with quickRecovery := true } {}
    [{ monthsAfter := 9, income := 85000000, otherwiseDeductible := 100000000 }]).2 = [85000000] := by decide
-- (15), (16): outside the rules: deducted when it would otherwise be.
example : (run { r with excluded := true } {} ys).2 = [100000000, 0, 0, 0] := by decide
-- (14): a reasonably certain return: nothing.
example : (run { r with certainReturn := true } {} ys).2 = [0, 0, 0, 0] := by decide

example : (explain r ys).conclusion = true := by decide

end Canteen.Tests.MatchableExpenditures
