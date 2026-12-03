import Canteen.ITA.S88.WindingUpLosses

/-!
# Tests: a subsidiary's losses on its winding-up, 88(1.1), (1.2)

Constructed examples.
-/

set_option maxRecDepth 8000

namespace Canteen.Tests.WindingUpLosses

open Canteen Canteen.ITA Canteen.ITA.WindingUpLosses

-- A parent with calendar years 2020 to 2043 (index 0 is 2020) owns 95% of the common shares and all the preferred
-- shares of a subsidiary with June 30 year ends; the minority is at arm's length. The winding-up begins June 1, 2025.
def ends : List Nat := (List.range 24).map (fun i => (2020 + i) * 10000 + 1231)
def w : WindUp :=
  { bothCanadian := true, classes := [(95, 100), (50, 50)], othersArmsLength := true, commenced := 20250601,
    parentYearEnds := ends }
example : w.qualifies = true := by decide
-- 85% of a class, a non-arm's length minority, or a foreign parent: losses do not pass.
example : ({ w with classes := [(85, 100), (50, 50)] } : WindUp).qualifies = false ∧
    ({ w with othersArmsLength := false } : WindUp).qualifies = false ∧
    ({ w with bothCanadian := false } : WindUp).qualifies = false := by decide

-- A $500,000 business loss for the subsidiary's year ended June 30, 2022, $100,000 of it used: the parent's loss for
-- 2022 (the parent's year in which it ended); $400,000 passes.
def biz : Loss := { kind := .business, yearEnd := 20220630, amount := 50000000, deducted := 10000000 }
example : w.lossYear biz = 2 ∧ biz.carried = 40000000 := by decide
-- Not in the parent's 2025 year, which began before the winding-up; from 2026 to 2042 (20 years after 2022); not 2043.
example : w.deductible biz { index := 5 } = 0 ∧ w.deductible biz { index := 6 } = 40000000 ∧
    w.deductible biz { index := 22 } = 40000000 ∧ w.deductible biz { index := 23 } = 0 := by decide
-- (b): a loss the subsidiary could no longer have deducted does not pass.
example : ({ biz with deductible := false } : Loss).carried = 0 := by decide

-- The subsidiary's final year ends March 31, 2026, with a $200,000 loss: the parent's loss for 2026, so usable only from
-- 2027 (2026 began after the winding-up, so no carry-back to it either, and 2023 to 2025 began before).
def last : Loss := { kind := .business, yearEnd := 20260331, amount := 20000000 }
example : w.lossYear last = 6 ∧ w.deductible last { index := 6 } = 0 ∧ w.deductible last { index := 5 } = 0 ∧
    w.deductible last { index := 7 } = 20000000 := by decide
-- (f): electing to treat it as the parent's 2025 loss, the parent uses it in 2026.
def we : WindUp := { w with electPreceding := true }
example : we.lossYear last = 5 ∧ we.deductible last { index := 6 } = 20000000 := by decide
-- The election does not move a loss for a parent year that began before the winding-up.
example : we.lossYear biz = 2 := by decide

-- 88(1.2): a $90,000 net capital loss for the year ended June 30, 2024: indefinite, so still usable in 2043.
def ncl : Loss := { kind := .netCapital, yearEnd := 20240630, amount := 9000000 }
example : w.deductible ncl { index := 23 } = 9000000 := by decide
-- A limited partnership loss carries only forward.
def lpl : Loss := { kind := .limitedPartnership, yearEnd := 20260331, amount := 1000000 }
example : w.deductible lpl { index := 7 } = 1000000 := by decide

-- (e): control of the parent is acquired March 1, 2027. In 2027 and later: the 2022 business loss only against $150,000
-- of income from that business carried on for profit; nothing if it is not; a $100,000 property loss not at all; the
-- net capital loss not at all; a restricted farm loss unaffected.
def wc : WindUp := { w with controlAcquired := some 20270301 }
def prop : Loss := { kind := .otherSource, yearEnd := 20230630, amount := 10000000 }
def rfl' : Loss := { kind := .restrictedFarm, yearEnd := 20230630, amount := 500000 }
example : wc.deductible biz { index := 7, businessIncome := 15000000, forProfit := true } = 15000000 ∧
    wc.deductible biz { index := 7, businessIncome := 15000000, forProfit := false } = 0 ∧
    wc.deductible prop { index := 7 } = 0 ∧ wc.deductible ncl { index := 7 } = 0 ∧
    wc.deductible rfl' { index := 7 } = 500000 := by decide
-- In 2026, before the acquisition, the property loss is still deductible in full.
example : wc.deductible prop { index := 6 } = 10000000 := by decide
-- Business income above the loss: the whole loss.
example : wc.deductible biz { index := 8, businessIncome := 90000000, forProfit := true } = 40000000 := by decide

example : (explain w).conclusion = true := by decide

end Canteen.Tests.WindingUpLosses
