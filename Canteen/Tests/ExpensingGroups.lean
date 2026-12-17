import Canteen.ITA.S13.ExpensingGroups

/-!
# Tests: immediate expensing for associated groups (Regulations 1104(3.4) to (3.6))

Constructed examples.
-/

namespace Canteen.Tests.ExpensingGroups

open Canteen Canteen.ITA Canteen.ITA.ExpensingGroups

-- Two associated CCPCs assign 60% and 40%: $900,000 and $600,000.
example : ({ basis := .agreement 60 100 } : Year).limit = 90000000 := by decide
-- They never file; after notice the Minister allocates $750,000 to each.
example : ({ basis := .minister 75000000 } : Year).limit = 75000000 := by decide
-- Associated with no agreement or allocation: nil.
example : ({ basis := .associatedNoAgreement } : Year).limit = 0 := by decide

-- A new CCPC's first year is 146 days: 146/365 of $1,500,000 = $600,000.
example : ({ basis := .unassociated, days := 146 } : Year).limit = 60000000 := by decide

-- A corporation changes its year end and has two full-length years ending in 2023, associated with the same company in
-- both: the second year's 70% share is capped at the first year's 40% ($600,000).
example : ({ basis := .agreement 70 100, firstYearLimit := some 60000000 } : Year).limit = 60000000 := by decide

-- A partnership whose members hold specified proportions of 50% and 30%, and one with no specified proportion but 20%
-- of the interests' value: 50, 30 and 20 deemed shares.
example : deemedShares (some 5000) 0 = 50 ∧ deemedShares (some 3000) 0 = 30 ∧ deemedShares none 2000 = 20 := by decide

-- Fed into 1100(0.1): a $2,000,000 machinery purchase is expensed up to the $900,000 limit.
def mach : ImmediateExpensing.Facts :=
  { who := .ccpc, designated := [{ cls := 8, acquiredYear := 2023, acquiredMonth := 3, availableYear := 2023, ucc := 200000000 }] }
example : ImmediateExpensing.deduction (withLimit mach { basis := .agreement 60 100 }) = 90000000 := by decide

#guard (explain { basis := .unassociated }).conclusion
