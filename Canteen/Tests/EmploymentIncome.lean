import Canteen.ITA.S5.EmploymentIncome

/-!
# Tests: income and loss from an office or employment (5, 6(3), (3.1))

Constructed examples.
-/

namespace Canteen.Tests.EmploymentIncome

open Canteen Canteen.ITA Canteen.ITA.EmploymentIncome

-- Nora joins a firm for $90,000 of salary and $2,000 of tips, with a $15,000 signing bonus paid under the offer letter
-- before she starts and a $5,000 non-compete payment on leaving: all employment income.
def signing : Receipt := { amount := 1500000, during := false, underAgreement := true }
def nonCompete : Receipt := { amount := 500000, during := false, underAgreement := true }
def nora : Year := { remuneration := 9200000, receipts := [signing, nonCompete] }
example : income nora = 11200000 := by decide

-- A $3,000 payment from her employer for a painting she sold it, shown not to be for her services: not remuneration.
def painting : Receipt := { amount := 300000, during := true, notForEmployment := true }
def noraArt : Year := { remuneration := 9200000, receipts := [painting] }
example : income noraArt = 9200000 := by decide

-- A $40,000 covenant payment agreed four years ago and still unpaid at year end is income now.
def oldCovenant : Year := { remuneration := 0, covenants := [{ receivable := 4000000, monthsAgreed := 48 }] }
example : income oldCovenant = 4000000 := by decide
-- Agreed two years ago: not yet.
def newCovenant : Year := { remuneration := 0, covenants := [{ receivable := 4000000, monthsAgreed := 24 }] }
example : income newCovenant = 0 := by decide

-- A commissioned salesperson with $8,000 of pay and $11,000 of section 8 deductions has a $3,000 employment loss.
def slow : Year := { remuneration := 800000, deductions := 1100000 }
example : loss slow = 300000 ∧ income slow = 0 := by decide

example : (explain nora).conclusion = true := by decide
