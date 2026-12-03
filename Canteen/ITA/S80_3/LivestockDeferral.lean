import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 80.3: livestock and bees in drought and flood regions

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80.3.txt`):

**80.3(1) "breeding herd"** A − (B − C): the taxpayer's breeding animals in a farming business (deer, elk and similar
grazing ungulates, cattle, bison, goats, sheep and horses over 12 months old kept for breeding), less the breeding
heifers that have not calved (B) to the extent they exceed C, the lesser of B and half the cows that have calved.
"breeding bee stock" is a reasonable estimate of the breeding bees in an industry-standard unit.

**80.3(2), (3)** An amount for the forced destruction of livestock under statutory authority included in farming income
may be deducted, up to that amount, and the deduction is income of the next year.

**80.3(4), (4.1)** Farming in a prescribed drought region or region of flood or excessive moisture at any time in the
year, with the breeding herd (or breeding bee stock) at the end of the year at most 85% of that at the beginning, the
taxpayer may deduct up to (A − B) × C: A, the sale proceeds of breeding animals (or bees) less the 20(1)(n) reserve on
them; B, the deductions for acquiring breeding animals (or bees); C, 30% if the herd or stock at the end exceeds 70% of
that at the beginning, otherwise 90%.

**80.3(5)** The deduction may be included in a later year by election, and what remains is income of the earliest of
(a) the first year beginning after the period (or continuous periods) for which the region is prescribed, (b) the first
later year at the end of which the taxpayer is non-resident without a fixed place of business in Canada, and (c) the year
of death.

**80.3(6)** (2), (4) and (4.1) do not apply for the year of death or a year at the end of which the taxpayer is
non-resident without a fixed place of business in Canada.

**80.3(7)** The bee stock is measured in the same unit at the end of the year as at the beginning.

Herds are counted in half-animals, so that C (half the cows) is exact.
-/

namespace Canteen.ITA.LivestockDeferral

structure Herd where
  /-- A: all breeding animals held in the business. -/
  breedingAnimals : Nat
  /-- B: female bovine cattle among them that have not given birth to calves. -/
  heifers : Nat
  /-- Female bovine cattle among them that have given birth to calves. -/
  cows : Nat
  deriving Repr

/-- "breeding herd", in half-animals: 2A − (2B − min(2B, cows)). -/
def Herd.halves (h : Herd) : Nat :=
  2 * h.breedingAnimals - (2 * h.heifers - min (2 * h.heifers) h.cows)

structure Year where
  /-- Whether the region was prescribed (drought, or flood or excessive moisture) at any time in the year. -/
  prescribed : Bool
  /-- (4): the breeding herd at the beginning and end of the year, in half-animals (or, for (4.1), the bee stock in the
  same unit, (7)). -/
  start : Nat
  finish : Nat
  /-- A(a): included for sales of breeding animals (or bees) in the year. -/
  sales : Cents
  /-- A(b): the 20(1)(n) reserve deducted on those sales. -/
  reserve : Cents := 0
  /-- B: deducted for acquiring breeding animals (or bees). -/
  acquisitions : Cents := 0
  /-- (6): died in the year, or non-resident at its end without a fixed place of business in Canada. -/
  excluded : Bool := false
  deriving Repr

/-- (4) and (4.1): the reduction to 85% or less of the herd or stock. -/
def Year.reduced (y : Year) : Bool := 100 * y.finish ≤ 85 * y.start

/-- C: 30% if the end exceeds 70% of the beginning, otherwise 90%. -/
def Year.rate (y : Year) : Nat := if 100 * y.finish > 70 * y.start then 30 else 90

/-- (4), (4.1): the most that may be deducted. -/
def Year.maxDeferral (y : Year) : Cents :=
  if y.prescribed && y.reduced && !y.excluded then (y.sales - y.reserve - y.acquisitions) * y.rate / 100 else 0

/-- (2): the most that may be deducted for a forced destruction. -/
def forcedMax (included : Cents) (excluded : Bool) : Cents := if excluded then 0 else included

structure Later where
  /-- (5): the amount elected to be included this year. -/
  elect : Cents := 0
  /-- (5)(a): the first year beginning after the prescribed period ends. -/
  periodOver : Bool := false
  /-- (5)(b): non-resident at its end without a fixed place of business in Canada. -/
  nonResident : Bool := false
  /-- (5)(c): the year of death. -/
  died : Bool := false
  deriving Repr

def Later.forced (l : Later) : Bool := l.periodOver || l.nonResident || l.died

/-- (5): the deferred amount brought into income, year by year after the deduction. -/
def recapture (remaining : Cents) : List Later → List Cents
  | [] => []
  | l :: ls =>
    if l.forced then remaining :: recapture 0 ls
    else min l.elect remaining :: recapture (remaining - min l.elect remaining) ls

/-! ## Results -/

private theorem k1 (r s : Nat) (h : s ≤ 0) : r + s ≤ r := by omega
private theorem k2 (r e s : Nat) (h : s ≤ r - e) (he : e ≤ r) : e + s ≤ r := by omega
private theorem k3 (r s : Nat) (h : s ≤ 0) : r + s = r := by omega
private theorem k4 (r e s : Nat) (h : s = r - e) (he : e ≤ r) : e + s = r := by omega

private theorem sub_sub_le (a b c : Nat) : a - b - c ≤ a := Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- At most 90% of the proceeds of sale. -/
theorem maxDeferral_le (y : Year) : y.maxDeferral ≤ y.sales * 90 / 100 := by
  unfold Year.maxDeferral
  split
  · apply Nat.div_le_div_right
    apply Nat.mul_le_mul (sub_sub_le _ _ _)
    unfold Year.rate; split <;> decide
  · exact Nat.zero_le _

/-- A herd above 85% of its starting size: nothing. -/
theorem not_reduced (y : Year) (h : y.reduced = false) : y.maxDeferral = 0 := by
  simp [Year.maxDeferral, h]

/-- (6): nothing in the year of death or of leaving Canada. -/
theorem excluded (y : Year) (h : y.excluded = true) : y.maxDeferral = 0 ∧ forcedMax y.sales y.excluded = 0 := by
  simp [Year.maxDeferral, forcedMax, h]

/-- Outside a prescribed region: nothing. -/
theorem unprescribed (y : Year) (h : y.prescribed = false) : y.maxDeferral = 0 := by
  simp [Year.maxDeferral, h]

/-- A heifer counts only to the extent it exceeds half the cows: never more than the animals. -/
theorem halves_le (h : Herd) : h.halves ≤ 2 * h.breedingAnimals := Nat.sub_le _ _

/-- (5): never more than the deduction is brought back. -/
theorem recapture_le (r : Cents) (ls : List Later) : (recapture r ls).sum ≤ r := by
  induction ls generalizing r with
  | nil => exact Nat.zero_le _
  | cons l ls ih =>
    unfold recapture
    split
    · simp only [List.sum_cons]
      exact k1 _ _ (ih 0)
    · simp only [List.sum_cons]
      exact k2 _ _ _ (ih (r - min l.elect r)) (Nat.min_le_right l.elect r)

/-- (5): once one of (a) to (c) is reached, all of it has been brought back. -/
theorem recapture_all (r : Cents) (ls : List Later) (h : ∃ l ∈ ls, l.forced = true) : (recapture r ls).sum = r := by
  induction ls generalizing r with
  | nil => simp at h
  | cons l ls ih =>
    unfold recapture
    split
    · simp only [List.sum_cons]
      exact k3 _ _ (recapture_le 0 ls)
    · rename_i hf
      simp only [List.sum_cons]
      have h' : ∃ l ∈ ls, l.forced = true := by
        obtain ⟨m, hm, hmf⟩ := h
        cases List.mem_cons.mp hm with
        | inl e => subst e; simp [hmf] at hf
        | inr i => exact ⟨m, i, hmf⟩
      exact k4 _ _ _ (ih (r - min l.elect r) h') (Nat.min_le_right l.elect r)

def explain (y : Year) : Finding :=
  ⟨y.maxDeferral > 0, [⟨s!"Breeding stock sold in a prescribed region with the herd reduced: up to {formatCents y.maxDeferral} deferred.", "ITA 80.3(4)"⟩], []⟩

end Canteen.ITA.LivestockDeferral
