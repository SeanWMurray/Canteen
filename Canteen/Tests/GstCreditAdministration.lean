import Canteen.ITA.S122_5.GstCreditAdministration

/-!
# Tests: the GST credit's exclusions, notices, non-residents' income and bankruptcy

Constructed examples.
-/

namespace Canteen.Tests.GstCreditAdministration

open Canteen Canteen.ITA Canteen.ITA.GstCreditAdministration

-- Serving a 6-month sentence that covers July 1: excluded for July.
def jailed : Status := { prisonDays := 180 }
example : excluded jailed = true := by decide
-- A 30-day sentence: not excluded.
def shortTerm : Status := { prisonDays := 30 }
example : excluded shortTerm = false := by decide
-- Moved abroad in March: excluded from April.
def emigrant : Status := { nonResident := true }
example : excluded emigrant = true := by decide
example : (explain emigrant).conclusion = false := by decide
-- The non-resident spouse of a Canadian embassy employee, who lived in Canada before: not excluded.
def embassySpouse : Status := { nonResident := true, spouseDeemedResident := true, residentEarlier := true }
example : excluded embassySpouse = false := by decide
-- A child in foster care with a Children's Special Allowance.
def foster : Status := { childrensSpecialAllowance := true }
example : excluded foster = true := by decide

-- Married in month 30 (June 2026, say): notify by the end of month 31.
example : mustNotify .relationStarts = true := by decide
example : notifyBy 30 = 31 := by decide
example : mustNotify (.dependantEnds false) = true := by decide

-- A non-resident with $8,000 of Canadian income and $40,000 worldwide.
example : incomeForCredit false 800000 4000000 = 4000000 := by decide

-- Bankrupt in August with $25,000 earned before and $15,000 after.
example : bankruptcyYearIncome 2500000 1500000 = 4000000 := by decide
