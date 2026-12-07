import Canteen.ITA.S20_01.PlanDeductions

/-!
# Tests: 20.01, 32.1

Constructed examples.
-/

namespace Canteen.Tests.PlanDeductions

open Canteen Canteen.ITA Canteen.ITA.PlanDeductions

-- 20.01(1)(a): a consultant with $90,000 of business income out of $120,000: eligible; $40,000 of $100,000: not;
-- $5,000 of $14,000: eligible ($10,000 more at most).
example : eligibleIn 90000_00 120000_00 = true ∧ eligibleIn 40000_00 100000_00 = false ∧ eligibleIn 5000_00 14000_00 = true := by decide
example : Insurer.qualifies .planAdministrator = true ∧ Insurer.qualifies .other = false := by decide

-- (2)(c): no employees, the owner, spouse and two children for the year, $6,000 of premiums: limited to $4,500.
def family : Period := { days := 365, premium := 6000_00, adults := 2, minors := 2 }
example : family.limit = 4500_00 ∧ phspDeduction true .insurerOrTrustCompany false [family] = 4500_00 := by decide
-- 182 days: $2,243.83.
example : ({ family with days := 182, premium := 3000_00 } : Period).limit = 2243_83 := by decide

-- (2)(b): three arm's length full-time staff covered at $2,000 each (the owner pays all of it), the owner's identical
-- coverage costing $2,400: the owner's $6,000 family plan is limited to $2,400.
def staff : Employee := { identicalCost := 2400_00 }
def withStaff : Period := { family with employees := [staff, staff, staff] }
example : withStaff.halfTest = true ∧ withStaff.limit = 2400_00 := by decide
-- The owner pays only 80% of the staff's coverage: $1,920.
example : ({ family with employees := [{ staff with paidBp := 8000 }, staff, staff] } : Period).limit = 1920_00 := by decide

-- (2)(d): one arm's length employee and two covered non-arm's length (the owner's children): the half test fails, so
-- the lesser of $4,500 and $2,400.
def mixed : Period := { family with employees := [staff, { staff with armsLength := false }, { staff with armsLength := false }] }
example : mixed.halfTest = false ∧ mixed.limit = 2400_00 := by decide
-- Already claimed as a medical expense: nothing.
example : phspDeduction true .insurerOrTrustCompany true [family] = 0 := by decide

-- 32.1(2), (3): an employee benefit plan paying $50,000 to employees and $10,000 to an heir, with $8,000 of income:
-- $52,000 allocated to the employer; (1)(a): it deducts $52,000 of its $70,000 of contributions.
example : custodianAllocation 50000_00 10000_00 8000_00 = 52000_00 := by decide
example : allocatedDeduction 52000_00 70000_00 0 0 = 52000_00 := by decide
-- An annuity payment of $10,000, $7,000 of it capital: $3,000 of income.
example : planIncome [(10000_00, 7000_00)] = 3000_00 := by decide
-- (1)(b): the plan wound up: the remaining $18,000; not yet: nothing.
example : terminalDeduction true 70000_00 0 52000_00 0 = 18000_00 ∧ terminalDeduction false 70000_00 0 52000_00 0 = 0 := by decide

example : (explain true .insurerOrTrustCompany [family]).conclusion = true := by decide

end Canteen.Tests.PlanDeductions
