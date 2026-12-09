import Canteen.ITA.S95.IntraGroupCurrency

/-!
# Tests: currency gains and losses within a foreign affiliate group, 95(2)(g), (g.01), (g.03)

Constructed examples.
-/

namespace Canteen.Tests.IntraGroupCurrency

open Canteen Canteen.ITA Canteen.ITA.IntraGroupCurrency

-- A euro-funded affiliate lends US dollars to its sister affiliate (in which Canco has a qualifying interest) and has a
-- $400,000 currency gain on the loan, hedged by a forward contract that loses $450,000. It also has a $100,000 currency
-- loss on a bank deposit, and its 40% share of a $250,000 gain on a partnership's loan to the sister.
def loan : Item := { name := "loan to sister", source := .debt true, amount := 400000_00, hedge := -450000_00 }
def deposit : Item := { name := "bank deposit", source := .other, amount := -100000_00 }
def lpLoan : Item := { name := "partnership's loan to sister", source := .debt true, amount := 250000_00,
                       partnershipShareBp := some 4000 }
def affiliate : Facts := { qualifyingThroughout := true, items := [loan, deposit, lpLoan] }

-- (g): the loan gain is nil; (g.01): the hedge loss is nil up to $400,000, leaving a $50,000 loss.
example : loan.counted true = 0 ∧ loan.hedgeCounted true = -50000_00 := by decide
-- (g.03): its share of the partnership gain is nil too.
example : lpLoan.counted true = 0 := by decide
-- Net: the deposit loss and the excess hedge loss.
example : affiliate.net = -150000_00 := by decide

-- Without a qualifying interest throughout the year, everything counts: 400,000 − 450,000 − 100,000 + 100,000.
example : { affiliate with qualifyingThroughout := false }.net = -50000_00 := by decide

-- (iii): shares of one qualified affiliate sold to another: nil; to an outsider: counts.
example : ({ source := .disposition true true, amount := 75000_00 } : Item).counted true = 0 := by decide
example : ({ source := .disposition false true, amount := 75000_00 } : Item).counted true = 75000_00 := by decide

example : (explain affiliate).conclusion = true := by decide

end Canteen.Tests.IntraGroupCurrency
