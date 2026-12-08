import Canteen.ITA.S95.ParticipatingPercentage

/-!
# Tests: the participating percentage, 95(1) and Regulation 5904

Constructed examples.
-/

namespace Canteen.Tests.ParticipatingPercentage

open Canteen Canteen.ITA Canteen.ITA.ParticipatingPercentage

-- Canco (0) owns all 100 shares of Holdco (1), a foreign affiliate, which owns 60 of the 100 shares of Opco (2); each
-- has one class. For Canco's 100 Holdco shares, the participating percentage in Opco is 60%; for 10 of them, 6%.
def holdco : Corp := { name := "Holdco", classes := [{ issued := 100 }] }
def opco : Corp := { name := "Opco", classes := [{ issued := 100 }] }
def chain : Facts := { corps := [holdco, opco], holdings := [⟨1, 2, [60]⟩], shareCorp := 1, shares := 100,
                       affiliate := 2, fapi := 1000000_00 }
example : chain.simple = true := by decide
example : chain.participating = 600000 := by decide
example : { chain with shares := 10 }.participating = 60000 := by decide
-- Foreign accrual property income of $5,000: nil.
example : { chain with fapi := 5000_00 }.participating = 0 := by decide
-- The 91(1) inclusion on $1,000,000 at 60%.
example : ForeignAccrualPropertyIncome.inclusion { propertyIncome := 1000000_00 } (chain.holding default) =
    600000_00 := by decide

-- Opco now has 100 common shares, all held by Holdco, and 10 preferred shares, held directly by Canco. In the year it
-- paid $50,000 on the preferred and could be expected to distribute $450,000 of its net surplus increase on the common.
def opco2 : Corp := { name := "Opco", classes := [{ name := "common", issued := 100, expected := 450000_00 },
                                                  { name := "preferred", issued := 10, distributed := 50000_00 }] }
-- Holdco would receive that $450,000.
def holdco2 : Corp := { name := "Holdco", classes := [{ issued := 100, expected := 450000_00 }] }
def pref : Facts := { corps := [holdco2, opco2], holdings := [⟨1, 2, [100, 0]⟩], shareCorp := 2, shareClass := 1,
                      shares := 10, affiliate := 2, fapi := 1000000_00 }
-- Two classes: Regulation 5904. The preferred shares carry 10% (50,000 of 500,000), not the 100% that 95(4)'s largest
-- class proportion would give them.
example : pref.simple = false := by decide
example : pref.participating = 100000 := by decide
example : opco2.ordinaryDirect [0, 10] = 1000000 := by decide
-- Canco's Holdco shares carry the other 90%.
def common : Facts := { pref with shareCorp := 1, shareClass := 0, shares := 100 }
example : common.participating = 900000 := by decide

-- Of the $50,000 on the preferred, $30,000 is arrears of a cumulative dividend from earlier years: the preferred's
-- entitlement is $20,000, so 20,000 / 470,000.
def arrears : Facts := { pref with corps := [holdco2, { opco2 with classes := [{ issued := 100, expected := 450000_00 },
  { issued := 10, distributed := 50000_00, arrears := 30000_00 }] }] }
example : arrears.participating = 42553 := by decide

-- A loss year: no distributions and no net surplus increase. 5904(1)(c): the greater of retained earnings ($200,000)
-- and 25% of total assets ($1,000,000), split 30% to the preferred and 70% to the common.
def lossOpco : Corp := { name := "Opco", retainedEarnings := 200000_00, totalAssets := 4000000_00,
                         classes := [{ issued := 100, fallbackBp := 7000 }, { issued := 10, fallbackBp := 3000 }] }
example : lossOpco.fallback = 1000000_00 := by decide
example : { pref with corps := [holdco2, lossOpco] }.participating = 300000 := by decide

-- A single-class chain with a cross-holding (Opco owns 10 of Holdco's 110 shares) is not the simple case: Regulation
-- 5904 applies, which with one class gives the same direct percentages.
def holdco3 : Corp := { name := "Holdco", classes := [{ issued := 110, expected := 1 }] }
def opco3 : Corp := { name := "Opco", classes := [{ issued := 100, expected := 1 }] }
def loop : Facts := { chain with crossHolding := true, holdings := [⟨1, 2, [60]⟩, ⟨2, 1, [10]⟩],
                                 corps := [holdco3, opco3] }
example : loop.simple = false := by decide
example : loop.direct 1 2 = 600000 ∧ loop.direct 2 1 = 90909 ∧ loop.direct 0 1 = 909090 := by decide

example : (explain pref).conclusion = true := by decide

end Canteen.Tests.ParticipatingPercentage
