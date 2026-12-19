import Canteen.ITA.S6.WageLoss

/-!
# Tests: wage loss replacement plans (6(1)(e.1), (f))

Constructed examples.
-/

namespace Canteen.Tests.WageLoss

open Canteen Canteen.ITA Canteen.ITA.WageLoss

-- Marc's long-term disability plan is paid for by his employer; he receives $24,000 this year and paid $1,800 in
-- premiums since the plan began: $22,200 is income.
def marcLtd : Plan := { employerFunded := true, received := 2400000, employeeContributions := 180000 }
example : wageLossInclusion marcLtd = 2220000 := by decide

-- Next year, $24,000 more and $0 of new premiums since the inclusion year: all of it.
example : wageLossInclusion { employerFunded := true, received := 2400000, employeeContributions := 0 } = 2400000 := by decide

-- If Marc paid every premium himself, the benefits are not taxed.
example : wageLossInclusion { employerFunded := false, received := 2400000, employeeContributions := 180000 } = 0 := by decide

-- A short claim of $1,500 under a plan into which he had paid $1,800: nothing yet.
example : wageLossInclusion { employerFunded := true, received := 150000, employeeContributions := 180000 } = 0 := by decide

-- The employer pays $900 of group accident premiums for Marc, $600 of it for benefits that would be taxable under (f):
-- $300 is a benefit now.
example : contributionInclusion { amount := 90000, toTaxableBenefits := 60000 } = 30000 := by decide

example : (explain marcLtd).conclusion = true := by decide
