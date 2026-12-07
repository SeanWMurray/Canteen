import Canteen.ITA.S9.BusinessIncome

/-!
# Tests: 9, 11, 13(5.5), (12), (18.1), 18(9.02)

Constructed examples.
-/

namespace Canteen.Tests.BusinessIncome

open Canteen Canteen.ITA Canteen.ITA.BusinessIncome

-- 9(1): a bakery with $400,000 of sales and $320,000 of expenses: $80,000 of income; (2): $450,000 of expenses: a
-- $50,000 loss.
example : profit .business [⟨400000_00, true, false⟩, ⟨320000_00, false, false⟩] = (80000_00, 0) := by decide
example : profit .business [⟨400000_00, true, false⟩, ⟨450000_00, false, false⟩] = (0, 50000_00) := by decide
-- (3): a rental building earning $30,000 net and sold at a $100,000 gain: the gain is not property income.
example : profit .property [⟨50000_00, true, false⟩, ⟨20000_00, false, false⟩, ⟨100000_00, true, true⟩] = (30000_00, 0) := by decide
-- A dealer's gain on inventory land is business income.
example : profit .business [⟨100000_00, true, true⟩] = (100000_00, 0) := by decide

-- 11(1): a sole proprietor with a January 31 year-end: the period ending January 31, 2025 is 2025 income; the
-- following one ending January 31, 2026 is 2026's; plus 34.1 additional income.
def periods : List FiscalPeriod := [⟨2024, 60000_00⟩, ⟨2025, 72000_00⟩, ⟨2026, 80000_00⟩]
example : proprietorIncome periods 2025 = 72000_00 ∧ proprietorIncome periods 2025 5000_00 = 77000_00 := by decide

-- 13(12): a 20(1)(cc) amount deducted in 2024 for equipment acquired in 2025: capital cost allowance in 2025.
example : deemedCcaYear 2024 2025 = 2025 ∧ deemedCcaYear 2026 2025 = 2026 := by decide
-- 13(5.5): a lease cancellation payment: not for the use of the property.
example : forUseOfProperty true true = false := by decide
-- 13(18.1): the Technical Guide decides an engineering question.
example : meetsCriteria true false true = false := by decide
-- 18(9.02): commissions paid in 2025 for a policy issued in 2026: 2026 services.
example : servicesYear 2025 (some 2026) = 2026 := by decide

example : (explain .business [⟨400000_00, true, false⟩, ⟨320000_00, false, false⟩]).conclusion = true := by decide

end Canteen.Tests.BusinessIncome
