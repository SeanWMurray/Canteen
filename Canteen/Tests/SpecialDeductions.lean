import Canteen.ITA.S8.SpecialDeductions

/-!
# Tests: clergy residences, legal costs, repaid salary, musicians and artists (8(1)(b), (c), (n), (p), (q))

Constructed examples.
-/

namespace Canteen.Tests.SpecialDeductions

open Canteen Canteen.ITA Canteen.ITA.SpecialDeductions

-- Reverend Ade ministers to a congregation all year for $48,000 and rents an apartment for $18,000 with utilities: the
-- greater of $10,000 and $16,000 is $16,000.
def ade : Clergy := { qualifies := true, remuneration := 4800000, months := 12, home := .own 1800000 }
example : clergyDeduction ade = 1600000 := by decide

-- At $24,000 of pay, the $10,000 ten-month floor applies.
def adeLow : Clergy := { ade with remuneration := 2400000 }
example : clergyDeduction adeLow = 1000000 := by decide

-- Living in the parish rectory, with a $14,000 housing benefit included in income: all of it.
def rectory : Clergy := { qualifies := true, remuneration := 4800000, months := 12, home := .provided 1400000 }
example : clergyDeduction rectory = 1400000 := by decide

-- A church musician who is not a minister: nothing.
def organist : Clergy := { ade with qualifies := false }
example : clergyDeduction organist = 0 := by decide

-- A teacher repays $9,000 of $12,000 of salary received during a leave she did not complete: all $9,000; a later
-- $5,000 is limited to the $3,000 left.
example : repaymentDeduction 900000 1200000 0 = 900000 := by decide
example : repaymentDeduction 500000 1200000 900000 = 300000 := by decide

-- An orchestra violinist spends $1,800 on upkeep and insurance and has $2,500 of capital cost allowance; $40,000 of pay.
example : instrumentDeduction true 180000 250000 4000000 = 430000 := by decide

-- An employed illustrator with $3,500 of art income and $1,200 of expenses deducts 20%, $700.
example : artistDeduction 350000 120000 0 = 70000 := by decide
-- With $20,000 of art income the limit is $1,000.
example : artistDeduction 2000000 120000 0 = 100000 := by decide

example : (explain ade).conclusion = true := by decide
