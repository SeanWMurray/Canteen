import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg400.ProvincialAllocation
import Canteen.ITA.S181.TaxableCapital

/-!
# The prescribed proportion of taxable capital employed in Canada: Regulation 8601

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-8601.txt`):

**8601** For 181.2(1), the prescribed proportion of a corporation's taxable capital for a year is A × (B / C), where A
is its taxable capital (under Part I.3), B is the total of its taxable income earned in the year in each province under
Part IV of the Regulations, or that would be earned in a province if all its permanent establishments in Canada were
in a province (for an airline corporation, as if it had an establishment in every province and Regulation 407(1)(a) and
(b) were read without "in Canada"), and C is its taxable income for the year; a corporation with nil taxable income is
deemed for this section to have a taxable income of $1,000.

So taxable capital is employed in Canada in the proportion that the taxable income allocated to its Canadian permanent
establishments is of its taxable income. The establishments, their revenue and wages are given (Regulation 402); for an
airline corporation the amount B is given.
-/

namespace Canteen.ITA.PrescribedProportion

open Canteen

/-- $1,000, the deemed taxable income when it is nil. -/
def deemedIncome : Cents := 100000

structure Facts where
  /-- A: taxable capital under Part I.3. -/
  taxableCapital : Cents
  /-- C before the deeming: the year's taxable income. -/
  taxableIncome : Cents
  /-- The permanent establishments, in Canada and abroad, with revenue and wages (Regulation 402). -/
  establishments : List ProvincialAllocation.Establishment
  /-- An airline corporation's amount B, computed under its special reading. -/
  airlineB : Option Cents := none
  deriving Repr

/-- C, with nil taxable income deemed to be $1,000. -/
def Facts.c (f : Facts) : Cents := if f.taxableIncome = 0 then deemedIncome else f.taxableIncome

/-- The places in Canada where it has permanent establishments. -/
def Facts.canadianPlaces (f : Facts) : List Nat :=
  ((f.establishments.filter (·.canadian)).map (·.place)).eraseDups

/-- B: the taxable income earned in the provinces (and in Canada outside them, as if in a province). -/
def Facts.b (f : Facts) : Cents :=
  match f.airlineB with
  | some b => b
  | none => (f.canadianPlaces.map (ProvincialAllocation.allocate f.c f.establishments)).sum

/-- A × (B / C). -/
def Facts.proportion (f : Facts) : Cents := f.taxableCapital * f.b / f.c

/-- The proportion in basis points, as `TaxableCapital` takes it. -/
def Facts.basisPoints (f : Facts) : Nat := min 10000 (f.b * 10000 / f.c)

/-- The 181.2 facts with the prescribed proportion computed. -/
def withProportion (t : TaxableCapital.Facts) (f : Facts) : TaxableCapital.Facts :=
  { t with canadianBp := f.basisPoints }

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨decide (f.proportion = f.taxableCapital),
    [⟨s!"Taxable capital {c f.taxableCapital} × income earned in the provinces {c f.b} / taxable income {c f.c} = " ++
      s!"{c f.proportion} employed in Canada.", "ITR 8601"⟩],
    ["the establishments", "their revenue and wages", "an airline's amount B"]⟩

/-! ## Truths -/

/-- C is never nil. -/
theorem c_pos (f : Facts) : 0 < f.c := by
  unfold Facts.c deemedIncome
  split
  · decide
  · exact Nat.pos_of_ne_zero ‹_›

/-- Nil taxable income is treated as $1,000. -/
theorem nil_income (f : Facts) (h : f.taxableIncome = 0) : f.c = 100000 := by simp [Facts.c, h, deemedIncome]

/-- A corporation with a single Canadian permanent establishment employs all its taxable capital in Canada. -/
theorem single_establishment (f : Facts) (e : ProvincialAllocation.Establishment) (he : f.establishments = [e])
    (hc : e.canadian = true) (ha : f.airlineB = none) : f.proportion = f.taxableCapital := by
  have hb : f.b = f.c := by
    have hp : f.canadianPlaces = [e.place] := by simp [Facts.canadianPlaces, he, hc, List.eraseDups]; rfl
    simp only [Facts.b, ha, hp, he, List.map, List.sum_cons, List.sum_nil, Nat.add_zero]
    exact ProvincialAllocation.only_here f.c e [] (by simp)
  simp only [Facts.proportion, hb]
  exact Nat.mul_div_cancel _ (c_pos f)

/-- Never more than the taxable capital when B is at most C. -/
theorem proportion_le (f : Facts) (h : f.b ≤ f.c) : f.proportion ≤ f.taxableCapital := by
  unfold Facts.proportion
  calc f.taxableCapital * f.b / f.c ≤ f.taxableCapital * f.c / f.c := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    _ = f.taxableCapital := Nat.mul_div_cancel _ (c_pos f)

/-- No Canadian establishment and no airline amount: no capital employed in Canada. -/
theorem no_canadian (f : Facts) (h : ∀ e ∈ f.establishments, e.canadian = false) (ha : f.airlineB = none) :
    f.proportion = 0 := by
  have : f.canadianPlaces = [] := by
    simp only [Facts.canadianPlaces]
    rw [List.filter_eq_nil_iff.mpr (fun e he => by simp [h e he])]
    rfl
  simp [Facts.proportion, Facts.b, ha, this]

/-- `explain` concludes whether all the taxable capital is employed in Canada. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = decide (f.proportion = f.taxableCapital) := rfl

end Canteen.ITA.PrescribedProportion
