import Canteen.ITA.S18.ThinCapAttribution

/-!
# Tests: 18(5.2) to (5.4), (10) and (11)

Constructed examples.
-/

namespace Canteen.Tests.ThinCapAttribution

open Canteen Canteen.ITA Canteen.ITA.ThinCapAttribution

-- (5.2): a US company's Canadian branch owes its own head office: a debt to a specified shareholder.
example : specified true false = true := by decide

-- (5.3)(a): a $1,000,000 building used 60% in the Canadian business: $600,000.
def building : Property := { cost := 1000000_00, businessUse := 60, totalUse := 100 }
example : building.businessCost = 600000_00 := by decide
-- (5.3)(b): a partnership's $2,000,000 plant, a member allocated $300,000 of its $1,200,000 of debts: $500,000.
example : partnershipShare 2000000_00 300000_00 1200000_00 = 500000_00 := by decide
-- The equity amount: 40% of ($600,000 + $500,000 − $100,000 of debts) = $400,000.
example : equityAmount [building, { cost := 500000_00, businessUse := 1, totalUse := 1 }] 100000_00 = 400000_00 := by
  decide

-- (5.4): $90,000 of interest to a non-resident, $30,000 denied by (4), none under 12(1)(l.1): at most $30,000.
example : designable 90000_00 0 30000_00 = 30000_00 ∧ designate 50000_00 90000_00 0 30000_00 = 30000_00 := by decide

-- (10)(a): a contribution for an employee working in Germany, not for Canadian services: deductible.
-- Non-resident employee, employed abroad, not for Canadian services, Canadian custodian.
def abroad : Contribution := ⟨true, true, false, false, 0, false⟩
example : abroad.deductible = true := by decide
-- (10)(c): a newcomer resident 14 of the last 72 months, joined promptly, offshore custodian: deductible; resident 61
-- months: not.
-- Resident employee, Canadian services, non-resident custodian, 14 months, joined promptly.
def newcomer : Contribution := ⟨false, false, true, true, 14, true⟩
example : newcomer.deductible = true ∧ { newcomer with monthsResident := 61 }.deductible = false := by decide
-- A Canadian custodian for a resident employee: not.
example : { newcomer with custodianNonResident := false }.deductible = false := by decide

-- (11): money borrowed for a TFSA or RRSP: no interest; for a 20(1)(q) pension contribution or the business: yes.
example : interestAllowed .rrsp = false ∧ interestAllowed (.pension true) = true ∧ interestAllowed .business = true := by
  decide

example : (explain abroad).conclusion = true := by decide

end Canteen.Tests.ThinCapAttribution
