import Canteen.ITA.S135.PatronageDividends

/-!
# Tests: patronage dividends, section 135

Constructed examples.
-/

namespace Canteen.Tests.PatronageDividends

open Canteen Canteen.ITA Canteen.ITA.PatronageDividends

-- 135(1): a co-operative pays $40,000 to members and $10,000 to non-members, at the same rate: all $50,000 deductible.
example : ({ payments := [{ amount := 4000000, toMember := true }, { amount := 1000000, toMember := false }], memberIncome := 3000000 } : Year).deduction = 5000000 := by
  decide
-- (2): members get a richer rate; income from member business is $30,000: the deduction is $30,000 + $10,000 = $40,000,
-- and $10,000 is carried forward under (2.1).
example : ({ payments := [{ amount := 4000000, toMember := true }, { amount := 1000000, toMember := false }], uniformRate := false, memberIncome := 3000000 } : Year).deduction = 4000000 := by
  decide
example : ({ payments := [{ amount := 4000000, toMember := true }, { amount := 1000000, toMember := false }], uniformRate := false, memberIncome := 3000000 } : Year).undeducted = 1000000 := by
  decide
-- (1): a payment more than 12 months after the year is not deductible for it.
example : ({ payments := [{ amount := 4000000, toMember := true, inTime := false }], memberIncome := 9000000 } : Year).deduction = 0 := by decide
-- (5): allocations never held out: nothing.
example : ({ payments := [{ amount := 4000000, toMember := true }], memberIncome := 9000000, heldOut := false } : Year).deduction = 0 := by decide
-- ... and nothing to carry forward either.
example : ({ payments := [{ amount := 4000000, toMember := true }], uniformRate := false, memberIncome := 0, heldOut := false } : Year).undeducted = 0 := by
  decide

-- (2.1): $10,000 carried forward; the next year's member income is $50,000, with $45,000 deducted under (1): $5,000.
example : carryforward 1000000 5000000 4500000 = 500000 := by decide

-- (3): a first payment of $80 is not withheld on; a second of $60 in the same year bears 15% of $40 ($6).
example : withholding 8000 0 = 0 ∧ withholding 6000 8000 = 600 := by decide
-- A payment of $1,000 after $500 already paid: 15% of it all, $150; an exempt recipient: nothing.
example : withholding 100000 50000 = 15000 ∧ withholding 100000 50000 true = 0 := by decide

-- (7): a farmer's patronage dividend on feed is income; a consumer's on groceries is not.
example : inclusion 120000 false = 120000 ∧ inclusion 120000 true = 0 := by decide

end Canteen.Tests.PatronageDividends
