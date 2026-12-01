import Canteen.ITA.S117.Rates

/-!
# Section 118.1: the charitable donation credit

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-donations.txt`):

**"total charitable gifts"**: the eligible amounts of gifts to qualified donees made by the individual
(or spouse) in the year or the five preceding years, not yet deducted.

**"total gifts"**: the least of the total charitable gifts and, (ii) in the year of death and the year
before, the individual's income, or (iii) otherwise, the lesser of income and 0.75A + 0.25(B + C + D
− E): A the income; B the taxable capital gains on gifts (in proportion to the eligible amount); C
40(1.01) gains; D recapture on gifts of depreciable property; E [a reduction]; plus (c) the total cultural gifts
(certified cultural property given to a designated institution) and (d) the total ecological gifts (certified
ecologically sensitive land given to an approved donee), neither limited by income.

**118.1(3)** The credit is A × B + C × D + E × F: A the appropriate percentage (14%), B the lesser of
$200 and total gifts; C the highest individual percentage (33%), D the lesser of total gifts over
$200 and the amount taxable over the 117(2)(e) threshold; E 29%, F total gifts over $200 and D.

The gains and recapture in B to D are given, and E is nil. The cultural and ecological gifts (with their five-year
carryforward, and the certifications) are given as totals. The credit is rounded down to the cent.
The eligible amount and split receipting (248(30) to (33)) are in `EligibleAmount`. 118.1(5.4) to (7.1) are in `GiftDesignation`, and 118.1(4.1) to (5.2) (gifts on death) in `GiftsOnDeath`. 118.1(13) to (16) and (18) (non-qualifying
securities) are in `NonQualifyingSecurities`. 118.1(19), (21) to (24) are in `OptionsToDonees`. 118.1(25) to (27) are in `ReturnedProperty`. 118.1(8) to (12) and (17) are in `GiftRules`. 118.1(20) (financial institution) is a fact for 118.1(18).
-/

namespace Canteen.ITA.Donations

structure Facts where
  /-- "total charitable gifts": the year's gifts and those of the five preceding years not yet deducted. -/
  charitableGifts : Cents
  /-- The individual's income for the year. -/
  income : Cents
  /-- The amount taxable (taxable income) for 117(2). -/
  amountTaxable : Cents
  /-- The year of death or the year before. -/
  deathYear : Bool := false
  /-- B, C, D: taxable capital gains on gifts, 40(1.01) gains, and recapture on gifts. -/
  giftGains : Cents := 0
  brackets : Rates.Brackets := {}
  /-- 118.1(3) D(a): a trust other than a graduated rate estate or qualified disability trust. -/
  flatRateTrust : Bool := false
  /-- "total gifts" (c), (d): the total cultural gifts and total ecological gifts for the year. -/
  culturalGifts : Cents := 0
  ecologicalGifts : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "total gifts" (a): the charitable gifts, limited by income. -/
def limitedGifts (f : Facts) : Cents :=
  if f.deathYear then min f.charitableGifts f.income
  else min f.charitableGifts (min f.income ((3 * f.income + f.giftGains) / 4))

/-- "total gifts": (a), with (c) the cultural and (d) the ecological gifts, which no income limit reaches. -/
def totalGifts (f : Facts) : Cents := limitedGifts f + f.culturalGifts + f.ecologicalGifts

/-- 118.1(3) D: (b) the gifts above $200 matched by taxable income in the top bracket; (a) for a flat-rate
trust, all the gifts above $200. -/
def topSlice (f : Facts) : Cents :=
  if f.flatRateTrust then totalGifts f - 20000 else min (totalGifts f - 20000) (f.amountTaxable - f.brackets.fourth)

/-- 118.1(3): the credit. -/
def credit (f : Facts) : Cents :=
  (min 20000 (totalGifts f) * 1400 + topSlice f * 3300 + (totalGifts f - 20000 - topSlice f) * 2900) / 10000

/-- The gifts carried forward: those not within "total gifts" this year. -/
def carriedForward (f : Facts) : Cents := f.charitableGifts - limitedGifts f

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨credit f > 0, [
    ⟨s!"Total gifts for the year are {c (totalGifts f)} of {c f.charitableGifts} given" ++
      (if carriedForward f > 0 then s!"; {c (carriedForward f)} can be carried forward." else "."),
      "ITA 118.1(1) \"total gifts\""⟩,
    ⟨s!"The credit is 14% of the first $200, 33% of {c (topSlice f)} (matched by income in the top bracket), and 29% of the " ++
      s!"rest: {c (credit f)}.", "ITA 118.1(3)"⟩], []⟩

/-! ## Truths about the donation credit -/

/-- The charitable gifts counted never exceed the income for the year. -/
theorem limitedGifts_le_income (f : Facts) : limitedGifts f ≤ f.income := by
  unfold limitedGifts; split
  · exact Nat.min_le_right _ _
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- In the year of death, gifts up to all of the income count. -/
theorem death_year (f : Facts) (h : f.deathYear = true) (hg : f.charitableGifts ≤ f.income) : limitedGifts f = f.charitableGifts := by
  simp [limitedGifts, h, Nat.min_eq_left hg]

/-- Without cultural or ecological gifts, total gifts never exceed the income. -/
theorem totalGifts_le_income (f : Facts) (hc : f.culturalGifts = 0) (he : f.ecologicalGifts = 0) : totalGifts f ≤ f.income := by
  simp only [totalGifts, hc, he, Nat.add_zero]; exact limitedGifts_le_income f

/-- (c), (d): cultural and ecological gifts count in full, whatever the income. -/
private theorem le_add3 (a b c : Nat) : b + c ≤ a + b + c := by omega

theorem cultural_ecological_uncapped (f : Facts) : f.culturalGifts + f.ecologicalGifts ≤ totalGifts f :=
  le_add3 _ _ _

end Canteen.ITA.Donations
