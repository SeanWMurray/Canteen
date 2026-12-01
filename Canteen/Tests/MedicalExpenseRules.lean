import Canteen.ITA.S118_2.MedicalExpenseRules

/-!
# Tests: attendant care, travel and reimbursements (118.2(2)(b.1), (g), (h), (3), (4))

Constructed examples.
-/

namespace Canteen.Tests.MedicalExpenseRules

open Canteen Canteen.ITA Canteen.ITA.MedicalExpenseRules

-- (b.1): $14,000 of attendant care for a parent eligible for the disability credit: $10,000; in the year of death, all.
example : attendantCare 1400000 = 1000000 ∧ attendantCare 1400000 true = 1400000 := by decide
-- (g), (h): a 300 km trip to a specialist not available locally: $400 of bus fares and $350 of hotel and meals.
example : ({ km := 300, conditions := true, transport := 40000, other := 35000 } : Trip).expense = 75000 := by decide
-- 60 km: the fares, but not the hotel (under 80 km).
example : ({ km := 60, conditions := true, transport := 4000, other := 35000 } : Trip).expense = 4000 := by decide
-- Equivalent services at home: nothing.
example : ({ km := 300, conditions := false, transport := 40000 } : Trip).expense = 0 := by decide
-- (3)(b): $2,000 of dental work, $1,600 reimbursable by the employer's plan: $400 counts.
example : net 200000 160000 0 = 40000 := by decide
-- A reimbursement included in income does not reduce it.
example : net 200000 160000 160000 = 200000 := by decide
-- (3)(a): $500 of medical costs the employer paid and included in income count.
example : withEmployerPaid 100000 50000 = 150000 := by decide

end Canteen.Tests.MedicalExpenseRules
