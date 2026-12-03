import Canteen.ITA.S125_6.JournalismLabourCredit

/-!
# Tests: the Canadian journalism labour tax credit, 125.6

Constructed examples.
-/

namespace Canteen.Tests.JournalismLabourCredit

open Canteen Canteen.ITA Canteen.ITA.JournalismLabourCredit

def paper : Organization := { qualifiedCanadian := true }
example : paper.qualifying = true ∧ ({ paper with broadcastingLicence := true } : Organization).qualifying = false ∧
    ({ paper with canadianOwnership := false } : Organization).qualifying = false := by decide

-- A reporter paid $70,000 with $5,000 of wage assistance; an editor paid $120,000; a 20-hour-a-week columnist; a
-- photographer spending 60% of their time on news content.
def reporter : Employee :=
  { averageWeeklyHours := 37, fortyWeeks := true, newsPercent := 90, salary := 7000000, assistance := 500000 }
def editor : Employee := { averageWeeklyHours := 40, fortyWeeks := true, newsPercent := 80, salary := 12000000 }
def columnist : Employee := { averageWeeklyHours := 20, fortyWeeks := true, newsPercent := 100, salary := 4000000 }
def photographer : Employee := { averageWeeklyHours := 40, fortyWeeks := true, newsPercent := 60, salary := 6000000 }
example : reporter.expenditure 365 = 6500000 ∧ editor.expenditure 365 = 8500000 ∧ columnist.expenditure 365 = 0 ∧
    photographer.expenditure 365 = 0 := by decide
-- A contract of 30 weeks: not eligible.
example : ({ editor with fortyWeeks := false } : Employee).eligible = false := by decide
-- A first year of 200 qualifying days: the editor's cap is $85,000 × 200/365.
example : editor.expenditure 200 = 4657534 := by decide

-- (2)(b): the 2025 calendar year: 35% of $150,000 less $10,000 of Aid to Publishers: $42,500.
def y2025 : Year :=
  { qualifyingDays := 365, daysBefore2027 := 365, employees := [reporter, editor, columnist, photographer],
    aidToPublishers := 1000000 }
example : y2025.total = 15000000 ∧ credit paper y2025 = 4250000 := by decide
-- (2)(c): a year from July 1, 2026 to June 30, 2027 (184 days before 2027): 35% of 184/365 and 25% of 181/365.
example : credit paper { y2025 with daysBefore2027 := 184, aidToPublishers := 0 } = 4506164 := by decide
-- (2)(d): after 2026: 25%.
example : credit paper { y2025 with daysBefore2027 := 0, aidToPublishers := 0 } = 3750000 := by decide
-- Funding above the credit: nil. A broadcaster: nil.
example : credit paper { y2025 with aidToPublishers := 6000000 } = 0 ∧
    credit { paper with broadcastingLicence := true } y2025 = 0 := by decide

-- (2.1): a partnership's $42,500 credit; a corporate member with a 30% specified proportion, the eligible members'
-- proportions totalling 80%: $15,937.50.
example : memberShare 4250000 30 80 = 1593750 := by decide

example : (explain paper y2025).conclusion = true := by decide

end Canteen.Tests.JournalismLabourCredit
