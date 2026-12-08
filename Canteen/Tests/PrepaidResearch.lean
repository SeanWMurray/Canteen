import Canteen.ITA.S18.PrepaidResearch

/-!
# Tests: 18(9)(d), (e)

Constructed examples.
-/

namespace Canteen.Tests.PrepaidResearch

open Canteen Canteen.ITA Canteen.ITA.PrepaidResearch

-- A company prepays its own lab's lease for three years of research, $100,000 a year: $100,000 is made this year,
-- $100,000 in each of the next two.
def lease : Payment :=
  { contractPayment := false, payee := .armsLength, thisYear := 100000_00,
    laterYears := [100000_00, 100000_00] }
example : lease.deferred = true ∧ lease.madeNow = 100000_00 ∧ lease.madeLater = [100000_00, 100000_00] := by decide
-- It prepays an arm's length university $300,000 for a three-year research contract: all made now.
def university : Payment := { lease with contractPayment := true }
example : university.deferred = false ∧ university.madeNow = 300000_00 ∧ university.madeLater = [0, 0] := by decide
-- The same contract with a related research corporation: deferred.
example : ({ university with payee := .nonArmsLength } : Payment).madeNow = 100000_00 := by decide

example : (explain lease).conclusion = true := by decide

end Canteen.Tests.PrepaidResearch
