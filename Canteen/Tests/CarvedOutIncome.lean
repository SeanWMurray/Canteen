import Canteen.ITA.S209.CarvedOutIncome

/-!
# Tests: 209

Constructed examples.
-/

namespace Canteen.Tests.CarvedOutIncome

open Canteen Canteen.ITA Canteen.ITA.CarvedOutIncome

-- A production payment capped at 500,000 barrels: carved-out; a royalty expected to last 6 years on a Crown lease
-- with 20 years left: carved-out; 12 years: not.
example : ({ capped := true } : Property).carvedOut = true := by decide
example : ({ expectedMonths := some 72, fromHeadLease := true, headLeaseRemainingMonths := 240 } : Property).carvedOut = true := by decide
example : ({ expectedMonths := some 144 } : Property).carvedOut = false := by decide
-- From a head lease with only 4 years left, a 5-year royalty is not short-lived.
example : ({ expectedMonths := some 60, fromHeadLease := true, headLeaseRemainingMonths := 48 } : Property).carvedOut = false := by decide
-- A capped interest earned by farming in: excluded; one retained on a sale to avoid the tax: carved-out.
example : ({ capped := true, exclusion := some .farmIn } : Property).carvedOut = false := by decide
example : ({ capped := true, exclusion := some .retained, avoidance := .judged "retention-purpose" true } : Property).carvedOut = true := by decide
-- A partnership interest held to avoid the tax.
example : ({ resourceProperty := false, flowThroughInterest := true, avoidance := .judged "interest-purpose" true } : Property).carvedOut = true := by decide
example : headLease true 0 = true ∧ headLease false 60 = false := by decide

-- (1), (2): $2,000,000 of income from the production payment less $200,000 of 66.4(2) deductions: 45% of $1,800,000 is
-- $810,000; a non-carved-out property adds nothing.
def holdings : List (Property × Income) := [({ capped := true }, ⟨2000000_00, 200000_00, 0⟩), ({}, ⟨5000000_00, 0, 0⟩)]
example : tax holdings = 810000_00 := by decide
-- (4): instalments of $67,500 a month.
example : instalments 810000_00 = (67500_00, 0) := by decide

example : (explain holdings).conclusion = true := by decide

end Canteen.Tests.CarvedOutIncome
