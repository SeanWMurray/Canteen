import Canteen.ITA.S261.FunctionalCurrency

/-!
# Tests: reporting in a functional currency, 261

Constructed examples. Rates in millionths.
-/

namespace Canteen.Tests.FunctionalCurrency

open Canteen Canteen.ITA Canteen.ITA.FunctionalCurrency

-- 261(1): the US dollar is a qualifying currency; the Canadian dollar and an unprescribed Swiss franc are not.
example : Currency.usd.qualifying = true ∧ Currency.cad.qualifying = false ∧ (Currency.other "CHF" false).qualifying = false := by decide
-- "functional currency": a US-dollar-reporting subsidiary that keeps its books in US dollars.
example : functional .usd true = true ∧ functional .usd false = false := by decide

-- 261(3): elected 45 days into the year: it applies; 75 days: too late; a mortgage investment corporation: never.
example : ({ residentCorporationThroughout := true, electionDay := 45, functionalCurrency := true } : Taxpayer).applies = true := by decide
example : ({ residentCorporationThroughout := true, electionDay := 75, functionalCurrency := true } : Taxpayer).applies = false := by decide
example : ({ residentCorporationThroughout := true, excludedCorporation := true, electionDay := 45, functionalCurrency := true } : Taxpayer).applies = false := by
  decide

-- 261(4): revoked on March 10, 2025: not for a year beginning July 1, 2025; for one beginning October 1, 2025.
example : revocationApplies (2025, 3, 10) (2025, 7, 1) = false ∧ revocationApplies (2025, 3, 10) (2025, 10, 1) = true := by decide
-- Revoked on August 31, 2025: six months later is February 28, 2026.
example : sixMonthsAfter (2025, 8, 31) = (2026, 2, 28) ∧ revocationApplies (2025, 8, 31) (2026, 2, 28) = true ∧
    revocationApplies (2025, 8, 31) (2026, 2, 27) = false := by decide

-- 261(5)(c): C$1,000,000 of Canadian revenue at US$0.73: US$730,000.
example : convert 100000000 730000 = 73000000 := by decide
-- 261(5)(b): the $500,000 business limit at US$0.75 on the first day of the year: US$375,000.
example : dollarAmount 50000000 750000 = 37500000 := by decide
-- 261(7): a C$100,000 non-capital loss and C$40,000 of undepreciated capital cost at US$0.74 on the transition: US$74,000
-- and US$29,600.
example : transition [10000000, 4000000] 740000 = [7400000, 2960000] := by decide
-- 261(8), (9): a C$10,000,000 debt from before the transition (US$7,500,000 at US$0.75), repaid when the Canadian dollar
-- buys US$0.70: a US$500,000 gain; repaid at the transition rate, none.
example : debtGain 1000000000 750000 700000 = 50000000 ∧ debtGain 1000000000 750000 750000 = 0 := by decide

end Canteen.Tests.FunctionalCurrency
