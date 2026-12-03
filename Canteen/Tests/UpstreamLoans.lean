import Canteen.ITA.S90.UpstreamLoans

/-!
# Tests: upstream loans from foreign affiliates, 90(6) to (15)

Constructed examples.
-/

namespace Canteen.Tests.UpstreamLoans

open Canteen Canteen.ITA Canteen.ITA.UpstreamLoans

-- 90(15): a wholly-owned affiliate lends $1,000,000 to its Canadian parent: all of it is the specified amount.
example : specifiedAmount 100000000 10000 0 = 100000000 := by decide
-- A loan to a sister affiliate in which the parent has an 80% entitlement: 20%, $200,000.
example : specifiedAmount 100000000 10000 8000 = 20000000 := by decide
-- A creditor partnership: members with 100% and 50% entitlements holding 60% and 40% of it: 80%.
example : weighted [⟨10000, 600⟩, ⟨5000, 400⟩] 1000 = 8000 := by decide

-- "specified debtor": the parent; a non-arm's length Canadian; not a controlled foreign affiliate; not an arm's length person.
example : Debtor.taxpayer.specified = true ∧ (Debtor.nonArmsLength false false).specified = true ∧
    (Debtor.nonArmsLength true false).specified = false ∧ Debtor.other.specified = false := by decide

-- 90(6): the parent's $1,000,000 loan is included; not if 15(2) applies, nor if repaid within two years.
example : ({ amount := 100000000, creditorBp := 10000, debtor := .taxpayer } : Loan).inclusion = 100000000 := by decide
example : ({ amount := 100000000, creditorBp := 10000, debtor := .taxpayer, shareholderLoan := true } : Loan).inclusion = 0 := by decide
example : ({ amount := 100000000, creditorBp := 10000, debtor := .taxpayer, exceptions := { repaidWithinTwoYears := .judged "J-UPSTREAM-SERIES" true } } : Loan).inclusion = 0 := by decide
-- 90(8)(b): a money-lending affiliate 95% of whose loans are at arm's length: excepted; 85%: not.
example : ({ amount := 100000000, creditorBp := 10000, debtor := .taxpayer, exceptions := { lendingBusiness := .fact true, armsLengthLoansBp := 9500 } } : Loan).inclusion = 0 := by decide
example : ({ amount := 100000000, creditorBp := 10000, debtor := .taxpayer, exceptions := { lendingBusiness := .fact true, armsLengthLoansBp := 8500 } } : Loan).inclusion = 100000000 := by decide

-- 90(7): $1,000,000 lent to a bank that lends $600,000 to the parent: $600,000 deemed lent directly, $400,000 left.
example : backToBack 100000000 60000000 = (60000000, 40000000, 0) := by decide

-- 90(9)(a)(i)(B): $100 of hybrid surplus with $40 of underlying tax at a 4.0 tax factor counts; $1,000 does not.
example : ({ hybrid := 10000, hybridUnderlyingTax := 4000, rtfTenths := 40 } : Surplus).hybridCounts = true := by decide
example : ({ hybrid := 100000, hybridUnderlyingTax := 4000, rtfTenths := 40 } : Surplus).hybridCounts = false := by decide
-- $300,000 exempt surplus, $100,000 of 113(1)(b) deduction, $500,000 of pre-acquisition surplus on shares costing
-- $200,000: $600,000 shelters the loan; $400,000 if the debtor is a non-arm's length non-resident.
example : ({ exempt := 30000000, taxableDeductible := 10000000, preAcquisition := 50000000, shareAcb := 20000000 } : Surplus).shelter false = 60000000 ∧
    ({ exempt := 30000000, taxableDeductible := 10000000, preAcquisition := 50000000, shareAcb := 20000000 } : Surplus).shelter true = 40000000 := by
  decide
example : reserve 100000000 0 { exempt := 60000000 } false = 60000000 := by decide

-- 90(14): a quarter of the loan repaid: a quarter of the specified amount; as part of a series: nothing.
example : repaymentDeduction 100000000 25000000 100000000 = 25000000 := by decide
example : repaymentDeduction 100000000 25000000 100000000 (.judged "J-UPSTREAM-SERIES" false) = 0 := by decide

-- Over three years: $1,000,000 included with $600,000 of exempt surplus reserved; $400,000 repaid, then $600,000: net
-- $400,000, then −$400,000, then nil.
example : schedule { amount := 100000000, creditorBp := 10000, debtor := .taxpayer } { exempt := 60000000 } false
    [{}, { repaid := 40000000 }, { repaid := 60000000 }] = [40000000, -40000000, 0] := by decide

end Canteen.Tests.UpstreamLoans
