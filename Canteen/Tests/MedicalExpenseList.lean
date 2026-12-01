import Canteen.ITA.S118_2.MedicalExpenseList

/-!
# Tests: the list of medical expenses (118.2(2))

A family's medical expenses for a year, one or more under each special amount rule. Constructed examples.
-/

namespace Canteen.Tests.MedicalExpenseList

open Canteen Canteen.ITA Canteen.ITA.MedicalExpenseList

def dentist : Expense := { description := "Dental work", kind := .practitioner, paid := 120000 }
def glasses : Expense := { description := "Prescription glasses", kind := .vision, paid := 45000 }
def unprescribed : Expense := { glasses with description := "Reading glasses off the shelf", conditions := .fact false }

-- (a), (j): the amounts paid.
example : dentist.amount = 120000 := by decide
example : glasses.amount = 45000 := by decide
-- (j) without a prescription: nothing.
example : unprescribed.amount = 0 := by decide

-- (l.5): a $3,000 move to an accessible home: $2,000 at most; $1,500 if a sibling claims $500 of it.
def move : Expense := { description := "Move to an accessible home", kind := .moving 0, paid := 300000 }
example : move.amount = 200000 := by decide
example : { move with kind := .moving 50000 }.amount = 150000 := by decide

-- (l.7): a $40,000 van, $10,000 of the adaptation claimed under (m): 20% of $30,000 = $6,000, capped at $5,000.
def van : Expense := { description := "Wheelchair van", kind := .van 1000000, paid := 4000000 }
example : van.amount = 500000 := by decide
-- A $20,000 van: 20% = $4,000.
example : { van with kind := .van 0, paid := 2000000 }.amount = 400000 := by decide

-- (m): a device prescribed up to $1,000: $1,500 paid, $1,000 counts.
example : ({ description := "Prescribed device", kind := .prescribedDevice (some 100000), paid := 150000 } : Expense).amount = 100000 := by decide
-- (q): $2,400 of premiums, $600 deducted under 20.01(1): $1,800.
example : ({ description := "Health plan premiums", kind := .privateHealthPlan 60000, paid := 240000 } : Expense).amount = 180000 := by decide
-- (r): $1,000 of gluten-free bread against $400 of ordinary bread: $600.
example : ({ description := "Gluten-free food", kind := .glutenFree 40000, paid := 100000 } : Expense).amount = 60000 := by decide

-- (b.1): $14,000 of attendant care: $10,000 counts, $14,000 in full in the year of death.
def care : Expense := { description := "Part-time attendant", kind := .attendantCare, paid := 1400000 }
example : total [care] = 1000000 := by decide
example : total [care] (deathYear := true) = 1400000 := by decide
-- With the dentist and glasses: $10,000 + $1,200 + $450.
example : total [care, dentist, glasses, unprescribed] = 1165000 := by decide
-- Two attendants, $6,000 each: $10,000 together.
example : total [{ care with paid := 600000 }, { care with paid := 600000 }] = 1000000 := by decide

-- 118.3(1)(c): a full-time attendant under (c) rules out the disability credit; attendant care under (b.1) does not.
example : excludesDisabilityCredit [{ care with kind := .fullTimeAttendantHome }] = true := by decide
example : excludesDisabilityCredit [care] = false := by decide

-- A judgment call on whether renovations were reasonable is carried through.
def ramp : Expense := { description := "Wheelchair ramp", kind := .renovation, paid := 800000, conditions := .judged "J-MED-RENO" true }
example : (explain [ramp]).reliesOn = ["J-MED-RENO"] := by decide
example : (explain [ramp]).conclusion = true := by decide
example : (explain [ramp]).steps.length = 2 := by decide

end Canteen.Tests.MedicalExpenseList
