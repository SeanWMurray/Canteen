import Canteen.ITA.S18.HybridMismatch

/-!
# Tests: hybrid mismatch arrangements, 18.4, 12.7

A Canadian corporation pays $1,000,000 of interest to its foreign parent on an instrument the parent's country treats as
a share, so the payment is an exempt dividend there. Constructed examples.
-/

namespace Canteen.Tests.HybridMismatch

open Canteen Canteen.ITA Canteen.ITA.HybridMismatch

def interest : Payment := { canadianDeduction := 100000000 }

-- 18.4(4): the whole deduction is denied.
example : canadianMismatch interest = 100000000 ∧ denied interest = 100000000 ∧ allowed interest = 0 := by decide
-- (7): $50,000 taxed abroad is 10% or less: ignored.
example : denied { interest with foreignIncome := 5000000 } = 100000000 := by decide
-- $300,000 taxed abroad: $700,000 denied.
example : denied { interest with foreignIncome := 30000000 } = 70000000 := by decide
-- Fully taxed abroad: nothing.
example : denied { interest with foreignIncome := 100000000 } = 0 := by decide
-- Half the mismatch from the hybrid difference (judged): $500,000.
example : denied { interest with hybridShareBp := 5000, hybridCause := .judged "J-HYB" true } = 50000000 := by decide
-- At arm's length and not structured: no hybrid arrangement.
example : denied { interest with relatedOrStructured := false } = 0 := by decide
-- (5): an unknowing participant in a structured arrangement.
example : denied { interest with structuredException := true } = 0 := by decide

-- 12.7(3): the Canadian corporation receives $1,000,000 its foreign subsidiary deducts, an exempt dividend in Canada.
example : included { foreignDeduction := 100000000 } = 100000000 := by decide
example : included { foreignDeduction := 100000000, canadianIncome := 100000000 } = 0 := by decide

end Canteen.Tests.HybridMismatch
