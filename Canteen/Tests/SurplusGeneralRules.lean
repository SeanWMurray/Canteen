import Canteen.ITA.Reg5900.SurplusGeneralRules

/-!
# Tests: general rules for the surplus computations (Regulations 5907(1.01), (1.02), (3) to (6), (11.11))

Constructed examples.
-/

namespace Canteen.Tests.SurplusGeneralRules

open Canteen Canteen.ITA Canteen.ITA.SurplusGeneralRules

-- Canco buys a Singapore company from an unrelated seller in July; it moved its residence to Singapore in March:
-- treated as resident there all year. Bought from Canco's parent instead: not.
example : residentThroughout true false true false = true := by decide
example : residentThroughout true true true false = false := by decide
-- An affiliate held since 1968: treated as acquired on January 1, 1972; one bought in 1990 keeps its date.
example : becameAffiliate ⟨1968, 5, 1⟩ = ⟨1972, 1, 1⟩ := by decide
example : becameAffiliate ⟨1990, 3, 15⟩ = ⟨1990, 3, 15⟩ := by decide
-- (4): US state taxes count as taxes paid to the government of the United States.
example : Government.stateOrProvince.isCountry = true := by decide
-- (6): a Swiss affiliate keeps its surplus in euros if Canco shows that is reasonable; otherwise in francs.
example : calculatingCurrency "CHF" (some "EUR") true = "EUR" ∧ calculatingCurrency "CHF" (some "EUR") false = "CHF" :=
  by decide

-- (11.11): an information exchange agreement entering into force on September 1, 2026 for an affiliate whose year
-- runs from January 1: effective from January 1, 2026, so the jurisdiction is a designated treaty country for 2026.
def tiea : AffiliateBusinessLocation.Agreement := ⟨.informationExchange, ⟨2025, 6, 1⟩, true, ⟨2026, 9, 1⟩, none⟩
example : (withTiea tiea ⟨2026, 1, 1⟩).effectiveFrom = ⟨2026, 1, 1⟩ := by decide
example : (withTiea tiea ⟨2026, 1, 1⟩).designates ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide

#guard (explain true false true false).conclusion
#guard !(explain true true true false).conclusion
