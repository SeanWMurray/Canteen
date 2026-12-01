import Canteen.ITA.S127_5.MinimumTax

/-!
# Tests: child care expenses (63)

Constructed examples.
-/

namespace Canteen.Tests.ChildCare

open Canteen Canteen.ITA Canteen.ITA.ChildCare

def kids : List Child := [{ age := 3 }, { age := 9 }]

-- $8,000 (under 7) + $5,000: $13,000, all of the $15,000 paid that it covers.
example : annualTotal { paid := 1500000, children := kids, earnedIncome := 6000000 } = 1300000 := by decide
example : deduction { paid := 1500000, children := kids, earnedIncome := 6000000 } = 1300000 := by decide
-- Two-thirds of $15,000 of earned income caps it at $10,000.
example : deduction { paid := 1500000, children := kids, earnedIncome := 1500000 } = 1000000 := by decide
-- A child eligible for the disability credit: $11,000.
example : annualTotal { paid := 0, children := [{ age := 12, disability := true }], earnedIncome := 0 } = 1100000 := by decide
-- At 17, only if dependent and infirm.
example : annualTotal { paid := 0, children := [{ age := 17 }], earnedIncome := 0 } = 0 ∧
    annualTotal { paid := 0, children := [{ age := 17, infirmDependant := true }], earnedIncome := 0 } = 500000 := by decide
-- The higher-income spouse, while the other was a full-time student for 10 weeks: 1/40 of $13,000 a week, $3,250.
example : deduction { paid := 1500000, children := kids, earnedIncome := 9000000, higherIncome := true, weeks := 10 } = 325000 := by decide

/-! ## In the individual's year -/

/-! ## 63(2.2), (2.3), and "child care expense" -/

-- A single parent at university, earning $6,000, with $10,000 of child care for children of 3 and 9: $4,000 under
-- 63(1), and the other $6,000 under 63(2.2) (the least of $6,000, $13,333, $9,750, $9,000 and, with no supporting
-- person, (e) not limiting).
def single : Facts := { paid := 1000000, children := kids, earnedIncome := 600000, student := true, supportingPerson := false, income := 2000000, studentWeeks := 30 }
example : deduction single = 400000 ∧ studentDeduction single = 600000 ∧ total single = 1000000 := by decide
-- Not a student: only the $4,000.
example : total { single with student := false } = 400000 := by decide
-- Both parents students for 10 weeks; the higher-income one earned $3,000: $2,000 under 63(1), and under (2.3)(e) the
-- $3,250 of 63(2)(b) less $2,000: $1,250 more.
def couple : Facts := { paid := 1000000, children := kids, earnedIncome := 300000, higherIncome := true, weeks := 10, student := true, income := 3000000, studentWeeks := 10 }
example : deduction couple = 200000 ∧ studentDeduction couple = 125000 ∧ total couple = 325000 := by decide
-- The lower-income parent cannot use 63(2.2).
example : studentDeduction { couple with higherIncome := false } = 0 := by decide
-- (c): two weeks of camp at $800 for the 9-year-old: only $125 a week counts, $250.
def camp : Expense := { description := "two weeks of camp", amount := 80000, child := { age := 9 }, campWeeks := some 2 }
example : camp.qualifying = 25000 := by decide
-- (d): music lessons (education) are not child care expenses.
example : ({ camp with description := "music lessons", campWeeks := none, qualifies := false } : Expense).qualifying = 0 := by decide
-- Expenses listed add to what was paid.
example : paidTotal { single with paid := 0, expenses := [camp, { camp with campWeeks := none }] } = 105000 := by decide

def lower : IndividualYear.Facts :=
  { taxationYear := 2025, employmentAndBusiness := 5000000, claimsPersonal := true,
    childCare := some { paid := 1500000, children := kids, earnedIncome := 0 }, supportingPersonIncome := some 9000000 }
def higher : IndividualYear.Facts :=
  { lower with employmentAndBusiness := 9000000, supportingPersonIncome := some 5000000 }

-- The lower-income spouse deducts $13,000; earned income is the year's employment income.
example : IndividualYear.childCareDeduction lower = 1300000 ∧ IndividualYear.income lower = 2 * 3700000 := by decide
-- The higher-income spouse, with the other at home, deducts nothing (63(2)).
example : IndividualYear.childCareDeduction higher = 0 := by decide
-- The minimum tax allows it too.
example : MinimumTax.adjustedTaxableIncome lower = 2 * 3700000 := by decide

end Canteen.Tests.ChildCare
