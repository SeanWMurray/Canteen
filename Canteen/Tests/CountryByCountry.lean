import Canteen.ITA.S233_8.CountryByCountry

/-!
# Tests: 233.8

Constructed examples.
-/

namespace Canteen.Tests.CountryByCountry

open Canteen Canteen.ITA Canteen.ITA.CountryByCountry

-- 233.8(1): a Canadian group with US and UK subsidiaries and €900 million of revenue last year: an MNE group;
-- €600 million: excluded; €2 billion but all in Canada: not.
def big : Group := { jurisdictions := ["CA", "US", "GB"], priorRevenueEuros := 900000000 }
example : big.mne = true ∧ ({ big with priorRevenueEuros := 600000000 } : Group).mne = false := by decide
example : ({ jurisdictions := ["CA", "CA"], priorRevenueEuros := 2000000000 } : Group).mne = false := by decide
-- (2): a partnership parent organized in Delaware and resident nowhere: Delaware.
example : partnershipResidence none "US-DE" = "US-DE" ∧ partnershipResidence (some "GB") "US-DE" = "GB" := by decide

-- (3)(a): a Toronto parent files.
example : ({ group := big, parentInCanada := true } : Facts).filer = .parent := by decide
-- (3)(b): a US parent with an exchange agreement: the Canadian subsidiaries file nothing.
example : ({ group := big, parentInCanada := false, canadianEntities := 2 } : Facts).filer = .none := by decide
-- A parent in a jurisdiction without an agreement: both Canadian subsidiaries file, or (4) one designated.
def noAgreement : Facts := { group := big, parentInCanada := false, parent := { agreement := false }, canadianEntities := 2 }
example : noAgreement.filer = .eachLocal 2 ∧ ({ noAgreement with designated := true } : Facts).filer = .designatedLocal := by decide
-- Systemic failure: only once the Minister has notified.
def failing : Facts := { group := big, parentInCanada := false, parent := { systemicFailure := true }, canadianEntities := 1 }
example : failing.filer = .none ∧ ({ failing with notified := true } : Facts).filer = .eachLocal 1 := by decide
-- (5): a surrogate parent filing in Ireland, which exchanges with Canada and was notified: no Canadian filing; if
-- Ireland was not notified: filing.
def surrogate : Surrogate := { jurisdiction := {} }
example : ({ noAgreement with surrogate := some surrogate } : Facts).filer = .none := by decide
example : ({ noAgreement with surrogate := some { surrogate with notifiedJurisdiction := false } } : Facts).filer = .eachLocal 2 := by decide
-- An excluded group: nothing.
example : ({ noAgreement with group := { big with priorRevenueEuros := 700000000 } } : Facts).filer = .none := by decide

-- (6): a year ending December 31, 2025: due December 31, 2026; a notice on December 20, 2026: January 19, 2027; a
-- year ending February 29, 2028: February 28, 2029.
example : dueDate ⟨2025, 12, 31⟩ none = ⟨2026, 12, 31⟩ := by decide
example : dueDate ⟨2025, 12, 31⟩ (some ⟨2026, 12, 20⟩) = ⟨2027, 1, 19⟩ := by decide
example : dueDate ⟨2025, 12, 31⟩ (some ⟨2026, 3, 1⟩) = ⟨2026, 12, 31⟩ := by decide
example : twelveMonthsAfter ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ := by decide

example : (explain noAgreement).conclusion = true := by decide

end Canteen.Tests.CountryByCountry
