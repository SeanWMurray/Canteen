import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The top-up tax credit (118(11))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118-11.txt`):

**118(11)** For a taxation year after 2024 and before 2031 an individual may deduct (A − B × C) × D: A is E + F, E the
credits deducted under 118(1), (2), (3), (10), 118.01, 118.041, 118.05 to 118.07, 118.2, 118.3, 118.5, 118.61,
118.62, 118.7, 118.8 and 118.9, and F the lesser of the donation credit and $200 × the appropriate percentage; B the
appropriate percentage; C the first bracket threshold of 117(2)(b) for the year; D 3.45% for 2025 and 7.14% otherwise.

The lowest rate fell to 14.5% for 2025 and 14% after, so credits are worth less; the top-up restores, for credits beyond
what tax in the first bracket could absorb, the value at 15% (0.5/14.5 ≈ 3.45%, 1/14 ≈ 7.14%). The credits and the
threshold are given.
-/

namespace Canteen.ITA.TopUpCredit

open Canteen

/-- The appropriate percentage, in tenths of a percent (14.5% for 2025, 14% after). -/
def appropriate (year : Nat) : Nat := if year = 2025 then 145 else 140

/-- D, in hundredths of a percent. -/
def factor (year : Nat) : Nat := if year = 2025 then 345 else 714

structure Facts where
  year : Nat
  /-- E: the listed credits deducted. -/
  credits : Cents
  /-- The donation credit deducted. -/
  donationCredit : Cents := 0
  /-- C: the first bracket threshold for the year. -/
  threshold : Cents
  deriving Repr, DecidableEq, Inhabited

/-- F. -/
def donationPart (f : Facts) : Cents := min f.donationCredit (20000 * appropriate f.year / 1000)

/-- A. -/
def creditTotal (f : Facts) : Cents := f.credits + donationPart f

/-- B × C. -/
def bracketTax (f : Facts) : Cents := appropriate f.year * f.threshold / 1000

/-- 118(11): the top-up. -/
def topUp (f : Facts) : Cents :=
  if 2024 < f.year && f.year < 2031 then (creditTotal f - bracketTax f) * factor f.year / 10000 else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨topUp f > 0,
    [⟨s!"Credits {c (creditTotal f)} against first-bracket tax {c (bracketTax f)}.", "ITA 118(11) A, B, C"⟩,
      ⟨s!"Top-up {c (topUp f)}.", "ITA 118(11)"⟩],
    ["the credits claimed", "the first bracket threshold"]⟩

/-! ## Truths -/

/-- Outside 2025 to 2030 there is nothing. -/
theorem outside (f : Facts) (h : f.year ≤ 2024 ∨ 2031 ≤ f.year) : topUp f = 0 := by
  unfold topUp; split
  · rename_i hc; simp at hc; omega
  · rfl

/-- Credits within first-bracket tax get no top-up. -/
theorem within_bracket (f : Facts) (h : creditTotal f ≤ bracketTax f) : topUp f = 0 := by
  simp [topUp, Nat.sub_eq_zero_of_le h]

/-- At most $200 of donation credit base counts. -/
theorem donation_cap (f : Facts) : donationPart f ≤ 20000 * appropriate f.year / 1000 := Nat.min_le_right _ _

/-- `explain` concludes a top-up exactly when there is one. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = decide (topUp f > 0) := rfl

end Canteen.ITA.TopUpCredit
