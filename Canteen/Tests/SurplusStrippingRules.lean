import Canteen.ITA.S84_1.SurplusStrippingRules

/-!
# Tests: 84(4.2), (4.3), (10), (11), 84.1(2.01), (2.1), (2.2), (3)

Constructed examples.
-/

namespace Canteen.Tests.SurplusStrippingRules

open Canteen Canteen.ITA Canteen.ITA.SurplusStrippingRules

-- 84(4.2): a bank's term preferred share whose paid-up capital is reduced by $500,000: a dividend; acquired outside its
-- ordinary course: not; by redemption: not.
def bankPref : PucReduction := { amount := 500000_00, termPreferredSfi := true }
example : bankPref.dividend = 500000_00 := by decide
example : ({ bankPref with ordinaryCourse := false } : PucReduction).dividend = 0 := by decide
example : ({ bankPref with otherwiseCovered := true } : PucReduction).dividend = 0 := by decide
-- (4.3): a guaranteed preferred share held by an industrial corporation: a dividend; an ordinary share: not.
example : ({ amount := 200000_00, guaranteed := true } : PucReduction).dividend = 200000_00 := by decide
example : ({ amount := 200000_00 } : PucReduction).dividend = 0 := by decide

-- 84(10): a public corporation with $3,000,000 of contributed surplus paid a $1,000,000 dividend with $400,000 of retained
-- earnings: $600,000 comes off, leaving $2,400,000 for 84(1)(c.3).
example : surplusFor_c3 3000000_00 [⟨1000000_00, 400000_00, 3000000_00⟩] = 2400000_00 := by decide
-- (11): acquiring a connected subsidiary's shares with $900,000 of paid-up capital for $100,000 of consideration and
-- crediting $1,500,000 to contributed surplus: only $800,000 counts.
example : connectedSurplus 1500000_00 900000_00 100000_00 = 800000_00 := by decide

-- 84.1(2.01): shares issued on incorporation, and shares reached through a non-arm's length chain: non-arm's length.
example : ({ issued := true } : Acquisition).nonArms = true ∧ ({ vestedThroughNonArms := true } : Acquisition).nonArms
    = true := by decide
example : ({} : Acquisition).nonArms = false := by decide

-- 84.1(2.1): a $1,000,000 gain on a sale to the son with a $600,000 reserve and a $150,000 deduction claimed, against a
-- $500,000 maximum without the reserve: the lesser of $900,000 and $1,000,000.
example : deemedExemption 600000_00 150000_00 500000_00 = 900000_00 := by decide
example : deemedExemption 600000_00 150000_00 300000_00 = 600000_00 := by decide

-- 84.1(2.2): the taxpayer with 20 votes, the spouse 15 and a holding company 10 (45 attributed), and seven unrelated
-- holders of 10, 8, 7, 6, 5, 5, 4 (100 in all): with the four largest (31), 76 controls.
def holders : List (Owner × Nat) :=
  [(.taxpayer, 20), (.minorChildOrSpouse, 15), (.controlledCorporation, 10), (.other, 10), (.other, 8), (.other, 7),
   (.other, 6), (.other, 5), (.other, 5), (.other, 4)]
example : taxpayerShares holders = 45 ∧ inControllingGroup holders = true := by decide
-- A taxpayer with 5 among twenty holders of 5: no group of fewer than six controls.
def spread : List (Owner × Nat) := (.taxpayer, 5) :: List.replicate 19 (.other, 5)
example : inControllingGroup spread = false := by decide

-- 84.1(3): $300,000 of 84(3) dividends on a redemption after a $250,000 84.1(1)(a) grind, $100,000 of which there would
-- have been anyway: $200,000 restored; with none anyway, the $250,000 grind caps it.
example : pucAddition 300000_00 100000_00 250000_00 = 200000_00 ∧ pucAddition 300000_00 0 250000_00 = 250000_00 := by
  decide

example : (explain holders).conclusion = true := by decide

end Canteen.Tests.SurplusStrippingRules
