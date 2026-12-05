import Canteen.ITA.S10_1.DerivativesMarkToMarket

/-!
# Tests: section 10.1

Constructed examples.
-/

namespace Canteen.Tests.DerivativesMarkToMarket

open Canteen Canteen.ITA Canteen.ITA.DerivativesMarkToMarket

-- (1) to (3): elected for 2024; revoked from 2027; re-elected, applying from 2030.
def el : Election := { firstYear := 2024, revokedFrom := some 2027, reElectedFrom := some 2030 }
example : el.applies 2023 = false ∧ el.applies 2026 = true ∧ el.applies 2028 = false ∧ el.applies 2031 = true := by
  decide

-- (5): a currency forward with a readily ascertainable value, held on income account: eligible; a capital hedge: not.
example : ({ auditedStatements := false, readilyValued := true } : Agreement).eligible = true := by decide
example : ({ capital := true, auditedStatements := true, readilyValued := true } : Agreement).eligible = false := by decide

-- (6): an interest rate swap carried at nil worth −$40,000 at year-end: a $40,000 loss, carried at −$40,000; next year
-- worth $10,000: a $50,000 profit.
example : Position.mark ⟨0, -4000000⟩ = (-4000000, -4000000) ∧ (Position.mark ⟨-4000000, 1000000⟩).1 = 5000000 := by decide

-- (7): a forward bought for nil, worth $30,000 at the start of the election year: $30,000 deferred; sold later for
-- $45,000: $45,000 in all then.
def tr : Transition := { cost := 0, startValue := 3000000 }
example : tr.deferred = 3000000 ∧ tr.onDisposition 4500000 = 4500000 := by decide

-- (8): no similar method without the election.
example : methodAllowed false true = false ∧ methodAllowed true true = true := by decide

example : (explain ⟨0, 1000000⟩).conclusion = true := by decide

end Canteen.Tests.DerivativesMarkToMarket
