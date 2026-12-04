import Canteen.ITA.S18.HybridExtensions

/-!
# Tests: hybrid mismatch extensions, 18.4(8), (9), (14) to (21), and 113(2), (4) to (7)

Constructed examples.
-/

namespace Canteen.Tests.HybridExtensions

open Canteen Canteen.ITA Canteen.ITA.HybridExtensions

-- 18.4(8): the same $100,000 counted by two entities counts once.
example : counted [(1, 100000_00), (1, 100000_00), (2, 30000_00)] [] = 130000_00 := by decide

-- (9): a $500,000 notional interest deduction; the creditor's notional income of $40,000 is under 10%: the whole
-- $500,000 is a mismatch; $200,000 of income: $300,000.
example : notionalMismatch 500000_00 40000_00 = 500000_00 ∧ notionalMismatch 500000_00 200000_00 = 300000_00 := by decide

-- (14), (15): shares lent to a related non-resident, a $1,000,000 manufactured dividend, $800,000 of it reflecting the
-- dividends, a $1,000,000 mismatch: $800,000.
def substitute : Substitute :=
  { transfer := true, parties := true, reflecting := 800000_00, related := true, mismatch := 1000000_00,
    underlyingHybrid := true, nonResident := true }
def domestic : Substitute := { substitute with nonResident := false }
example : substitute.amount = 800000_00 ∧ domestic.amount = 0 := by decide

-- (17): 30% of the votes: specified, unless held only to safeguard a loan.
example : specifiedEntity 3000 1000 false = true ∧ specifiedEntity 3000 1000 true = false ∧
    specifiedEntity 2000 2000 false = false := by decide
-- (18): 50% of a partnership holding 40% of another: 20%.
example : throughTiers 10000 [5000, 4000] = 2000 := by decide
-- (19): a $90,000 payment to recipients with 2/3 and 1/3.
example : separatePayments 90000_00 [6667, 3333] = [60003_00, 29997_00] := by decide
-- (20): a series to avoid 113(5), the dividend deductible abroad: the $400,000 mismatch is removed.
example : antiAvoidance 400000_00 true true false = 400000_00 ∧ antiAvoidance 400000_00 false true true = 0 := by decide
-- (21), 113(7)
example : formRequired 0 0 1 = true ∧ formRequired 0 0 0 = false := by decide

-- 113(5): a $1,000,000 dividend, $600,000 deductible abroad: $400,000 remains a dividend.
example : nonDividend 1000000_00 600000_00 = 600000_00 ∧ dividendPart 1000000_00 600000_00 = 400000_00 := by decide
-- 113(6): $90,000 of withholding tax on it, relevant tax factor 4: the lesser of $600,000 and $360,000.
example : foreignTaxDeduction 600000_00 90000_00 40 = 360000_00 := by decide
-- $200,000 of withholding: capped at $600,000.
example : foreignTaxDeduction 600000_00 200000_00 40 = 600000_00 := by decide

-- 113(2): a $50,000 dividend, $10,000 deducted under 113(1); the 1975 cost $100,000 less $70,000 of earlier deductions:
-- $30,000.
example : deduction1975 50000_00 0 10000_00 100000_00 20000_00 10000_00 40000_00 = 30000_00 := by decide
-- 113(4): a $20,000 dividend in 1974, $5,000 under (1)(d): $15,000 from exempt surplus.
example : exemptFrom1972 20000_00 5000_00 = 15000_00 := by decide

example : (explain 1000000_00 600000_00 90000_00 40).conclusion = true := by decide

end Canteen.Tests.HybridExtensions
