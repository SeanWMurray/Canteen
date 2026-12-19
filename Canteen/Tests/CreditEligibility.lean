import Canteen.ITA.S118.CreditEligibility

/-!
# Tests: personal credit eligibility rules (118(5), (5.1), (9.1); 118.2(2.2), (2.21); 118.3(1.1), (1.2); 63(4))

Constructed examples.
-/

namespace Canteen.Tests.CreditEligibility

open Canteen Canteen.ITA Canteen.ITA.CreditEligibility

-- Mark, separated all year, pays child support to Lisa for their son: he cannot claim the eligible dependant amount;
-- Lisa, who pays nothing, can.
def mark : Claimant := { paysSupportForPerson := true, separateThroughout := true }
def lisa : Claimant := {}
example : mayClaim [mark, lisa] mark = false := by decide
example : mayClaim [mark, lisa] lisa = true := by decide
-- With shared custody both pay support to each other: each is blocked, so (5.1) lets them claim.
example : mayClaim [mark, { mark with deductsSupport := true }] mark = true := by decide

-- A baby born on day 200 is with the family "throughout the year" if there from then on.
example : daysInYear (some 200) none = 165 := by decide

-- IVF for a fertile same-sex couple counts as a medical expense; so do reimbursable expenses of a surrogate in Canada,
-- but not abroad.
example : fertilityExpense true true = true := by decide
example : surrogacyExpense {} = true := by decide
example : surrogacyExpense { inCanada := false } = false := by decide

-- A child with cystic fibrosis: airway clearance seven days a week, 15 hours, plus travel: qualifies; with only 10 hours
-- of therapy and 6 hours of travel it does not.
def week15 : Nat × List (Activity × Nat) := (7, [(.administering, 900), (.travel, 300)])
def week10 : Nat × List (Activity × Nat) := (7, [(.administering, 600), (.travel, 360)])
example : therapyTest false [week15, week15] = true := by decide
example : therapyTest false [week10, week10] = false := by decide
-- Type 1 diabetes qualifies regardless.
example : therapyTest true [] = true := by decide

-- A parent in Stanstead using a daycare just across the border, closer than any in Canada, may deduct it; a summer camp
-- in Vermont, no.
example : crossBorderCare true true false = true := by decide
example : crossBorderCare true true true = false := by decide

#guard !(explain [mark, lisa] mark).conclusion

end Canteen.Tests.CreditEligibility
