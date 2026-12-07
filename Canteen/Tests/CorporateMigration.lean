import Canteen.ITA.S128_2.CorporateMigration

/-!
# Tests: 128.2, 219.1(3) to (5)

Constructed examples.
-/

namespace Canteen.Tests.CorporateMigration

open Canteen Canteen.ITA Canteen.ITA.CorporateMigration

-- 128.2(1): a Delaware corporation amalgamating into an Ontario one: becomes resident first; (2) an Alberta
-- corporation merging into a Luxembourg one: ceases to be resident first; (3) an asset purchase: neither.
example : change .amalgamation false true = .becomesResident := by decide
example : change .merger true false = .ceasesToBeResident := by decide
example : change .purchase true false = .none ∧ change .windingUp false true = .none := by decide

-- 219.1(3), (4): $30,000,000 of paid-up capital ground for a CRIC's investment, the emigrant holding $20,000,000 of
-- subject corporation shares and $5,000,000 of their debt: restored $25,000,000.
def r : Restoration := { reductions := 30000000_00, subjectShares := 20000000_00, subjectDebts := 5000000_00 }
example : r.increase = 25000000_00 := by decide
-- Reinstated under 212.3(9), or 219.1(2) applies: none.
example : ({ r with reinstated := true } : Restoration).increase = 0 ∧ ({ r with dumpingNil := true } : Restoration).increase = 0 := by decide
-- The emigration tax on $100,000,000 of property, $40,000,000 of paid-up capital and $10,000,000 of debt: 25% of
-- $50,000,000; with the restoration: 25% of $25,000,000.
def f : CorporateEmigration.Facts :=
  { property := [{ kind := .capital, fairMarketValue := 100000000_00, cost := 0 }], paidUpCapital := 40000000_00,
    debts := 10000000_00 }
example : f.tax = 12500000_00 ∧ taxWithRestoration f r = 6250000_00 := by decide

example : (explain r).conclusion = true := by decide

end Canteen.Tests.CorporateMigration
