import Canteen.ITA.S185.ShareholderLiability

/-!
# Tests: 183.2, 185, 185.2, 187, 191.4

Constructed examples.
-/

set_option maxRecDepth 4000

namespace Canteen.Tests.ShareholderLiability

open Canteen Canteen.ITA Canteen.ITA.ShareholderLiability

-- 185(4): a $500,000 capital dividend, $200,000 of it excessive: $120,000 of Part III tax. A shareholder who received
-- $300,000 is jointly liable for $72,000.
example : liability .partIII 120000_00 300000_00 500000_00 = 72000_00 := by decide
-- 185(6)(b): the corporation pays $50,000 while owing $120,000 of Part III tax and $150,000 in all: (170,000 − 150,000)
-- × 3/5 = $12,000 off the shareholder's liability, leaving $60,000.
example : dischargedByCorporation 120000_00 50000_00 150000_00 300000_00 500000_00 = 12000_00 := by decide
example : remaining 72000_00 0 12000_00 = 60000_00 := by decide
-- A payment that only covers the corporation's other debts discharges nothing.
example : dischargedByCorporation 120000_00 20000_00 150000_00 300000_00 500000_00 = 0 := by decide
-- (a): the shareholder's own $10,000 payment.
example : remaining 72000_00 10000_00 12000_00 = 50000_00 := by decide

-- 185.2(3): a CCPC's $20,000 of Part III.1 tax on $200,000 of designated dividends: its controlling shareholder who got
-- $50,000 owes $5,000; an arm's length shareholder: nothing.
example : liability (.partIII1 true true) 20000_00 50000_00 200000_00 = 5000_00 := by decide
example : liability (.partIII1 true false) 20000_00 50000_00 200000_00 = 0 := by decide

-- Returns: a resident CCPC paying a taxable dividend files Part III.1; a capital gains dividend only: not; a holding
-- company liable to Part IV files by its Part I due date; Part VI.1 nil because of 191.3: still files.
example : returnDue (.iii1 true false) ⟨2026, 6, 30⟩ = some ⟨2026, 6, 30⟩ := by decide
example : (Part.iii1 true true).returnRequired = false ∧ (Part.vi1 false true).returnRequired = true := by decide
example : (Part.iv true).returnRequired = true ∧ (Part.iv1 false).returnRequired = false := by decide
-- 185(2): interest from an election on 2026-01-15 to payment on 2026-03-16: 60 days.
example : interestDays ⟨2026, 1, 15⟩ ⟨2026, 3, 16⟩ = 60 := by decide
-- 185(5): the shareholder can be assessed once the 184(3) election period has passed.
example : mayAssessShareholder ⟨2026, 8, 31⟩ ⟨2026, 9, 1⟩ = true := by decide

example : (explain .partIII 120000_00 300000_00 500000_00).conclusion = true := by decide

end Canteen.Tests.ShareholderLiability
