import Canteen.ITA.S227.SourceDeductions

/-!
# Tests: failing to withhold or remit, and directors' liability, 227(8), (9), 227.1

Constructed examples.
-/

namespace Canteen.Tests.SourceDeductions

open Canteen Canteen.ITA Canteen.ITA.SourceDeductions

-- 227(8): $10,000 not withheld from wages: $1,000; a second knowing failure that year: $2,000.
example : failureToWithhold 1000000 = 100000 ∧ failureToWithhold 1000000 true = 200000 := by decide
-- 227(9): $10,000 withheld but remitted 2, 4, 6 or 10 days late: $300, $500, $700, $1,000; on time: nothing.
example : failureToRemit 1000000 (.daysLate 2) = 30000 ∧ failureToRemit 1000000 (.daysLate 4) = 50000 ∧
    failureToRemit 1000000 (.daysLate 6) = 70000 ∧ failureToRemit 1000000 (.daysLate 10) = 100000 ∧ failureToRemit 1000000 (.daysLate 0) = 0 := by
  decide
-- On time but at the wrong place: 3%; never remitted, a repeated knowing failure: 20%.
example : failureToRemit 1000000 .wrongManner = 30000 ∧ failureToRemit 1000000 .notRemitted true = 200000 := by decide

-- 227.1: $50,000 of unremitted deductions with interest and penalties; execution against the company left $30,000
-- unsatisfied: the director is liable for $30,000.
example : ({ amount := 5000000, directorAtFailure := true, pursuit := .execution 3000000, proceedings := (2025, 6, 1) } : Claim).liability = 3000000 := by
  decide
-- (3): a director who took reasonable steps to prevent the failure is not liable.
example : ({ amount := 5000000, directorAtFailure := true, pursuit := .execution 3000000, proceedings := (2025, 6, 1), dueDiligence := .judged "J-DIRECTOR-DILIGENCE" true } : Claim).liability = 0 := by
  decide
-- (2)(b): the company dissolved and the claim proved within six months: all of it; not proved in time: nothing.
example : ({ amount := 5000000, directorAtFailure := true, pursuit := .dissolution true, proceedings := (2025, 6, 1) } : Claim).liability = 5000000 := by decide
example : ({ amount := 5000000, directorAtFailure := true, pursuit := .dissolution false, proceedings := (2025, 6, 1) } : Claim).liability = 0 := by decide
-- (4): resigned March 15, 2023: proceedings on March 15, 2025 are in time; on March 16, 2025, too late.
example : withinTwoYears (2023, 3, 15) (2025, 3, 15) = true ∧ withinTwoYears (2023, 3, 15) (2025, 3, 16) = false := by decide
example : ({ amount := 5000000, directorAtFailure := true, pursuit := .bankruptcy true, ceased := some (2023, 3, 15), proceedings := (2025, 4, 1) } : Claim).liability = 0 := by
  decide
-- Appointed after the failure: not liable.
example : ({ amount := 5000000, directorAtFailure := false, pursuit := .bankruptcy true, proceedings := (2025, 6, 1) } : Claim).liability = 0 := by decide
-- (7): $30,000 paid by one of three directors: $10,000 from each.
example : contribution 3000000 3 = 1000000 := by decide

end Canteen.Tests.SourceDeductions
