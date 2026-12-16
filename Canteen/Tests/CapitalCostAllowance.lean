import Canteen.ITA.S13.CapitalCostAllowance

/-!
# Tests: capital cost allowance (Reg. 1100(1)(a), (2))

Constructed examples.
-/

namespace Canteen.Tests.CapitalCostAllowance

open Canteen Canteen.ITA Canteen.ITA.CapitalCostAllowance

-- A $10,000 computer (Class 50, 55%) bought in a year with nothing else: the half-year rule, 55% of
-- $5,000, $2,750.
example : ({ cls := "50", ucc := 1000000, additions := 1000000 } : ClassYear).maximum = 275000 := by decide
-- The next year: 55% of the $7,250 left, $3,987.50.
example : ({ cls := "50", ucc := 725000 } : ClassYear).maximum = 398750 := by decide
-- As accelerated investment incentive property available in 2023: 1.5 times, 55% of $15,000, $8,250.
example : ({ cls := "50", ucc := 1000000, aiip := 1000000, availableYear := 2023 } : ClassYear).maximum = 825000 := by decide
-- AIIP of a general class available in 2025 (Class 8 furniture, 20%): no half-year rule, no enhancement:
-- 20% of $10,000, $2,000.
example : ({ cls := "8", ucc := 1000000, aiip := 1000000, availableYear := 2025 } : ClassYear).maximum = 200000 := by decide
-- The same furniture as ordinary (non-AIIP) property: the half-year rule, $1,000.
example : ({ cls := "8", ucc := 1000000, additions := 1000000 } : ClassYear).maximum = 100000 := by decide
-- Class 50 acquired in 2025 (after April 15, 2024) has its own factor, 9/11 (1100(2) A(c.3)): 55% of
-- $10,000 + $8,181.81, $9,999.99.
example : ({ cls := "50", ucc := 1000000, aiip := 1000000, availableYear := 2025, aFactor := some (9, 11) } : ClassYear).maximum = 999999 := by decide
-- A $40,000 car (Class 10, 30%) bought and an $8,000 one sold, UCC $76,000 before the claim: less half the
-- $32,000 net addition, 30% of $60,000, $18,000.
example : ({ cls := "10", ucc := 7600000, additions := 4000000, dispositions := 800000 } : ClassYear).maximum = 1800000 := by decide
-- A building (Class 1, 4%) with $500,000 of UCC: $20,000.
example : ({ cls := "1", ucc := 50000000 } : ClassYear).maximum = 2000000 := by decide
-- Claiming less leaves more UCC.
example : ({ cls := "1", ucc := 50000000 } : ClassYear).closing 1000000 = 49000000 := by decide
-- A class not listed: no rate.
example : rate "13" = none := by decide
-- The newer classes: 41.1 and 41.2 (mining), 25%; 55 (zero-emission vehicles otherwise in Class 16), 40%; 56
-- (zero-emission automotive equipment), 30%; 57 (carbon capture equipment), 8%; 58 (equipment using captured carbon), 20%;
-- 59 (intangibles for finding carbon storage), 100%; 60 (intangibles for storage wells), 30%.
example : rate "41.1" = some 250 ∧ rate "41.2" = some 250 ∧ rate "55" = some 400 ∧ rate "56" = some 300 ∧
    rate "57" = some 80 ∧ rate "58" = some 200 ∧ rate "59" = some 1000 ∧ rate "60" = some 300 := by decide
-- A Class 57 carbon capture pool of $1,000,000: 8%, $80,000.
example : ({ cls := "57", ucc := 100000000 } : ClassYear).maximum = 8000000 := by decide

-- 1100(3): a first year of 146 days (incorporated August 7): 40% of the maximum. Class 1 at $500,000: $20,000 → $8,000.
example : ({ cls := "1", ucc := 50000000, shortYearDays := some 146 } : ClassYear).maximum = 800000 := by decide

end Canteen.Tests.CapitalCostAllowance
