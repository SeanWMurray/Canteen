import Canteen.ITA.S34_2.StubShortfall

/-!
# Tests: 34.3

Constructed examples.
-/

namespace Canteen.Tests.StubShortfall

open Canteen Canteen.ITA Canteen.ITA.StubShortfall

-- A corporation's partnership has a fiscal period running from April 1 of its base year to March 31. Its share of the
-- period's income turns out to be $400,000, of which 275 of 365 days fell in the base year: an actual stub period
-- accrual of $301,369.86. The accrual it would have included without designating was $320,000; it designated F and
-- included only $100,000. A year later, at 5% a year: interest on the $201,369.86 shortfall is $10,068.49, the safe
-- band 25% of $15,068.49, or $3,767.12, and half the excess is a penalty: $13,219.17 in all.
def shortfall : Partnership :=
  { shareIncome := 400000_00, daysInBaseYear := 275, daysInPeriod := 365, accrualWithoutF := 320000_00,
    included := 100000_00, designated := 220000_00, days := 365, rateBp := 500 }
example : shortfall.actual = 301369_86 ∧ shortfall.adjustment = 10068_49 ∧ shortfall.safe = 3767_12 := by decide
example : inclusion [shortfall] = 13219_17 := by decide

-- Including $240,000 leaves a shortfall within the 25% band: interest only, no penalty.
def close : Partnership := { shortfall with included := 240000_00, designated := 80000_00 }
example : close.adjustment = 3068_49 ∧ penalty [close] = 0 ∧ inclusion [close] = 3068_49 := by decide

-- The partnership did worse than expected ($100,000 of income): the inclusion was too high, the adjustment is
-- negative, and nothing is included.
example : inclusion [{ shortfall with shareIncome := 100000_00 }] = 0 := by decide

-- No designation: 34.3(3) does not apply.
example : inclusion [{ shortfall with designated := 0 }] = 0 := by decide
-- Qualifying transitional income, in the first year 34.2(17) applies: not yet.
example : inclusion [shortfall] false = 0 := by decide

example : (explain [shortfall]).conclusion = true := by decide

end Canteen.Tests.StubShortfall
