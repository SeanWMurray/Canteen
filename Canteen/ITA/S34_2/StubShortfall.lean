import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The income shortfall adjustment for a designated stub period accrual: 34.3

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-34.3.txt`):

**34.3(1)** "base year": the corporation's preceding year in which a fiscal period of a qualifying partnership began
that ends in this year. "qualifying partnership": one whose fiscal period began in a preceding year and ends in this
one, for which the corporation had to compute an adjusted stub period accrual for that preceding year. "actual stub
period accrual": (A − B) × C/D − E, A and B the corporation's share of the income and taxable capital gains, and of the
losses and allowable capital losses, of the partnership's last fiscal period that began in the base year (the
allowable capital losses only up to the taxable capital gains), C the days in both the base year and that period, D
the days in the period, E the qualified resource expense designated for the base year. "income shortfall adjustment":
(A − B) × C × D, A the lesser of the actual stub period accrual and the base year's adjusted stub period accrual with F
(the amount designated to reduce it) nil, B the amount 34.2(2) included for the base year, C the days from the end of
the base year to the end of this year, D the average daily rate under Regulation 4301(a).

**34.3(2)** (3) applies where the corporation designated an F amount for the base year and, if it has qualifying
transitional income, this year is after its first year to which 34.2(17) applies. **(3)** It includes A + 0.50 ×
(A − B): A the total of its income shortfall adjustments; B the lesser of A and the total of 25% of each positive
adjustment computed with the description of B (the amount included) nil.

So a corporation that designates its stub accrual down pays interest at the prescribed rate on what it left out, and a
penalty of half that interest on any shortfall beyond 25% of the real accrual. The shares, days, rate and amounts are
given; the adjusted stub period accrual with F nil comes from `StubPeriodAccrual`. Each partnership's amounts are
rounded down to the cent. A negative total is nil (257).
-/

namespace Canteen.ITA.StubShortfall

open Canteen

structure Partnership where
  /-- The actual stub period accrual's A and B (after the allowable capital loss limit), C, D and E. -/
  shareIncome : Cents
  shareLosses : Cents := 0
  daysInBaseYear : Nat
  daysInPeriod : Nat
  resourceExpense : Cents := 0
  /-- The base year's adjusted stub period accrual with F nil, and the amount 34.2(2) included. -/
  accrualWithoutF : Int
  included : Cents
  /-- F: the amount designated to reduce the base year's accrual. -/
  designated : Cents
  /-- Days from the end of the base year to the end of this year. -/
  days : Nat
  /-- Regulation 4301(a): the prescribed annual rate, in basis points. -/
  rateBp : Nat
  deriving Repr, DecidableEq, Inhabited

/-- 34.3(1) "actual stub period accrual". -/
def Partnership.actual (p : Partnership) : Int :=
  ((p.shareIncome : Int) - p.shareLosses) * p.daysInBaseYear / p.daysInPeriod - p.resourceExpense

/-- 34.3(1) "income shortfall adjustment" A: the lesser of the two accruals. -/
def Partnership.a (p : Partnership) : Int := min p.actual p.accrualWithoutF

/-- Interest at the daily rate: amount × days × rate / (10,000 × 365). -/
def interest (amount : Int) (days rateBp : Nat) : Int := amount * days * rateBp / 3650000

/-- 34.3(1) "income shortfall adjustment". -/
def Partnership.adjustment (p : Partnership) : Int := interest (p.a - p.included) p.days p.rateBp

/-- (3) B: 25% of the adjustment computed with nothing included, if positive. -/
def Partnership.safe (p : Partnership) : Int := max 0 (interest p.a p.days p.rateBp) * 25 / 100

/-- (2): an F amount was designated, and (b) the transitional condition is met. -/
def applies (ps : List Partnership) (afterTransition : Bool := true) : Bool :=
  ps.any (fun p => decide (0 < p.designated)) && afterTransition

def totalA (ps : List Partnership) : Int := (ps.map Partnership.adjustment).sum
def totalB (ps : List Partnership) : Int := min (totalA ps) (ps.map Partnership.safe).sum

/-- (3): A + 0.50 × (A − B), nil if negative. -/
def inclusion (ps : List Partnership) (afterTransition : Bool := true) : Cents :=
  if applies ps afterTransition then (totalA ps + (totalA ps - totalB ps) / 2).toNat else 0

/-- The penalty part, 0.50 × (A − B). -/
def penalty (ps : List Partnership) : Int := (totalA ps - totalB ps) / 2

def explain (ps : List Partnership) (afterTransition : Bool := true) : Finding :=
  let c := formatCents
  ⟨inclusion ps afterTransition > 0, [
    if applies ps afterTransition then
      ⟨s!"Income shortfall adjustments of {c (totalA ps).toNat}, plus half the excess over {c (totalB ps).toNat}: " ++
        s!"{c (inclusion ps afterTransition)} included.", "ITA 34.3(1), (3)"⟩
    else ⟨"No amount was designated to reduce a stub period accrual, so there is no adjustment.", "ITA 34.3(2)"⟩],
    []⟩

/-! ## Truths -/

/-- (2): without a designation, nothing is included. -/
theorem no_designation (ps : List Partnership) (b : Bool) (h : ∀ p ∈ ps, p.designated = 0) : inclusion ps b = 0 := by
  have : applies ps b = false := by
    simp only [applies, Bool.and_eq_false_iff]; left
    simp only [List.any_eq_false, decide_eq_true_eq]
    intro p hp; rw [h p hp]; exact Nat.lt_irrefl 0
  simp [inclusion, this]

/-- The penalty is never negative: B is at most A. -/
theorem penalty_nonneg (ps : List Partnership) : 0 ≤ penalty ps := by
  unfold penalty totalB
  have : min (totalA ps) (ps.map Partnership.safe).sum ≤ totalA ps := Int.min_le_left _ _
  omega

/-- What is included is at least the interest itself. -/
theorem inclusion_ge (ps : List Partnership) (h : applies ps = true) : (totalA ps).toNat ≤ inclusion ps := by
  unfold inclusion; simp only [h, ↓reduceIte]
  have := penalty_nonneg ps
  unfold penalty at this
  omega

end Canteen.ITA.StubShortfall
