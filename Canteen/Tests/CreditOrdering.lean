import Canteen.ITA.S127.CreditOrdering

/-!
# Tests: 126(2.3), 127(6), (23)

Constructed examples.
-/

namespace Canteen.Tests.CreditOrdering

open Canteen Canteen.ITA Canteen.ITA.CreditOrdering

-- 126(2.3): a $50,000 claim for the US branch: $30,000 against this year's tax, then $20,000 of unused credits, 2019's
-- $12,000 (of which $5,000 was claimed before, so $7,000) before 2021's $15,000 ($13,000).
def unused : List Unused := [⟨2021, 15000_00, 0⟩, ⟨2019, 12000_00, 5000_00⟩]
example : split 50000_00 30000_00 unused = (30000_00, [7000_00, 13000_00]) := by decide
-- A smaller claim stays with the current year.
example : split 20000_00 30000_00 unused = (20000_00, [0, 0]) := by decide

-- 127(6): a farm cooperative withholds $8,000 on patronage payments, with a $10,000 credit at the end of last year of
-- which $3,000 was deducted then: it keeps $7,000, leaving $3,000 of credit.
example : keep 8000_00 10000_00 3000_00 0 = 7000_00 ∧ itcAfter 10000_00 7000_00 = 3000_00 := by decide
-- Later in the year, nothing more.
example : keep 2000_00 10000_00 3000_00 7000_00 = 0 := by decide

-- 127(23): six months.
example : filingDueMonths = 6 := rfl

example : (explain 8000_00 10000_00 3000_00 0).conclusion = true := by decide

end Canteen.Tests.CreditOrdering
