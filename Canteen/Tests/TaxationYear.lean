import Canteen.ITA.S249.TaxationYear

/-!
# Tests: 249(1) to (3), 99

Constructed examples.
-/

namespace Canteen.Tests.TaxationYear

open Canteen Canteen.ITA Canteen.ITA.TaxationYear

-- 249(1): a corporation's taxation year is its fiscal period; an individual's the calendar year.
example : period .corporation = .fiscalPeriod ∧ period .other = .calendarYear ∧ period .graduatedRateEstate = .estateAccounts := by decide

-- 249(1.1): a corporation that changed its year-end has two taxation years ending in 2025.
example : referredTo [⟨2024, 12, 31⟩, ⟨2025, 3, 31⟩, ⟨2025, 12, 31⟩, ⟨2026, 12, 31⟩] 2025 = [⟨2025, 3, 31⟩, ⟨2025, 12, 31⟩] := by decide

-- 249(3): a 52-53 week year ending December 15, 2024, then a 391-day period ending January 10, 2026: a year is
-- deemed to end December 31, 2025.
example : withDeemedEnds ⟨2024, 12, 15⟩ [⟨2026, 1, 10⟩, ⟨2027, 1, 9⟩] = [⟨2025, 12, 31⟩, ⟨2026, 1, 10⟩, ⟨2027, 1, 9⟩] := by decide
-- Regular years: nothing inserted.
example : withDeemedEnds ⟨2024, 12, 31⟩ [⟨2025, 12, 31⟩] = [⟨2025, 12, 31⟩] := by decide

-- 99(1): a partnership that ceases on September 30, 2025: its fiscal period ends September 29.
example : endsOn ⟨2025, 9, 30⟩ = ⟨2025, 9, 29⟩ := by decide
-- 99(2): a resident member electing: the period ends December 31 as it would have.
example : memberPeriodEnd { elects := true } ⟨2025, 9, 30⟩ ⟨2025, 12, 31⟩ = ⟨2025, 12, 31⟩ := by decide
-- (3), (4): non-resident then, or an ITAR election: invalid.
example : ({ elects := true, residentThen := false } : Member).validElection = false := by decide
example : ({ elects := true, itarElection := true } : Member).validElection = false := by decide

example : (explain { elects := true } ⟨2025, 9, 30⟩ ⟨2025, 12, 31⟩).conclusion = true := by decide

end Canteen.Tests.TaxationYear
