import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 66.21(3), (4) and the "global foreign resource limit": foreign resource expenses

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66.21.txt`):

**66.21(4)** A taxpayer resident in Canada throughout the year may deduct, for each country, up to (a) the greater of (i)
10% of its adjusted cumulative foreign resource expense (ACFRE) for the country and (ii) the least of 30% of it (all of
it if emigrating), its foreign resource income from the country (less the 66(4) deduction for sources there), and its
foreign resource income from all countries less its foreign resource losses and the 66(4) deduction; plus (b) the lesser
of the rest of the ACFRE and the part of its global foreign resource limit it designates for the country.

**"global foreign resource limit"** the lesser of (a) the 66(4)(b)(ii) amount (its foreign resource income base) less the
(a) amounts for all countries and the 66(4) deduction, and (b) 30% of all its ACFRE less the (a) amounts. **66.21(3)** A
negative pool (reductions over additions) for a country is income (59(3.2)(c.1)).

Per-country amounts are given. Percentages are rounded down to the cent.
-/

namespace Canteen.ITA.ForeignResource

structure Country where
  name : String
  /-- The adjusted cumulative foreign resource expense at year end. -/
  acfre : Cents
  /-- Foreign resource income from the country, and the 66(4) deduction applying to sources there. -/
  income : Cents := 0
  fedeHere : Cents := 0
  /-- (4)(b)(ii): the part of the global limit designated for this country. -/
  designated : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  countries : List Country
  /-- (4)(a)(ii)(D): foreign resource income and losses from all countries; the 66(4) deduction. -/
  totalIncome : Cents := 0
  totalLosses : Cents := 0
  fede : Cents := 0
  /-- "global foreign resource limit" (a)(i): the 66(4)(b)(ii) amount. -/
  base66_4 : Cents := 0
  emigrating : Bool := false
  deriving Repr, Inhabited

/-- (4)(a). -/
def paraA (f : Facts) (c : Country) : Cents :=
  max (c.acfre / 10)
    (min (if f.emigrating then c.acfre else 30 * c.acfre / 100)
      (min (c.income - c.fedeHere) (f.totalIncome - (f.totalLosses + f.fede))))

def totalA (f : Facts) : Cents := (f.countries.map (paraA f)).sum

/-- "global foreign resource limit". -/
def globalLimit (f : Facts) : Cents :=
  min (f.base66_4 - (totalA f + f.fede)) (30 * (f.countries.map (·.acfre)).sum / 100 - totalA f)

/-- The designations are valid if they total no more than the global limit. -/
def designationsValid (f : Facts) : Bool := decide ((f.countries.map (·.designated)).sum ≤ globalLimit f)

/-- 66.21(4): the deduction for a country. -/
def deduction (f : Facts) (c : Country) : Cents :=
  paraA f c + (if designationsValid f then min (c.acfre - paraA f c) c.designated else 0)

/-- 66.21(3): a negative pool is income. -/
def negative (additions reductions : Cents) : Cents := reductions - additions

def explain (f : Facts) (c : Country) : Finding :=
  let k := formatCents
  ⟨deduction f c > 0, [⟨s!"{c.name}: (a) {k (paraA f c)}, plus a designated {k (deduction f c - paraA f c)} of the global limit " ++
    s!"{k (globalLimit f)}: {k (deduction f c)}.", "ITA 66.21(4)"⟩], []⟩

/-! ## Truths -/

/-- At least 10% of the pool. -/
theorem floor (f : Facts) (c : Country) : c.acfre / 10 ≤ deduction f c :=
  Nat.le_trans (Nat.le_max_left _ _) (Nat.le_add_right _ _)

private theorem cap (a p d : Nat) (h : a ≤ p) : a + min (p - a) d ≤ p := by omega

/-- Never more than the pool. -/
theorem deduction_le (f : Facts) (c : Country) (h : paraA f c ≤ c.acfre) : deduction f c ≤ c.acfre := by
  unfold deduction; split
  · exact cap _ _ _ h
  · rw [Nat.add_zero]; exact h

/-- (a) never exceeds the pool when not emigrating. -/
theorem paraA_le (f : Facts) (c : Country) (he : f.emigrating = false) : paraA f c ≤ c.acfre := by
  unfold paraA
  rw [he]
  simp only [Bool.false_eq_true, ite_false]
  apply Nat.max_le.mpr
  constructor
  · exact Nat.div_le_self _ _
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.div_le_of_le_mul (by omega))

end Canteen.ITA.ForeignResource
