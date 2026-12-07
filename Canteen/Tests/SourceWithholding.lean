import Canteen.ITA.S153.SourceWithholding

/-!
# Tests: 153

Constructed examples.
-/

namespace Canteen.Tests.SourceWithholding

open Canteen Canteen.ITA Canteen.ITA.SourceWithholding

-- 153(1): salary: withheld; a US actor's fee under 212(5.1): not; a certified UK employer's engineer on a 20-day
-- visit: not; a non-resident's consulting fees: withheld unless waived.
example : Facts.withholds { payment := .remuneration } = true := by decide
example : Facts.withholds { payment := .remuneration, qualifyingNonResidents := true } = false := by decide
example : Facts.withholds { payment := .servicesFee } = true ∧ Facts.withholds { payment := .servicesFee, waived := true } = false := by decide

-- (1.01): a $100,000 option benefit with a $50,000 110(1)(d) deduction: $50,000 withheld on as a bonus.
example : optionBonus 100000_00 50000_00 0 0 = 50000_00 := by decide
-- A CCPC option benefit deferred under 7(1.1): nothing.
example : optionBonus 100000_00 0 100000_00 0 = 0 := by decide

-- (1.1), (1.2): $2,000 prescribed, reduced to $1,200 for hardship; or $2,000 plus $300 elected.
example : withheld 2000_00 (some 1200_00) 0 = 1200_00 ∧ withheld 2000_00 none 300_00 = 2300_00 := by decide
-- (1.4): a large remitter paying directly two days before the due date: treated as through a bank.
example : throughInstitution false 13 15 = true ∧ throughInstitution false 15 15 = false := by decide

-- (3.1): a $5,000 payroll error with $1,500 withheld, elected in time: the employee repays $3,500.
example : overpaymentRepayable 5000_00 1500_00 true false = 3500_00 ∧ overpaymentRepayable 5000_00 1500_00 true true = 5000_00 := by decide

-- (4): a nominee holding $30,000 of dividends, $10,000 of interest and $40,000 of proceeds ($4,000 of costs) for an
-- unknown owner: $10,000 + $5,000 + $18,000.
example : unknownOwner 30000_00 10000_00 40000_00 4000_00 = 33000_00 := by decide

-- (6): a German engineer, treaty-exempt, working 30 days: qualifying; 60 days worked and 100 present: not.
example : qualifyingEmployee true true 30 30 = true ∧ qualifyingEmployee true true 60 100 = false := by decide
-- A certified treaty-resident employer: qualifying; a partnership 95% treaty-resident: qualifying; 80%: not.
example : qualifyingEmployer true none true = true := by decide
example : qualifyingEmployer false (some (95_00, 100_00)) true = true ∧ qualifyingEmployer false (some (80_00, 100_00)) true = false := by decide

example : (explain { payment := .remuneration }).conclusion = true := by decide

end Canteen.Tests.SourceWithholding
