import Canteen.ITA.S117_1.Indexation
import Canteen.Core.Finding

/-!
# Section 122.51: the refundable medical expense supplement

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.51.txt`):

**122.51(1) "eligible individual"** for a year: an individual (not a trust) (a) resident in Canada throughout the year (or
until death), (b) 18 or over by the end of the year, and (c) with at least $2,500 of income from employment (without
6(1)(f)), businesses carried on actively, and the Wage Earner Protection Program.

**122.51(2)** Where a return is filed for an eligible individual, A − B is deemed paid on account of tax: A the lesser of
(a) $1,000 and (b) the total of (i) (0.25/C) × D, C the appropriate percentage and D the 118.2(1) credit (so 25% of the
medical expenses the credit is computed on), and (ii) 25% of the section 64 deduction; B 5% of the excess of adjusted
income (122.6: with the spouse or common-law partner) over $21,663.

The dollar amounts are indexed under 117.1 (`Indexation`): $1,000 from 2006, $21,663 from 2005, and $2,500 from 1999,
which reproduce the CRA figures for 2024 and 2025 as recalled (unconfirmed). The amount the credit is computed on (the
(B − C) + D of 118.2(1)), the section 64 deduction, adjusted income and the income in (c) are given. Rounded down to the
cent. Returns under 70(2), 104(23)(d), 128(2)(e) and 150(4) are left out by the caller.
-/

namespace Canteen.ITA.MedicalSupplement

open Indexation (Specified)

def maximum : Specified := ⟨"122.51(2) A (a)", 1000, 2006⟩
def threshold : Specified := ⟨"122.51(2) B (b)", 21663, 2005⟩
def minimumIncome : Specified := ⟨"122.51(1) \"eligible individual\" (c)", 2500, 1999⟩

structure Facts where
  year : Nat
  residentThroughout : Bool := true
  age18 : Bool := true
  /-- (c): income from employment, active businesses and the Wage Earner Protection Program. -/
  earnedIncome : Cents
  /-- D / C: the amount the 118.2(1) credit is computed on ((B − C) + D). -/
  medicalBase : Cents
  /-- (2) A (b)(ii): the section 64 disability supports deduction. -/
  section64 : Cents := 0
  /-- B (a): adjusted income (122.6), with the spouse or common-law partner. -/
  adjustedIncome : Cents
  deriving Repr, DecidableEq, Inhabited

def eligible (f : Facts) : Bool :=
  f.residentThroughout && f.age18 && match minimumIncome.cents f.year with
    | some m => decide (m ≤ f.earnedIncome)
    | none => false

/-- A: the lesser of the maximum and 25% of the medical base and of the section 64 deduction. -/
def paraA (f : Facts) : Cents :=
  min ((maximum.cents f.year).getD 0) ((25 * f.medicalBase + 25 * f.section64) / 100)

/-- B: 5% of adjusted income over the threshold. -/
def paraB (f : Facts) : Cents := 5 * (f.adjustedIncome - (threshold.cents f.year).getD 0) / 100

/-- 122.51(2): the supplement. -/
def supplement (f : Facts) : Cents := if eligible f then paraA f - paraB f else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨supplement f > 0, [
    if eligible f then
      ⟨s!"A quarter of the medical expenses claimed, up to {c ((maximum.cents f.year).getD 0)}: {c (paraA f)}; less 5% of adjusted income over " ++
        s!"{c ((threshold.cents f.year).getD 0)}, {c (paraB f)}: a refundable supplement of {c (supplement f)}.", "ITA 122.51(2)"⟩
    else ⟨"Not an eligible individual (resident, 18, and enough earned income): no supplement.", "ITA 122.51(1)"⟩], []⟩

/-! ## Truths -/

/-- 2024 and 2025: the indexed amounts. -/
theorem amounts : (maximum.forYear 2024, threshold.forYear 2024, minimumIncome.forYear 2024,
    maximum.forYear 2025, threshold.forYear 2025, minimumIncome.forYear 2025) =
    (some 1464, some 32419, some 4275, some 1504, some 33294, some 4390) := by decide +kernel

/-- Never more than the year's maximum. -/
theorem supplement_le (f : Facts) : supplement f ≤ (maximum.cents f.year).getD 0 := by
  unfold supplement; split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _)
  · exact Nat.zero_le _

/-- At or below the threshold, the full A. -/
theorem below_threshold (f : Facts) (he : eligible f = true) (h : f.adjustedIncome ≤ (threshold.cents f.year).getD 0) :
    supplement f = paraA f := by
  have : f.adjustedIncome - (threshold.cents f.year).getD 0 = 0 := Nat.sub_eq_zero_of_le h
  simp [supplement, he, paraB, this]

end Canteen.ITA.MedicalSupplement
