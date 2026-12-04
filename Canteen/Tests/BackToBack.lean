import Canteen.ITA.S212.BackToBack

/-!
# Tests: back-to-back arrangements under Part XIII, 212(3.1) to (3.94)

Constructed examples. Canco borrows $1,000,000 from an arm's length bank (interest to it exempt) for one period; its
foreign parent (funder 1, 25%) has $1,000,000 on deposit with the bank as the bank's security.
-/

namespace Canteen.Tests.BackToBack

open Canteen Canteen.ITA Canteen.ITA.BackToBack

def parent : Funder := { id := 1, rate := 25, owedTo := [100000000] }
def loan : Interest :=
  { amount := 5000000, linked := .judged "deposit made because of the loan" true, debt := [100000000],
    immediateArrangements := [100000000], immediateRate := 0, funders := [parent] }
-- All $50,000 of interest is deemed paid to the parent.
example : loan.applies = true ∧ loan.deemed parent = 5000000 := by decide
-- A $600,000 deposit: 60%.
def sixty : Funder := { parent with owedTo := [60000000] }
example : ({ loan with funders := [sixty], immediateArrangements := [60000000] } : Interest).deemed sixty = 3000000 := by
  decide
-- A $200,000 deposit: under 25%, so nothing.
def small : Interest := { loan with funders := [{ parent with owedTo := [20000000] }], immediateArrangements := [20000000] }
example : small.applies = false := by decide
-- Two periods, the deposit withdrawn halfway: the 25% test is met at some time; C averages $500,000.
def halfway : Funder := { parent with owedTo := [100000000, 0] }
def twoPeriods : Interest :=
  { loan with debt := [100000000, 100000000], immediateArrangements := [100000000, 0], funders := [halfway] }
example : twoPeriods.deemed halfway = 2500000 := by decide
-- The parent owes the bank $300,000 under the arrangement: H reduces C.
def netted : Funder := { parent with owedBy := [30000000] }
example : ({ loan with funders := [netted] } : Interest).deemed netted = 3500000 := by decide
-- The immediate funder is itself taxed at 10%: (25 - 10)/25 of the interest.
example : ({ loan with immediateRate := 10 } : Interest).deemed parent = 3000000 := by decide
-- A treaty-country parent at 0%: nothing higher, so (3.1)(d) fails.
example : ({ loan with funders := [{ parent with rate := 0 }] } : Interest).applies = false := by decide
-- A related Canadian lender: outside the rule.
example : ({ loan with residentRelated := true } : Interest).applies = false := by decide

-- (3.21), (3.22): two funders at 25% each put $400,000 and $600,000 on deposit; they elect funder 2 to receive all.
def f1 : Funder := { id := 1, rate := 25, owedTo := [40000000] }
def f2 : Funder := { id := 2, rate := 25, owedTo := [60000000] }
def pair : Interest := { loan with funders := [f1, f2] }
example : pair.deemedAll = [(1, 2000000), (2, 3000000)] := by decide
example : elect pair [1, 2] 2 = [(2, 5000000)] := by decide
-- Designating a funder taxed less than another is not allowed.
example : elect { pair with funders := [f1, { f2 with rate := 10 }] } [1, 2] 2 =
    ({ pair with funders := [f1, { f2 with rate := 10 }] } : Interest).deemedAll := by decide

-- (3.3), (3.4): a funder owing $1,000,000 and owed $600,000 counts 60% of each amount it owes.
example : scaled 50000000 100000000 60000000 = 30000000 := by decide
-- (3.5): $900,000 serving two debts, $300,000 and $600,000 owed under each.
example : split 90000000 30000000 90000000 = 30000000 := by decide
-- (3.7)(d): $1,000,000 owed to the relevant funder, nothing owed by it, these shares half the value.
example : characterDebt 100000000 0 50 100 = 50000000 := by decide

-- (3.91): a $100,000 royalty to a treaty licensor at 10%, which pays on to a related licensor taxed at 25%.
def royalty : Royalty :=
  { amount := 10000000, linked := .judged "sublicence linked to the licence" true, immediateRate := 10,
    licensors := [{ id := 7, rate := 25 }] }
example : royalty.deemed { id := 7, rate := 25 } = 6000000 := by decide
-- Two ultimate licensors at 25% and 15%, no allocation shown: each half, at the highest rate.
def two : Royalty := { royalty with licensors := [{ id := 7, rate := 25 }, { id := 8, rate := 15 }] }
example : two.deemed { id := 7, rate := 25 } = 3000000 := by decide
-- With 80% shown to be allocable to licensor 8: its own rate and share.
def shown : Royalty :=
  { royalty with licensors := [{ id := 7, rate := 25, allocable := some 2 }, { id := 8, rate := 15, allocable := some 8 }] }
example : shown.deemed { id := 8, rate := 15, allocable := some 8 } = 2666666 := by decide

example : (explain loan).reliesOn = ["deposit made because of the loan"] := by decide

end Canteen.Tests.BackToBack
