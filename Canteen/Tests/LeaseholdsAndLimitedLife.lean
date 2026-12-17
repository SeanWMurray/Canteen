import Canteen.ITA.S13.LeaseholdsAndLimitedLife

/-!
# Tests: leasehold interests (Schedule III), limited-life property and the Class 14.1 additional allowance, ITR
# 1100(1)(b), (c), (c.1)

Constructed examples.
-/

namespace Canteen.Tests.LeaseholdsAndLimitedLife

open Canteen Canteen.ITA Canteen.ITA.LeaseholdsAndLimitedLife

/-! ## Class 13 -/

-- 12-month periods: January 2025 to December 2039 is 15; July 2025 to June 29, 2030 is 4 whole periods, to June 30 5.
example : periods ⟨2025, 1, 1⟩ ⟨2039, 12, 31⟩ = 15 := by decide
example : periods ⟨2025, 7, 1⟩ ⟨2030, 6, 29⟩ = 4 := by decide
example : periods ⟨2025, 7, 1⟩ ⟨2030, 6, 30⟩ = 5 := by decide
-- A 99-year ground lease counts 40.
example : periods ⟨2025, 1, 1⟩ ⟨2123, 12, 31⟩ = 40 := by decide

-- A restaurant's $100,000 of leasehold improvements in 2025; the lease ends in 2034 with a five-year renewal option.
def fitout : Part :=
  { cost := 10000000, yearStart := ⟨2025, 1, 1⟩, termEnd := ⟨2034, 12, 31⟩, renewalEnd := some ⟨2039, 12, 31⟩ }
-- Fifteen periods: $6,666.66 a year, less than a fifth.
example : fitout.portion = 666666 := by decide
-- In 2025, under the half-year rule: half. As reaccelerated investment incentive property: 150%.
example : ({ fitout with incurredThisYear := true } : Part).allowance = 333333 := by decide
example : ({ fitout with incurredThisYear := true, kind := .accelerated } : Part).allowance = 999999 := by decide
-- Without the renewal option, ten periods.
example : ({ fitout with renewalEnd := none } : Part).portion = 1000000 := by decide
-- A three-year lease: a fifth is the lesser.
def kiosk : Part := { cost := 5000000, yearStart := ⟨2025, 1, 1⟩, termEnd := ⟨2027, 12, 31⟩ }
example : kiosk.portion = 1000000 := by decide
-- Near the end: only what is left.
example : ({ kiosk with claimedBefore := 4900000 } : Part).portion = 100000 := by decide
-- Recovered by claims and proceeds: nil.
example : ({ kiosk with recovered := true } : Part).portion = 0 := by decide
-- The class: both, capped at its undepreciated capital cost, and nil once it was nil.
example : class13 [fitout, kiosk] 100000000 = 1666666 := by decide
example : class13 [fitout, kiosk] 1000000 = 1000000 := by decide
example : class13 [fitout, kiosk] 100000000 true = 0 := by decide

/-! ## Class 14 -/

-- A $100,000 franchise with ten years (3,650 days) left: $10,000 a year.
def franchise : LimitedLife := { cost := 10000000, lifeDays := 3650, daysInYear := 365 }
example : class14 [franchise] 100000000 = 1000000 := by decide
-- Accelerated, available for use in 2023: plus half. In 2024: plus a quarter. Reaccelerated in 2025: plus half.
example : class14 [{ franchise with incentive := .accelerated, availableThisYear := some 2023 }] 100000000 = 1500000 :=
  by decide
example : class14 [{ franchise with incentive := .accelerated, availableThisYear := some 2024 }] 100000000 = 1250000 :=
  by decide
example : class14 [{ franchise with incentive := .reaccelerated, availableThisYear := some 2025 }] 100000000 =
  1500000 := by decide
example : class14 [{ franchise with incentive := .reaccelerated, availableThisYear := some 2030 }] 100000000 =
  1250000 := by decide
-- Capped at the class's undepreciated capital cost.
example : class14 [franchise] 400000 = 400000 := by decide

/-! ## Class 14.1, 1100(1)(c.1) -/

-- A business with $100,000 of old eligible capital at the start of 2017 and $40,000 deducted since: 2% of $60,000.
def bigGoodwill : Goodwill :=
  { yearEnd := 2025, ucc2017 := 10000000, deductedBefore := 4000000, ucc := 5000000, regular := 250000 }
example : bigGoodwill.twoPercent = 120000 := by decide
example : bigGoodwill.additional = 120000 := by decide
-- A small one: 2% of $4,000 is $80, and the top-up brings the year's claim to $500.
def smallGoodwill : Goodwill :=
  { yearEnd := 2025, ucc2017 := 600000, deductedBefore := 200000, ucc := 300000, regular := 15000 }
example : smallGoodwill.additional = 35000 := by decide
example : smallGoodwill.regular + smallGoodwill.additional = 50000 := by decide
-- 13(39) deemed acquisitions reduce the base threefold.
example : ({ bigGoodwill with deemed13_39 := 1000000 } : Goodwill).twoPercent = 60000 := by decide
-- Not for years ending after 2026.
example : ({ bigGoodwill with yearEnd := 2027 } : Goodwill).additional = 0 := by decide

example : (explain [fitout] 100000000).conclusion = true := by decide

end Canteen.Tests.LeaseholdsAndLimitedLife
