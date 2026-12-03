import Canteen.ITA.S157.CorporateInstalments

/-!
# Tests: corporate instalments, 157(1) to (1.4), (2.1), 161(4.1)

Constructed examples.
-/

namespace Canteen.Tests.CorporateInstalments

open Canteen Canteen.ITA Canteen.ITA.CorporateInstalments

/-- Tax of $120,000 this year; $60,000 last year; $36,000 the year before. -/
def growing : Bases := ⟨12000000, 6000000, 3600000⟩

-- 157(1)(a): monthly: $10,000 on the estimate, $5,000 on the first base, or $3,000 twice then $5,400 ten times.
example : monthly growing .current = List.replicate 12 1000000 := by decide
example : monthly growing .firstBase = List.replicate 12 500000 := by decide
example : monthly growing .twoBases = List.replicate 2 300000 ++ List.replicate 10 540000 := by decide
-- 161(4.1): the least method (the first base, $60,000) is what interest is measured against, though the tax doubled.
example : leastMethod growing false = .firstBase ∧ (required growing false).sum = 6000000 := by decide

-- 157(1.1): a small-CCPC pays quarterly: $15,000 four times, or $9,000 then $17,000 three times.
example : quarterly growing .firstBase = List.replicate 4 1500000 ∧ quarterly growing .twoBases = [900000, 1700000, 1700000, 1700000] := by decide
-- 157(1.2): $300,000 of taxable income, $4 million of capital, claiming the deduction, compliant: a small-CCPC; with $700,000
-- of income in both years: not.
example : ({ ccpc := true, taxableIncome := 30000000, priorTaxableIncome := 70000000, taxableCapital := 400000000, priorTaxableCapital := 400000000, smallBusinessDeduction := true, compliant := true } : SmallCcpc).qualifies = true := by
  decide
example : ({ ccpc := true, taxableIncome := 70000000, priorTaxableIncome := 70000000, taxableCapital := 400000000, priorTaxableCapital := 400000000, smallBusinessDeduction := true, compliant := true } : SmallCcpc).qualifies = false := by
  decide

-- A falling year: $30,000 of tax against a $60,000 base: the current method, $2,500 a month, is required.
example : leastMethod ⟨3000000, 6000000, 3600000⟩ false = .current ∧ required ⟨3000000, 6000000, 3600000⟩ false = List.replicate 12 250000 := by decide

-- 157(2.1): $2,500 of tax: no instalments.
example : schedule ⟨250000, 6000000, 3600000⟩ false .firstBase = [] := by decide

-- Shortfalls: $5,000 due each month, nothing paid in the first, $10,000 in the second: $5,000 short, then caught up.
example : shortfalls [500000, 500000, 500000] [0, 1000000, 500000] 0 = [500000, 0, 0] := by decide

-- 248(1) "balance-due day": a CCPC that claimed the deduction with $400,000 of taxable income: three months; otherwise two.
example : balanceDueMonths true 40000000 50000000 = 3 ∧ balanceDueMonths true 60000000 50000000 = 2 ∧ balanceDueMonths false 0 50000000 = 2 := by
  decide

end Canteen.Tests.CorporateInstalments
