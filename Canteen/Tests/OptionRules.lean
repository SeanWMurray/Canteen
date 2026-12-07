import Canteen.ITA.S7.OptionRules

/-!
# Tests: 7(1.11), (1.3) to (7), 110(0.1), (1)(e), (1.1) to (1.9), (2.1)

Constructed examples.
-/

namespace Canteen.Tests.OptionRules

open Canteen Canteen.ITA Canteen.ITA.OptionRules

set_option maxRecDepth 8000

-- 110(0.1): a listed company in a group with $750 million of revenue: specified; a CCPC: not; a stand-alone public
-- company with $400 million: not.
example : specifiedPerson false (some 750000000_00) 0 = true ∧ specifiedPerson true (some 750000000_00) 0 = false := by decide
example : specifiedPerson false none 400000000_00 = false := by decide
-- "vesting year" (b): four tranches over four years from July 1, 2025: 2026, 2027, 2028, 2029.
example : (List.range 4).map (fun k => proRataVestingYear ⟨2025, 7, 1⟩ ⟨2029, 7, 1⟩ 4 (k + 1)) = [2026, 2027, 2028, 2029] := by decide

-- 110(1.31): a $300,000 grant vesting in one year: $100,000 non-qualified (1,000 of 3,000 options).
example : nonQualifiedValue 300000_00 0 = 100000_00 ∧ nonQualifiedCount 3000 300000_00 0 = 1000 := by decide
-- Two $150,000 grants vesting in the same year: the first qualified, $100,000 of the second not; after $250,000
-- already vesting that year, a $100,000 grant is all non-qualified.
example : split [150000_00, 150000_00] 0 = [0, 100000_00] ∧ nonQualifiedValue 100000_00 250000_00 = 100000_00 := by decide
-- (1.3): only for employees of specified persons.
example : limitApplies true false false true = true ∧ limitApplies false false false true = false := by decide

-- (1.9): an agreement March 1, 2025, the employee notified March 25, the Minister by the filing-due date: notified.
example : notified ⟨2025, 3, 1⟩ ⟨2025, 3, 25⟩ ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = true := by decide
example : notified ⟨2025, 3, 1⟩ ⟨2025, 4, 5⟩ ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = false := by decide
-- 110(1)(e): a $50,000 benefit on non-qualified options: the employer deducts $50,000; not notified: nothing;
-- qualified options: the employee deducts $25,000 and the employer nothing.
example : ({ benefit := 50000_00, nonQualified := true } : EmployerClaim).deduction = 50000_00 := by decide
example : ({ benefit := 50000_00, nonQualified := true, notified := false } : EmployerClaim).deduction = 0 := by decide
example : employeeDeduction 50000_00 false true = 25000_00 ∧ employeeDeduction 50000_00 true true = 0 := by decide
-- (1.41): 1,200 exercised out of 1,000 qualified and 500 non-qualified: 1,000 and 200.
example : exerciseOrder 1000 500 1200 = (1000, 200) := by decide

-- (1.1), (1.2): an $80,000 cash-out with the election: the employer deducts only its $5,000 hedge payment, the employee
-- $40,000; without: $85,000 and nothing.
example : cashOutDeduction true false 80000_00 5000_00 = 5000_00 ∧ cashOutDeduction false false 80000_00 5000_00 = 85000_00 := by decide
example : cashOutEmployeeDeduction true false 80000_00 = 40000_00 ∧ cashOutEmployeeDeduction false false 80000_00 = 0 := by decide
-- (1.44): a specified person cashing out qualified options: automatic.
example : cashOutDeduction false true 80000_00 0 = 0 ∧ cashOutEmployeeDeduction false true 80000_00 = 40000_00 := by decide

-- (1.5)(b), (1.6): a $20 grant value after a 2-for-1 split: $10.
example : adjustedGrantValue 20_00 2 1 = 10_00 := by decide
-- (1.7), (1.8): options granted at $30, repriced to $12 when the shares are worth $12: a new grant.
example : repricedAsNewGrant 12_00 30_00 12_00 = true ∧ repricedAsNewGrant 12_00 30_00 15_00 = false := by decide
-- (2.1): $6,000 of $12,000 proceeds donated, a $10,000 (d.01) deduction otherwise: $5,000.
example : donatedDeduction 10000_00 6000_00 12000_00 = 5000_00 := by decide

-- 7(1.4): options at $20 on $30 shares exchanged in a takeover for options at $40 on $50 shares: rollover; at $35:
-- not.
example : optionExchangeRollover 50_00 40_00 30_00 20_00 true = true := by decide
example : optionExchangeRollover 50_00 35_00 30_00 20_00 true = false := by decide
-- (1.5): option shares exchanged on an amalgamation for shares of equal value: rollover.
example : shareExchangeRollover true 100000_00 100000_00 = true ∧ shareExchangeRollover false 100000_00 100000_00 = false := by decide
-- (1.11): a corporation with 60% of a mutual fund trust's votes.
example : mftNonArmsLength false 6000 = true ∧ mftNonArmsLength false 4000 = false := by decide
-- (1.3): ordinary shares go first, then option lots by agreement date.
example : dispositionOrder [.option 100, .ordinary, .option 50] = [.ordinary, .option 50, .option 100] := by decide
-- (1.31): sold 20 days after exercise and identified: the option shares are the ones sold.
example : identified ⟨2025, 5, 1⟩ ⟨2025, 5, 21⟩ false true false = true := by decide
example : identified ⟨2025, 5, 1⟩ ⟨2025, 6, 15⟩ false true false = false := by decide
-- (1.7): a $10,000 payment for underwater options cancelled, $2,000 paid for them, $500 received earlier: $8,500.
example : cancellationBenefit 10000_00 2000_00 500_00 = 8500_00 := by decide
-- (3), (5): a shareholder's option given as a shareholder: section 7 does not apply; the employer's income is unchanged.
example : section7Applies false = false ∧ employerIncome 900000_00 50000_00 = 900000_00 := by decide

example : (explain 300000_00 0).conclusion = true := by decide

end Canteen.Tests.OptionRules
