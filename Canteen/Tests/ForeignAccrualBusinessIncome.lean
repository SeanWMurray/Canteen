import Canteen.ITA.S93_4.ForeignAccrualBusinessIncome

/-!
# Tests: 93.4

Constructed examples.
-/

namespace Canteen.Tests.ForeignAccrualBusinessIncome

open Canteen Canteen.ITA Canteen.ITA.ForeignAccrualBusinessIncome

-- (1): a CCPC's US affiliate earns $800,000 of services income recharacterized by 95(2)(b) (not aggregate investment
-- income for a CCPC), $200,000 of interest, $100,000 of royalties paid by its Canadian parent (deductible), and loses
-- $50,000 on another services contract: FABI $750,000; $650,000 after a $100,000 loss designation.
def components : List Component :=
  [⟨800000_00, false, false, false⟩, ⟨200000_00, false, true, false⟩, ⟨100000_00, false, false, true⟩, ⟨50000_00, true, false, false⟩]
example : fabi components 0 = 750000_00 := by decide
example : fabi components 100000_00 = 650000_00 := by decide

-- (2): $1,000,000 included, $800,000 of it FABI with $200,000 of foreign tax, the rest with $50,000: elected, $800,000
-- (at 4) plus $95,000 (at 1.9); not elected, $475,000.
def inclusion : Inclusion := { total := 1000000_00, fabiPart := 800000_00, fabiTax := 200000_00, otherTax := 50000_00 }
example : fabiDeduction inclusion = 800000_00 ∧ excessDeduction inclusion = 95000_00 := by decide
example : deduction true inclusion = 895000_00 ∧ deduction false inclusion = 475000_00 := by decide

-- (3): a $600,000 taxable surplus dividend of a $1,000,000 whole dividend, FABI surplus $900,000: $540,000 is a FABI
-- surplus dividend, fully sheltered by $180,000 of underlying FABI surplus tax at 4; the other $60,000 gets $9,000 at
-- 1.9 on $10,000 of tax. Without the election: $171,000.
def dividend : SurplusDividend := { taxableSurplusPart := 600000_00, whole := 1000000_00, fabiSurplus := 900000_00, fabiSurplusTax := 180000_00, otherTax := 10000_00 }
example : fabiSurplusDividend dividend = 540000_00 := by decide
example : dividendDeduction true dividend = 549000_00 ∧ dividendDeduction false dividend = 171000_00 := by decide

-- (4), (5): a 2023 year elected in 2027 by the due date for the first year beginning after 2025: timely; a 2026 year
-- elected late: not.
example : timely ⟨2023, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2024, 6, 30⟩ ⟨2027, 6, 30⟩ = true := by decide
example : timely ⟨2026, 1, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = false := by decide

-- (6): tax-free surplus: $540,000 (the lesser of $180,000 × 3 and $900,000) plus $9,000.
example : taxFreeSurplus 180000_00 900000_00 10000_00 100000_00 19 = 549000_00 := by decide

example : (explain inclusion).conclusion = true := by decide

end Canteen.Tests.ForeignAccrualBusinessIncome
