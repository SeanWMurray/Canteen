import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 110.1(1)(a), (c) and (d): a corporation's charitable, cultural and ecological gifts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.1-1-a.txt` and
`statute/ITA-110.1-1.1-6.txt`):

**110.1(1)(a)** In computing taxable income, a corporation deducts the eligible amounts of its gifts to
qualified donees made in the year or the five preceding years, up to the lesser of its income for the
year and 0.75A + 0.25(B + C + D): A its income for the year; B the taxable capital gains on gifts of
property made in the year (in proportion to the eligible amount over the proceeds); C taxable capital
gains for the year under 40(1.01) on earlier dispositions; D recapture on gifts of depreciable property
of the year, up to the gain over capital cost (in the same proportion). **(c)** It also deducts, with no limit, the
eligible amounts of its gifts of certified cultural property to designated institutions in the year or the five
preceding years, and **(d)** of certified ecologically sensitive land (or covenants, easements or servitudes on it) to
eligible donees in the year or the 10 preceding years.

B, C and D are given. Gifts are used oldest first, so the earliest expire last; what is unused carries
forward, a gift no more than five years. **110.1(1.1)** A gift is deducted only to the extent not deducted before, and (b) earlier years' gifts first (each gift's
unused amount is carried here). **110.1(1.2)** After control of the corporation is acquired, no gift it made before is
deductible (nor, (b), a gift of property acquired under an arrangement expecting the acquisition of control and the
gift: a fact). **110.1(2.1), (3)** The designation of proceeds of a gift of capital property is as for individuals
(`GiftDesignation`), and **(6)** 118.1(13) to (20) apply to corporations, with their own unlisted shares as non-qualifying
securities (`NonQualifyingSecurities`, `OptionsToDonees`).

The certifications are facts. Control acquired is given as a taxation year: gifts of earlier years are cut off, and a gift
of that year is the caller's to place before or after. (b) is repealed. 110.1(2), (4), (5), (7) and (10) to (18)
(receipts, partnership gifts, ecological values, options, returned property) are in `CorporateGiftRules`.
-/

namespace Canteen.ITA.CorporateDonations

structure Gift where
  /-- The taxation year (as a calendar year) in which it was made. -/
  year : Nat
  /-- Its eligible amount, less any part deducted in an earlier year. -/
  unused : Cents
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  taxationYear : Nat
  /-- A: income for the year. -/
  income : Cents
  /-- B, C, D, in taxable (or recaptured) amounts. -/
  giftGains : Cents := 0
  gains40_1_01 : Cents := 0
  giftRecapture : Cents := 0
  gifts : List Gift
  /-- (c): gifts of certified cultural property to designated institutions. -/
  culturalGifts : List Gift := []
  /-- (d): gifts of certified ecologically sensitive land to eligible donees. -/
  ecologicalGifts : List Gift := []
  /-- 110.1(1.2): the taxation year in which control was acquired, if it was, at or before this one. -/
  controlAcquired : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- 110.1(1.2)(a): not made before an acquisition of control. -/
def afterControl (f : Facts) (g : Gift) : Bool := match f.controlAcquired with
  | some y => y ≤ g.year
  | none => true

/-- Made in the year or the `n` preceding years (and not cut off by 110.1(1.2)). -/
def inWindow (f : Facts) (n : Nat) (g : Gift) : Bool :=
  g.year ≤ f.taxationYear && f.taxationYear ≤ g.year + n && afterControl f g

/-- (a): charitable gifts of the year and the five preceding years. -/
def available (f : Facts) : List Gift := f.gifts.filter (inWindow f 5)

def availableTotal (f : Facts) : Cents := ((available f).map (·.unused)).sum

/-- (c), (d): cultural gifts of the year and five preceding years, and ecological gifts of the year and ten preceding,
deducted without limit. -/
def uncapped (f : Facts) : Cents :=
  ((f.culturalGifts.filter (inWindow f 5)).map (·.unused)).sum + ((f.ecologicalGifts.filter (inWindow f 10)).map (·.unused)).sum

/-- The limit: the lesser of income and 0.75A + 0.25(B + C + D). -/
def limit (f : Facts) : Cents :=
  min f.income ((75 * f.income + 25 * (f.giftGains + f.gains40_1_01 + f.giftRecapture)) / 100)

/-- (a): the charitable part of the deduction. -/
def charitableDeduction (f : Facts) : Cents := min (availableTotal f) (limit f)

/-- 110.1(1)(a), (c), (d): the deduction. -/
def deduction (f : Facts) : Cents := charitableDeduction f + uncapped f

/-- What carries forward: the available charitable gifts not deducted (those over five years old expire). -/
def carriedForward (f : Facts) : Cents := availableTotal f - charitableDeduction f

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [
    ⟨s!"Gifts of the year and the five before: {c (availableTotal f)}. The limit is the lesser of income, {c f.income}, " ++
      s!"and 75% of it plus 25% of the gains on gifts, {c (limit f)}.", "ITA 110.1(1)(a)"⟩,
    ⟨s!"{c (deduction f)} is deducted; {c (carriedForward f)} carries forward.", "ITA 110.1(1)(a)"⟩], []⟩

/-! ## Truths -/

/-- Never more than the corporation's income. -/
theorem charitable_le_income (f : Facts) : charitableDeduction f ≤ f.income :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- Without cultural or ecological gifts, never more than income. -/
theorem deduction_le_income (f : Facts) (hu : uncapped f = 0) : deduction f ≤ f.income := by
  unfold deduction; rw [hu, Nat.add_zero]; exact charitable_le_income f

/-- (c), (d): cultural and ecological gifts are deducted in full. -/
theorem uncapped_le (f : Facts) : uncapped f ≤ deduction f := Nat.le_add_left _ _

/-- Without gains on gifts, never more than 75% of income. -/
theorem three_quarters (f : Facts) (h : f.giftGains + f.gains40_1_01 + f.giftRecapture = 0) :
    charitableDeduction f ≤ 75 * f.income / 100 := by
  have h1 : charitableDeduction f ≤ limit f := Nat.min_le_right _ _
  have h2 : limit f ≤ 75 * f.income / 100 := by
    unfold limit; rw [h, Nat.mul_zero, Nat.add_zero]; exact Nat.min_le_right _ _
  exact Nat.le_trans h1 h2

/-- What is deducted and what carries forward make up the gifts available. -/
theorem deducted_plus_carried (f : Facts) : charitableDeduction f + carriedForward f = availableTotal f :=
  Nat.add_sub_cancel' (Nat.min_le_left _ _)

/-- 110.1(1.2): after control is acquired, gifts of earlier years give no deduction. -/
theorem control_cuts_off (f : Facts) (y : Nat) (h : f.controlAcquired = some y) (hg : ∀ g ∈ f.gifts, g.year < y) :
    availableTotal f = 0 := by
  unfold availableTotal available
  rw [List.filter_eq_nil_iff.mpr (fun g hm => by simp [inWindow, afterControl, h]; have := hg g hm; omega)]
  rfl

end Canteen.ITA.CorporateDonations
