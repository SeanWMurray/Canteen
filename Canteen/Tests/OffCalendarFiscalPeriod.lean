import Canteen.ITA.S34_1.OffCalendarFiscalPeriod

/-!
# Tests: a proprietor's off-calendar fiscal period (34.1, 249.1)

A consultant's business has a January 31 year end, by a 249.1(4) election. Constructed examples.
-/

namespace Canteen.Tests.OffCalendarFiscalPeriod

open Canteen Canteen.ITA Canteen.ITA.OffCalendarFiscalPeriod

-- 2025: the period February 1, 2024 to January 31, 2025 (366 days) earned $90,000; 334 days of the next period fall in
-- 2025: $82,131.14 added, last year's $75,000 deducted: $97,131.14 of business income.
def y2025 : Year := { income := 9000000, daysAfter := 334, daysEnding := 366, priorAddition := 7500000 }
example : y2025.addition = 8213114 ∧ y2025.businessIncome = 9713114 := by decide
-- The period's income includes a $10,000 taxable capital gain on qualified small business shares, all deducted under
-- 110.6: it is left out of the addition.
example : ({ y2025 with qualifyingGains := 1000000, deduction110_6 := 1500000 } : Year).addition = 7300546 := by decide
-- The consultant stops in 2025: no addition, only last year's comes off.
example : ({ y2025 with ends := true } : Year).businessIncome = 1500000 := by decide

-- 34.1(2): a business begun on July 1, 2025 with a June 30 year end: the first period earns $60,000 by June 30, 2026,
-- 184 of its 365 days in 2025; up to $30,246.57 may be designated for 2025.
def started : FirstYear := { periodIncome := 6000000, daysInYear := 184, periodDays := 365, designated := 5000000 }
example : started.addition = 3024657 := by decide
-- Designating $10,000: $10,000.
example : ({ started with designated := 1000000 } : FirstYear).addition = 1000000 := by decide

-- 34.1(9): the proprietor dies on April 30, 2025: the short period February 1 to April 30 (89 days) against the 366 of
-- the period ending January 31: on the representative's election, $21,885.24.
example : ({ income := 9000000, shortDays := 89, otherDays := 366, elected := true } : DeathYear).addition = 2188524 := by decide

-- 249.1: an individual without the election must end the period by December 31; with it, the next year will do; a tax
-- shelter business may not.
example : ({} : Taxpayer).mayEndIn 2025 2026 = false ∧ ({ elected := true } : Taxpayer).mayEndIn 2025 2026 = true ∧
    ({ elected := true, taxShelter := true } : Taxpayer).mayEndIn 2025 2026 = false := by decide
-- A corporation (not under (b)): a period running into the next year is fine.
example : ({ calendarRule := false } : Taxpayer).mayEndIn 2025 2026 = true := by decide

end Canteen.Tests.OffCalendarFiscalPeriod
