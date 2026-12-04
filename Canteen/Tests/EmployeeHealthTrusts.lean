import Canteen.ITA.S144_1.EmployeeHealthTrusts

/-!
# Tests: employee life and health trusts, 144.1

Constructed examples.
-/

namespace Canteen.Tests.EmployeeHealthTrusts

open Canteen Canteen.ITA Canteen.ITA.EmployeeHealthTrusts

-- A trust for 100 employees with a class of 30 rank-and-file members, 5 of them key employees.
def terms : Terms :=
  { purpose := true, windUp := true, residence := true, beneficiaries := true, employerRights := true,
    armsLengthTrustees := true, classMembers := 30, employeeBeneficiaries := 100, keyInClass := 5, keyNoBetter := true }
example : terms.broadClass = true ∧ terms.elht = true := by decide
-- A class of only 20 (under 25%): not, unless every key employee's health benefits are within the cap.
example : ({ terms with classMembers := 20 } : Terms).elht = false ∧
    ({ terms with classMembers := 20, keyCapMet := true } : Terms).elht = true := by decide
-- A majority of trustees not at arm's length with the employer: not.
example : ({ terms with armsLengthTrustees := false } : Terms).elht = false := by decide
-- (e)(ii): $2,500 for each of three covered family members, for a full year or for 182 days.
example : keyCap 3 365 365 = 750000 ∧ keyCap 3 182 365 = 373972 := by decide
-- (3): a trust paying a benefit the employer could not have deducted cannot deduct under 104(6).
example : trustMayDeduct terms true false true = false ∧ trustMayDeduct terms true false false = true := by decide

-- (4): $100,000 contributed, $60,000 of this year's benefits funded; the $40,000 prefunded is deducted as later years'
-- benefits are paid: $30,000 the next year, and the last $10,000 with $20,000 more contributed the year after.
def years : List Year :=
  [{ contributions := 10000000, benefitsEnabled := 6000000 }, { contributions := 0, benefitsEnabled := 3000000 },
   { contributions := 2000000, benefitsEnabled := 5000000 }]
example : run 0 0 years = [6000000, 3000000, 3000000] := by decide
-- (6): a negotiated cents-per-hour contribution of $50,000 is deductible as required, whatever the year's benefits.
example : deduction 0 0 { contributions := 5000000, benefitsEnabled := 1000000, required := some 5000000 } = 5000000 := by
  decide
-- (8): a promissory note is not a contribution: nothing to deduct until it is paid.
example : deduction 0 0 { contributions := 0, benefitsEnabled := 1000000 } = 0 := by decide

example : (explain 0 0 { contributions := 10000000, benefitsEnabled := 6000000 }).conclusion = true := by decide

end Canteen.Tests.EmployeeHealthTrusts
