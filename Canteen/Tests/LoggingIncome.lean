import Canteen.ITA.S127.LoggingIncome

/-!
# Tests: income from logging operations in a province (Regulation 700)

Constructed examples.
-/

namespace Canteen.Tests.LoggingIncome

open Canteen Canteen.ITA Canteen.ITA.LoggingIncome

-- A BC integrated forest company: $2,000,000 from logs sold to other mills, $500,000 from selling cutting rights, and
-- logs exported from Canada worth $1,000,000 (as BC values them) that cost $700,000 to cut and ship.
def bc : Province :=
  { name := "BC", logSales := 200000000, timberSales := 50000000, exportValue := 100000000,
    exportCosts := 70000000, quantity := 900 }
example : bc.direct = 280000000 := by decide

-- It also mills the rest: $20,000,000 income from all sources, $1,000,000 of it interest. Remaining: $16,200,000.
def mill : Taxpayer :=
  { provinces := [bc], processes := true, incomeAllSources := 2000000000,
    otherIncome := 100000000, scheduleIICost := 10000000000 }
example : mill.remaining = 1620000000 := by decide
-- 8% of its $100,000,000 Schedule II sawmill is $8,000,000, between 35% ($5,670,000) and 65% ($10,530,000) of that.
example : allowance mill.remaining mill.scheduleIICost = 800000000 := by decide
-- BC logging income: $2,800,000 + $16,200,000 - $8,000,000 = $11,000,000.
example : mill.loggingIncome bc = 1100000000 := by decide
-- A small sawmill ($10,000,000 cost): 8% is $800,000, below 35%, so the allowance is $5,670,000.
example : allowance 1620000000 1000000000 = 567000000 := by decide

-- It also cuts in Quebec (100 of 1,000 units): the processing income is split 90/10.
def qc : Province := { name := "QC", logSales := 0, quantity := 100 }
def both : Taxpayer := { mill with provinces := [bc, qc] }
example : both.processing = 820000000 := by decide
example : both.loggingIncome bc = 280000000 + 738000000 ∧ both.loggingIncome qc = 82000000 := by decide

-- The 127(1) credit: BC logging tax of $1,500,000 gives 2/3 = $1,000,000, under 6 2/3% of $11,000,000 ($733,333).
example : mill.credit [(bc, 150000000)] 5000000000 = 73333333 := by decide
-- Ontario has no recognized logging tax.
example : recognizedTax "ON" = false ∧ recognizedTax "QC" = true := by decide

#guard (explain mill bc).conclusion
