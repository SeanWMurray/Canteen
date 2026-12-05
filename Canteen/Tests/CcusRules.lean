import Canteen.ITA.S127_44.CcusRules

/-!
# Tests: section 127.44, the rest

Constructed examples.
-/

namespace Canteen.Tests.CcusRules

open Canteen Canteen.ITA Canteen.ITA.CarbonCapture Canteen.ITA.CcusRules

-- (9)(c), (e): equipment paid for in 2024, imported in 2025: 2025.
def capture : Spend := { kind := .otherCapture, incurred := 2024, acquired := 2025, amount := 100000000_00 }
example : capture.year = 2025 ∧ capture.qualified = 100000000_00 := by decide
-- (9)(a): $10,000,000 of non-government assistance comes off; (9)(b)(ii) used equipment: nothing.
example : { capture with assistance := 10000000_00 }.qualified = 90000000_00 := by decide
example : { capture with tainted := true }.qualified = 0 ∧ { capture with flipped := true }.qualified = 0 := by decide
-- (9)(b)(i): incurred in 2021: nothing.
example : { capture with incurred := 2021, acquired := 2021 }.qualified = 0 := by decide

-- (4): at a 100% eligible use percentage, 50% of $100,000,000 = $50,000,000; with $5,000,000 from a partnership.
example : development 10000 [capture] = 50000000_00 ∧ development 10000 [capture] 5000000_00 = 55000000_00 := by decide
-- At 80%: $40,000,000.
example : development 8000 [capture] = 40000000_00 := by decide

-- (9)(b)(v), (5): $15,000,000 of post-commercial refurbishment in 2030 against $100,000,000 before: $10,000,000
-- counts, a $5,000,000 refurbishment credit at 50%.
def refurb : Spend := { kind := .otherCapture, incurred := 2030, acquired := 2030, amount := 15000000_00, postCommercial := true }
example : postCommercialAllowed [capture, refurb] = 10000000_00 := by decide
example : refurbishment 10000 [capture, refurb] 2030 = 5000000_00 := by decide

-- (6), (9)(g): the projected percentage falls from 90% to 80%: a revised plan; overdue, no credit.
example : revisionRequired false 9000 8000 = true ∧ revisionRequired false 9000 8600 = false := by decide
example : projected 9000 true = 0 ∧ development (projected 9000 true) [capture] = 0 := by decide

-- (13), (14): Alberta always; a state designated from day 100 and revoked from day 500.
example : Jurisdiction.alberta.designated 0 = true := by decide
example : (Jurisdiction.other (some 100) (some 500)).designated 300 = true := by decide
example : (Jurisdiction.other (some 100) (some 500)).designated 500 = false := by decide
-- A revocation made on day 470 proposing day 480 takes effect on day 500.
example : revocationEffective 470 480 = 500 := by decide
-- (14.1): a formation no longer designated, but designated at an earlier expenditure: still counts.
example : storageCounts false true true true = true ∧ storageCounts false true false true = false := by decide

-- (11), (16), (17).
example : memberShare 20000000_00 1 4 = 5000000_00 ∧ creditAllowed true 1 = 0 := by decide
example : formAccepted 545 180 400 = true ∧ formAccepted 546 180 400 = false := by decide

example : (explain 10000 [capture]).conclusion = true := by decide

end Canteen.Tests.CcusRules
