import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The personal support worker tax credit (122.93)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.93.txt`):

**122.93(1)** An *eligible personal support worker* is employed as a personal support worker for an eligible health
care establishment (a hospital, nursing, residential or community care facility for the elderly, home health care
establishment or similar regulated establishment), ordinarily giving one-on-one care as directed by a regulated health
care professional or health organization, with main duties of helping with daily living and mobility. *Yearly eligible
remuneration* is employment income from that work (before section 8 deductions and the 81(1)(a) exemption) in a
province other than Newfoundland and Labrador, the Northwest Territories and British Columbia, certified by the
employer. **(2)** For a taxation year beginning after 2025 and ending before 2031, an eligible personal support worker
who files a return and claims is deemed to have paid on account of tax the lesser of $1,100 and 5% of yearly eligible
remuneration. **(3)** A bankrupt's taxation year is the calendar year, combining the remuneration of both returns.
**(4)** A legal representative's return counts as the worker's. **(5)** Employers must certify the remuneration.

The facts about the worker's duties, the establishment and the employer's certification are given.
-/

namespace Canteen.ITA.PersonalSupportWorker

open Canteen

inductive Province where
  | newfoundland
  | northwestTerritories
  | britishColumbia
  | other
  deriving Repr, DecidableEq

/-- Employment income from personal support work in one province, and whether the employer certified it. -/
structure Earnings where
  province : Province
  amount : Cents
  certified : Bool
  deriving Repr, DecidableEq

structure Facts where
  /-- The year the taxation year begins in, and the year it ends in. -/
  begins : Nat
  ends : Nat
  eligibleWorker : Bool
  filed : Bool
  claimed : Bool
  earnings : List Earnings
  deriving Repr, DecidableEq

def excludedProvince : Province → Bool
  | .newfoundland | .northwestTerritories | .britishColumbia => true
  | .other => false

/-- (1): yearly eligible remuneration. -/
def yearlyEligible (f : Facts) : Cents :=
  ((f.earnings.filter (fun e => !excludedProvince e.province && e.certified)).map Earnings.amount).sum

/-- (2): the credit. -/
def credit (f : Facts) : Cents :=
  if f.eligibleWorker && f.filed && f.claimed && decide (2025 < f.begins) && decide (f.ends < 2031) then
    min 110000 (yearlyEligible f * 5 / 100)
  else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨credit f > 0,
    [⟨s!"Yearly eligible remuneration is {c (yearlyEligible f)}.", "ITA 122.93(1)"⟩,
     ⟨s!"The credit is {c (credit f)}, the lesser of $1,100 and 5% of it.", "ITA 122.93(2)"⟩],
    ["the worker's duties", "the establishment", "the employer's certification"]⟩

/-! ## Truths -/

/-- The credit never exceeds $1,100. -/
theorem credit_le (f : Facts) : credit f ≤ 110000 := by
  unfold credit
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- No credit for a taxation year ending after 2030. -/
theorem sunset (f : Facts) (h : 2031 ≤ f.ends) : credit f = 0 := by
  have hn : ¬ f.ends < 2031 := Nat.not_lt.mpr h
  simp [credit, hn]

/-- Work in British Columbia never counts. -/
theorem bc_excluded (f : Facts) (a : Cents) (c : Bool) :
    yearlyEligible { f with earnings := ⟨.britishColumbia, a, c⟩ :: f.earnings } = yearlyEligible f := by
  simp [yearlyEligible, excludedProvince]

/-- `explain` concludes a credit exactly when there is one. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = decide (credit f > 0) := rfl

end Canteen.ITA.PersonalSupportWorker
