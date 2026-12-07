import Canteen.ITA.S67_7.DeniedOutlays

/-!
# Tests: 67.5, 67.7

Constructed examples.
-/

namespace Canteen.Tests.DeniedOutlays

open Canteen Canteen.ITA Canteen.ITA.DeniedOutlays

-- 67.5: a $250,000 payment to a foreign official to win a contract, or a secret commission: nothing; a fine for
-- another offence is not caught here.
example : bribeDeductible (some .foreignBribery) 250000_00 = 0 ∧ bribeDeductible (some .secretCommission) 10000_00 = 0 := by decide
example : bribeDeductible (some .otherOffence) 10000_00 = 10000_00 ∧ bribeDeductible none 10000_00 = 10000_00 := by decide
example : reassessable false true = true := by decide

-- 67.7: a condo offered on a nightly basis for 300 days, the city requiring a licence: unlicensed for the first 100
-- days, licensed after: $30,000 of expenses, $10,000 denied.
def unlicensed : Day := { shortTerm := true, municipality := .licensed false }
def licensed : Day := { shortTerm := true, municipality := .licensed true }
def year : Periods := [(100, unlicensed), (200, licensed), (65, { shortTerm := false })]
example : nonCompliantAmount 30000_00 year = 10000_00 ∧ rentalDeductible 30000_00 year = 20000_00 := by decide
-- The province prohibiting short-term rentals of non-principal residences all year: all denied.
example : rentalDeductible 30000_00 [(300, { shortTerm := true, province := .prohibited })] = 0 := by decide
-- Fully compliant: nothing denied; a 12-month lease is not a short-term rental.
example : rentalDeductible 30000_00 [(300, licensed)] = 30000_00 := by decide
example : shortTerm 89 = true ∧ shortTerm 365 = false := by decide

example : (explain 30000_00 year).conclusion = true := by decide

end Canteen.Tests.DeniedOutlays
