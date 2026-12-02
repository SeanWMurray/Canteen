import Canteen.ITA.S17.NonResidentDebt

/-!
# Tests: amounts owed by non-residents, section 17

A Canadian corporation lends its foreign subsidiary $1,000,000, interest-free, outstanding all year and for more than
a year; the prescribed rate is 5%, a reasonable rate 6%. Constructed examples.
-/

namespace Canteen.Tests.NonResidentDebt

open Canteen Canteen.ITA Canteen.ITA.NonResidentDebt

def loan : Facts := { periods := [{ days := 365, balance := 100000000, prescribedBp := 500, reasonableBp := 600 }] }

-- 17(1): $50,000 of interest at the prescribed rate.
example : a loan = 5000000 ∧ inclusion loan = 5000000 := by decide
-- 3% charged: $30,000 included, so $20,000 more.
example : inclusion { loan with interestIncluded := 3000000 } = 2000000 := by decide
-- 6% charged: reasonable, so 17(1) does not apply.
example : inclusion { loan with interestIncluded := 6000000 } = 0 := by decide
-- Half repaid at mid-year: interest on $1,000,000 for 182 days and $500,000 for 183.
example : a { loan with periods := [{ days := 182, balance := 100000000, prescribedBp := 500, reasonableBp := 600 }, { days := 183, balance := 50000000, prescribedBp := 500, reasonableBp := 600 }] } = 3746575 := by decide
-- (8): 60% established as used in a controlled foreign affiliate's active business; (7): all of it subject to Part XIII.
example : inclusion { loan with activeBusinessBp := 6000 } = 2000000 := by decide
example : inclusion { loan with partXIIIBp := 10000 } = 0 := by decide
-- (9): a trade receivable from an unrelated customer; (1.1)(b): within a year.
example : inclusion { loan with tradeDebt := true } = 0 ∧ inclusion { loan with overAYear := false } = 0 := by decide

-- 17(2): the subsidiary borrows from a foreign bank, which the corporation funded on deposit (judged).
def backToBack : Facts := { loan with indirect := some { becauseOfCorporation := .judged "J-17-2" true } }
example : inclusion backToBack = 5000000 ∧ (explain backToBack).reliesOn = ["J-17-2"] := by decide
-- An exempt transfer (a deposit at an arm's length rate), or (3)(b), and it is not deemed owed.
example : inclusion { backToBack with indirect := some { becauseOfCorporation := .judged "J-17-2" true, exempt := true } } = 0 := by decide
example : inclusion { backToBack with indirect := some { becauseOfCorporation := .judged "J-17-2" true, unrelatedArmsLength := true } } = 0 := by
  decide

-- 17(4): a member with a quarter of the value of a partnership owed $1,000,000.
example : share 100000000 2500000 10000000 = 25000000 := by decide

end Canteen.Tests.NonResidentDebt
