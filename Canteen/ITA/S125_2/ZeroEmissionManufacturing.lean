import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 125.2: the zero-emission technology manufacturing deduction

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.2.txt`):

**125.2(1) "zero-emission technology manufacturing profits"** A × B × C: the corporation's adjusted business income
(Reg. Part LII), times B, its ZETM cost of capital and labour over its total cost of capital and labour, times C, the
inverse of B if B is at least 0.9 (so all of it qualifies), otherwise 1.

**125.2(2)** It deducts from its tax (A × B) + (C × D): A is 7.5% for years beginning 2022 to 2031, then 5.625%, 3.75% and
1.875% for years beginning in 2032, 2033 and 2034, and nil after; B is the least of its ZETM profits, its adjusted
business income (without Reg. 5203) less, for a CCPC, its 125(1) small business amount, and its taxable income less that
amount, its aggregate investment income and its grossed-up foreign business tax credits; C is 4.5%, then 3.375%, 2.25%
and 1.125%; D, for a CCPC, is the lesser of its small business amount and its ZETM profits less B.

Rates are in units of 1/100,000; years by the calendar year in which they begin.
-/

namespace Canteen.ITA.ZeroEmissionManufacturing

structure Facts where
  /-- The calendar year in which the taxation year begins. -/
  beginsIn : Nat
  /-- Adjusted business income (Part LII), and as determined without Reg. 5203. -/
  adjustedBusinessIncome : Cents
  adjustedWithout5203 : Cents
  costOfCapital : Cents
  costOfLabour : Cents
  zetmCostOfCapital : Cents
  zetmCostOfLabour : Cents
  ccpc : Bool
  /-- The least of 125(1)(a) to (c), for a CCPC throughout the year. -/
  smallBusinessAmount : Cents := 0
  taxableIncome : Cents
  aggregateInvestmentIncome : Cents := 0
  /-- 126(2) credits times the relevant factor. -/
  foreignCreditsGrossed : Cents := 0
  deriving Repr

/-- "zero-emission technology manufacturing profits": A × B × C. -/
def Facts.profits (f : Facts) : Cents :=
  let d := f.zetmCostOfCapital + f.zetmCostOfLabour
  let e := f.costOfCapital + f.costOfLabour
  if e = 0 then 0 else if 9 * e ≤ 10 * d then f.adjustedBusinessIncome else f.adjustedBusinessIncome * d / e

def rateA (beginsIn : Nat) : Nat :=
  if beginsIn < 2022 then 0 else if beginsIn ≤ 2031 then 7500 else if beginsIn = 2032 then 5625
  else if beginsIn = 2033 then 3750 else if beginsIn = 2034 then 1875 else 0

def rateC (beginsIn : Nat) : Nat :=
  if beginsIn < 2022 then 0 else if beginsIn ≤ 2031 then 4500 else if beginsIn = 2032 then 3375
  else if beginsIn = 2033 then 2250 else if beginsIn = 2034 then 1125 else 0

def Facts.sbd (f : Facts) : Cents := if f.ccpc then f.smallBusinessAmount else 0

/-- (2) B: the general-rate profits. -/
def Facts.b (f : Facts) : Cents :=
  min (min f.profits (f.adjustedWithout5203 - f.sbd))
    (f.taxableIncome - (f.sbd + f.aggregateInvestmentIncome + f.foreignCreditsGrossed))

/-- (2) D: the small-business-rate profits of a CCPC. -/
def Facts.d (f : Facts) : Cents := if f.ccpc then min f.smallBusinessAmount (f.profits - f.b) else 0

def deduction (f : Facts) : Cents := (rateA f.beginsIn * f.b + rateC f.beginsIn * f.d) / 100000

/-! ## Results -/

private theorem below (d e : Nat) (h : ¬ 9 * e ≤ 10 * d) : d ≤ e := by omega

theorem profits_le (f : Facts) : f.profits ≤ f.adjustedBusinessIncome := by
  unfold Facts.profits
  dsimp only
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · rename_i h2
      apply Nat.div_le_of_le_mul
      rw [Nat.mul_comm (f.costOfCapital + f.costOfLabour)]
      exact Nat.mul_le_mul_left _ (below _ _ h2)

/-- At least 90% of costs in zero-emission manufacturing: all the adjusted business income qualifies. -/
theorem ninety (f : Facts) (h0 : f.costOfCapital + f.costOfLabour ≠ 0)
    (h : 9 * (f.costOfCapital + f.costOfLabour) ≤ 10 * (f.zetmCostOfCapital + f.zetmCostOfLabour)) :
    f.profits = f.adjustedBusinessIncome := by
  unfold Facts.profits
  dsimp only
  split
  · contradiction
  · rfl

private theorem bd (p b s : Nat) (hb : b ≤ p) : b + min s (p - b) ≤ p := by omega

private theorem lin (ra rc b d p : Nat) (ha : ra ≤ 7500) (hc : rc ≤ 7500) (h : b + d ≤ p) :
    ra * b + rc * d ≤ 7500 * p := by
  have h1 := Nat.mul_le_mul ha (Nat.le_refl b)
  have h2 := Nat.mul_le_mul hc (Nat.le_refl d)
  have h4 : 7500 * b + 7500 * d ≤ 7500 * p := by rw [← Nat.mul_add]; exact Nat.mul_le_mul_left _ h
  omega

theorem b_le (f : Facts) : f.b ≤ f.profits := Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

/-- B and D together never exceed the zero-emission profits. -/
theorem split_le (f : Facts) : f.b + f.d ≤ f.profits := by
  have hb := b_le f
  unfold Facts.d
  split
  · exact bd _ _ _ hb
  · simpa using hb

theorem non_ccpc (f : Facts) (h : f.ccpc = false) : f.d = 0 := by simp [Facts.d, h]

theorem expired (f : Facts) (h : 2035 ≤ f.beginsIn) : deduction f = 0 := by
  have ha : rateA f.beginsIn = 0 := by unfold rateA; repeat (first | split | rfl | omega)
  have hc : rateC f.beginsIn = 0 := by unfold rateC; repeat (first | split | rfl | omega)
  simp [deduction, ha, hc]

/-- At most 7.5% of the zero-emission profits. -/
theorem deduction_le (f : Facts) : deduction f ≤ 7500 * f.profits / 100000 := by
  have ha : rateA f.beginsIn ≤ 7500 := by unfold rateA; repeat (first | split | omega)
  have hc : rateC f.beginsIn ≤ 7500 := by unfold rateC; repeat (first | split | omega)
  exact Nat.div_le_div_right (lin _ _ _ _ _ ha hc (split_le f))

def explain (f : Facts) : Finding :=
  ⟨deduction f > 0, [⟨s!"Zero-emission technology manufacturing deduction: {formatCents (deduction f)} on {formatCents f.profits} of profits.",
    "ITA 125.2(2)"⟩], []⟩

end Canteen.ITA.ZeroEmissionManufacturing
