import Canteen.ITA.S127.CreditCarryover

/-!
# Tests: applying investment tax credits against tax, 127(5), 127(9)

A corporation has credits of $50,000 from 2014, $100,000 from 2020, $80,000 from 2025 and $30,000 from 2027, and $200,000 of
tax for 2025. Constructed examples.
-/

namespace Canteen.Tests.CreditCarryover

open Canteen Canteen.ITA Canteen.ITA.CreditCarryover

def ledger : List Entry := [⟨2014, 5000000⟩, ⟨2020, 10000000⟩, ⟨2025, 8000000⟩, ⟨2027, 3000000⟩]

-- 2025: the 2020 and 2025 credits ($180,000), then $20,000 carried back from 2027; the 2014 credit is out of the window.
example : (claim 10 2025 20000000 ledger).1 = 20000000 := by decide
example : (claim 10 2025 20000000 ledger).2 = [⟨2014, 5000000⟩, ⟨2020, 0⟩, ⟨2025, 0⟩, ⟨2027, 1000000⟩] := by decide
-- $50,000 of tax: from the oldest available, 2020.
example : (claim 10 2025 5000000 ledger).2 = [⟨2014, 5000000⟩, ⟨2020, 5000000⟩, ⟨2025, 8000000⟩, ⟨2027, 3000000⟩] := by decide
-- The 2014 credit expired at the end of 2024.
example : expiring 10 2024 ledger = 5000000 := by decide
-- No tax: nothing used.
example : (claim 10 2025 0 ledger).1 = 0 := by decide

end Canteen.Tests.CreditCarryover
