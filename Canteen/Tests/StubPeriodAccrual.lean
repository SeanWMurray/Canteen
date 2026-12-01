import Canteen.ITA.S34_2.StubPeriodAccrual

/-!
# Tests: a corporation's stub period accrual (34.2)

Opco has a December 31 year end and a 40% interest in a partnership with a March 31 year end. Constructed examples.
-/

namespace Canteen.Tests.StubPeriodAccrual

open Canteen Canteen.ITA Canteen.ITA.StubPeriodAccrual

-- The period April 1, 2024 to March 31, 2025 (365 days) gave Opco $328,500 of income and $36,500 of taxable capital
-- gains; 275 days of the next period fall in 2025: $275,000 accrued, $27,500 of it taxable capital gains.
def opco : Facts := { incomeBp := 4000, income := 32850000, taxableGains := 3650000, daysInYear := 275, daysEnding := 365 }
example : inclusion opco = 27500000 ∧ gainPart opco = 2750000 ∧ incomePart opco = 24750000 := by decide
-- Next year, deducted: $247,500 of income and $27,500 as an allowable capital loss.
example : reversal opco = (24750000, 2750000) := by decide
-- F: Opco designates $75,000 (expecting a weaker year): $200,000.
example : inclusion { opco with otherDesignation := 7500000 } = 20000000 := by decide
-- B: $50,000 of losses, and $60,000 of allowable capital losses counted only up to the $36,500 of gains: $278,500 net.
example : ({ opco with losses := 5000000, allowableLosses := 6000000 } : Facts).b = 8650000 ∧
    inclusion { opco with losses := 5000000, allowableLosses := 6000000 } = 20982876 := by decide
-- An 8% interest: not significant, nothing.
example : inclusion { opco with incomeBp := 800 } = 0 := by decide
-- A professional corporation, or one bankrupt in the year: nothing.
example : inclusion { opco with professional := true } = 0 ∧ inclusion { opco with bankrupt := true } = 0 := by decide

-- 34.2(3): Opco joins another partnership on July 1, 2025; its period ends March 31, 2026 (274 days) and gives Opco
-- $274,000; 184 days in 2025: up to $184,000; Opco designates $100,000.
example : ({ periodIncome := 27400000, daysInYear := 184, periodDays := 274, designated := 10000000 } : NewMember).inclusion = 10000000 := by decide
example : ({ periodIncome := 27400000, daysInYear := 184, periodDays := 274, designated := 50000000 } : NewMember).inclusion = 18400000 := by decide

end Canteen.Tests.StubPeriodAccrual
