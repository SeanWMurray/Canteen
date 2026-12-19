import Canteen.ITA.S114.PartYearResidents

/-!
# Tests: part-year residents and non-residents (114, 118.91, 118.94)

Constructed examples.
-/

namespace Canteen.Tests.PartYearResidents

open Canteen Canteen.ITA Canteen.ITA.PartYearResidents

-- Lucia moves to Canada on April 1 and earns $60,000 here; before arriving she earned $20,000 in Spain and sold
-- Calgary land (taxable Canadian property) at a $10,000 taxable gain. The Spanish salary is left out; the land gain is
-- in. A $2,000 stock option deduction on her Canadian options applies to the resident part.
def lucia : Year := { residentIncome := 6000000, canadianIncome := 1000000, residentDeductions := 200000 }
example : taxableIncome lucia = 6800000 := by decide

-- A northern miner who leaves Canada on September 30 with only Canadian income in the non-resident part can claim
-- deductions applicable to that part too.
def miner : Year :=
  { residentIncome := 5000000, canadianIncome := 1500000, residentDeductions := 100000, nonResidentDeductions := 50000,
    substantiallyAll := true }
example : taxableIncome miner = 6350000 := by decide

-- A basic personal amount of $16,129, with Lucia resident 275 of 365 days: $12,152.
def basic : Credit := { kind := .personal, periodAmount := 1612900, fullYearAmount := 1612900 }
example : partYearCredit basic 275 365 = 1215198 := by decide

-- Her medical expenses in the resident period give their full credit base, never more than a full-year resident.
def medical : Credit := { kind := .periodSpecific, periodAmount := 180000, fullYearAmount := 250000 }
example : partYearCredit medical 275 365 = 180000 := by decide

-- A US resident commuting to work in Windsor, with 95% of income from that job: all credits. With half: none of the
-- restricted ones, though the CPP and EI credits (not restricted) remain.
example : nonResidentCredit basic true = 1612900 := by decide
example : nonResidentCredit basic false = 0 := by decide
def cpp : Credit := { kind := .periodSpecific, periodAmount := 60000, fullYearAmount := 60000, restricted := false }
example : nonResidentCredit cpp false = 60000 := by decide

example : (explain lucia).conclusion = true := by decide
