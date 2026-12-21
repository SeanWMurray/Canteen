import Canteen.ITA.S147_1.RppRegistration

/-!
# Tests: RPPs, registration, interim status, amendments, administrators and revocation

Constructed examples.
-/

namespace Canteen.Tests.RppRegistration

open Canteen Canteen.ITA Canteen.ITA.RppRegistration

-- A plan that began July 1, 2025 applies in March 2026: registered from January 1, 2026.
example : effectiveFrom 2026 20250701 = 20260101 := by decide
-- A plan that begins September 1, 2026 and applies in 2026: from September 1.
example : effectiveFrom 2026 20260901 = 20260901 := by decide
example : (explain 2026 20260901).conclusion = true := by decide

-- Required to register under pension standards law but has not applied: cannot be registered.
example : registrable true true true false = false := by decide
example : registrable true true false false = true := by decide

-- Interim status: in force on June 1, 2026 while the application is pending; gone once refused.
example : treatedRegistered 2026 20250701 20260601 none = true := by decide
example : treatedRegistered 2026 20250701 20260601 (some (20261001, true)) = false := by decide
example : treatedRegistered 2026 20250701 20261101 (some (20261001, false)) = false := by decide

example : amendmentAcceptable true true false = false := by decide

-- A board of 5 trustees with 3 Canadian residents is fine; with 2, only with the Minister's permission.
example : administratorOk 5 3 false = true := by decide
example : administratorOk 5 2 false = false := by decide
example : administratorOk 5 2 true = true := by decide

-- The plan failed on March 1, 2025; the notice of intent names April 1, 2025; revocation from April 1 is allowed,
-- from February 1 is not.
example : revocationDateOk 20250301 20250401 20250401 = true := by decide
example : revocationDateOk 20250301 20250401 20250201 = false := by decide

example : earliestRevocationNotice 100 false = 130 := by decide
example : earliestRevocationNotice 100 true = 100 := by decide
example : revoked true false = true := by decide
example : asRegistered false true = true := by decide
