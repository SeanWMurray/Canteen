import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 142.4 and 142.5; Regulations 9203(2) and 9204(5), (6): a financial institution's debt obligations

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-142.4-142.5-ITR-9203-9204.txt`):

**142.5(1), (2)** A financial institution includes the profit, or deducts the loss, on disposing of mark-to-market
property, and at each year end is deemed to dispose of what it holds at fair market value and reacquire it at that
cost: so its income from such property is its change in value each year.

**142.4** Its other specified debt obligations are on income account, but a gain or loss on their disposition (**(6)**:
proceeds less the tax basis and the transition amount) is (**(4)**) recognized now only to the extent of its *current
amount* (**(7)**: the part due to a change in the debtor's credit quality, and for a loss only as claimed), the
*residual portion* (**(8)**) being spread over later years "in accordance with prescribed rules". **(1)** The tax basis is
its cost plus amounts included in income for it (accrued interest, amortized discount), less amounts deducted (amortized
premium) and payments received. **(5)** Indexed and prescribed obligations, and dispositions on the transfer of a
business, recognize the whole gain or loss at once.

**Reg. 9203(2)** The residual portion is allocated to each year as A × B/C: the days of the year in the period from the
disposition to the earlier of the obligation's amortization date and 20 years later, over that period's days. **9204(5),
(6)** What is left is allocated to the year the institution stops carrying on the business, or stops being a financial
institution.

Amounts are signed (losses negative). The allocations are cumulative proportions less the proportion to the year
before, so they add up to the residual exactly. Integer division rounds toward zero.

The amortization date, prescribed obligations and the rest of Part XCII are `ResidualAmortization`.
-/

namespace Canteen.ITA.FinancialInstitutionDebt

/-! ## Mark-to-market property, 142.5 -/

/-- 142.5(1), (2): the income for each year from mark-to-market property: its value at the end (or the proceeds) less
its value at the start (the cost, or the last year end). -/
def markToMarket : Int → List Int → List Int
  | _, [] => []
  | start, v :: vs => (v - start) :: markToMarket v vs

/-! ## Specified debt obligations, 142.4 -/

/-- 142.4(1) "tax basis": cost, plus amounts included for it, less amounts deducted and payments received. -/
def taxBasis (cost included deducted payments : Int) : Int := max 0 (cost + included - deducted - payments)

/-- 142.4(6): the gain (positive) or loss (negative). -/
def gainOrLoss (proceeds basis transition : Int) : Int := proceeds - (basis + transition)

/-- 142.4(7), (8): the current amount (given), and the residual portion. -/
def residual (gain current : Int) : Int := gain - current

/-- 20 years of days, the longest proration period. -/
def twentyYears : Nat := 7305

/-- Reg. 9203(2): the residual portion allocated to the years from the disposition, given the days to the amortization
date and each year's days in the period. -/
def allocate (residualPortion : Int) (daysToAmortization : Nat) (yearDays : List Nat) : List Int :=
  let c := min daysToAmortization twentyYears
  let rec go (used : Nat) : List Nat → List Int
    | [] => []
    | d :: ds =>
      let u := min (used + d) c
      (residualPortion * u / c - residualPortion * used / c) :: go u ds
  go 0 yearDays

/-- Reg. 9204(5), (6): the institution stops carrying on the business, or stops being a financial institution, in the
`n`th year: what is left of the residual portion is allocated to that year. -/
def accelerate (residualPortion : Int) (allocations : List Int) (n : Nat) : List Int :=
  (allocations.take n) ++ [residualPortion - (allocations.take n).sum]

/-- 142.4(4), (5): the amounts recognized in the year of disposition and the later years. -/
def recognized (gain transition current : Int) (wholeNow : Bool) (allocations : List Int) : List Int :=
  if wholeNow then [transition + gain] else
  match allocations with
  | [] => [transition + current]
  | a :: rest => (transition + current + a) :: rest

def explain (gain current : Int) : Finding :=
  ⟨true, [⟨s!"A gain of {gain} on a specified debt obligation: {current} now, {residual gain current} spread over its term (cents).",
    "ITA 142.4(4)-(8); ITR 9203(2)"⟩], []⟩

/-! ## Truths -/

/-- 142.5: over any run of years, the income from mark-to-market property is its final value (or proceeds) less its
original cost. -/
theorem mark_total : ∀ (start : Int) (vs : List Int) (last : Int), vs.getLast? = some last →
    (markToMarket start vs).sum = last - start
  | _, [], _, h => by simp at h
  | s, [v], l, h => by simp at h; subst h; simp [markToMarket]
  | s, v :: w :: ws, l, h => by
    have ih := mark_total v (w :: ws) l (by simpa using h)
    simp only [markToMarket, List.sum_cons] at ih ⊢
    omega

/-- Reg. 9203(2): the allocations over a period that reaches the amortization date add up to the residual portion. -/
theorem allocate_go_sum (r : Int) (c : Nat) : ∀ (used : Nat) (ds : List Nat), used ≤ c → c ≤ used + ds.sum →
    (allocate.go r c used ds).sum = r * c / c - r * used / c
  | used, [], hu, h => by
    simp only [List.sum_nil, Nat.add_zero] at h
    have : used = c := Nat.le_antisymm hu h
    subst this; simp [allocate.go]
  | used, d :: ds, hu, h => by
    simp only [allocate.go, List.sum_cons]
    have hm : min (used + d) c ≤ c := Nat.min_le_right _ _
    rcases Nat.le_total (used + d) c with h1 | h1
    · rw [Nat.min_eq_left h1]
      have ih := allocate_go_sum r c (used + d) ds h1 (by simp only [List.sum_cons] at h; omega)
      rw [ih]; omega
    · rw [Nat.min_eq_right h1]
      have ih := allocate_go_sum r c c ds (Nat.le_refl _) (Nat.le_add_right _ _)
      rw [ih]; omega

/-- Reg. 9203(2): over years covering the whole period, the residual portion is allocated exactly. -/
theorem allocate_sum (r : Int) (d : Nat) (ys : List Nat) (hd : 0 < d) (hcov : min d twentyYears ≤ ys.sum) :
    (allocate r d ys).sum = r := by
  unfold allocate; simp only
  rw [allocate_go_sum r _ 0 ys (Nat.zero_le _) (by omega)]
  have hpos : 0 < min d twentyYears := Nat.lt_min.mpr ⟨hd, by decide⟩
  have hc : ((min d twentyYears : Nat) : Int) ≠ 0 := by exact_mod_cast Nat.pos_iff_ne_zero.mp hpos
  simp [Int.mul_ediv_cancel _ hc]

/-- Reg. 9204(5), (6): with acceleration, the whole residual portion is recognized. -/
theorem accelerate_total (r : Int) (as : List Int) (n : Nat) : (accelerate r as n).sum = r := by
  simp [accelerate]; omega

/-- 142.4(5): recognized at once, the whole gain is in the year. -/
theorem whole_now (g t c : Int) (as : List Int) : recognized g t c true as = [t + g] := by simp [recognized]

end Canteen.ITA.FinancialInstitutionDebt
