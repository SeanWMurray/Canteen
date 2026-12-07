import Canteen.ITA.S258.ForeignPreferredDividends

/-!
# Tests: 258(2) to (6)

Constructed examples.
-/

namespace Canteen.Tests.ForeignPreferredDividends

open Canteen Canteen.ITA Canteen.ITA.ForeignPreferredDividends

-- 258(2): a 1975 income debenture: its interest is a term preferred share dividend for 112(2.1).
example : termPreferredDividend true true = true ∧ termPreferredDividend false true = false := by decide

-- 258(3)(a), (4): a bank's $1,000,000 dividend on a US subsidiary's term preferred shares bought in the ordinary course:
-- interest (so fully taxable, not exempt surplus); not acquired in the ordinary course: still a dividend.
example : ({ amount := 1000000_00, route := .sfiTermPreferred true } : Dividend).interest = 1000000_00 := by decide
example : ({ amount := 1000000_00, route := .sfiTermPreferred false } : Dividend).dividend = 1000000_00 := by decide
-- (5), (6): a $400,000 dividend on guaranteed preferred shares of a Bermuda company, no substantial interest, $100,000 a
-- return of capital: $300,000 interest; with a substantial interest: none.
def bermuda : Dividend := { amount := 400000_00, route := .guaranteed false, returnOfCapital := 100000_00 }
example : bermuda.interest = 300000_00 ∧ bermuda.dividend = 100000_00 := by decide
example : ({ bermuda with route := .guaranteed true } : Dividend).interest = 0 := by decide
-- (3)(b): a grandfathered share: all interest.
example : ({ amount := 50000_00, route := .grandfathered } : Dividend).interest = 50000_00 := by decide

example : (explain bermuda).conclusion = true := by decide

end Canteen.Tests.ForeignPreferredDividends
