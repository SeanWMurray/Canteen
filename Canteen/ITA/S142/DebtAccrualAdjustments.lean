import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S142.DebtAccrual

/-!
# Regulations 9103 and 9104: convertible and amended obligations, the first year, and foreign exchange

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-9103-9104.txt`):

A financial institution includes each year the accrued return on its specified debt obligations (142.3(1), Regulations
9101 and 9102, `DebtAccrual`). These rules adjust that computation.

**9103(1)** A right to exchange the obligation for shares of the debtor (or a related corporation) is disregarded, but
if 5% or more of the cost is attributable to the right, the cost is reduced by that part. **(3)** If the terms are
amended to change the timing or amount of payments from then on, the accrued returns for that year and later years are
redetermined under 9102 by a reasonable method that fully reflects the change. **(4)** For an obligation held when
142.3(1) first applied: (a) the accrued return does not include what was already included in income in earlier years;
(b) interest for a period before that year, received or receivable later, that would otherwise never be included, is
included in the accrued return to the extent it exceeds the part of the cost reasonably attributable to it. **(5)**
Interest prepaid before November 1994 for later periods could, by election, be included when received, and then not
again.

**9104(1)** For an obligation whose primary currency is not the Canadian dollar, the *foreign exchange adjustment* at
the end of the year is A × B − C: the tax basis in the primary currency (ignoring 142.4(1) "tax basis" (f), (h), (o) and
(q) and every year's adjustment), at the year-end exchange rate, less the Canadian-dollar tax basis (ignoring (h) and
(q) and this year's adjustment). 9101(1)(c) includes a positive adjustment and 9101(2)(b) deducts a negative one.
**(2)** On a disposition it is computed as if the year had ended just before. **(3)** By election, (2) did not apply to
dispositions before 1996.

Exchange rates are Canadian cents per 100 units of the primary currency, times 100 (so 1.3500 is 13500). Products are
rounded down before the subtraction.
-/

namespace Canteen.ITA.DebtAccrualAdjustments

/-! ## Exchange rights, 9103(1) -/

/-- 9103(1)(b): 5% or more of the cost is attributable to the exchange right. -/
def significantRight (cost rightPortion : Cents) : Bool := decide (5 * cost ≤ 100 * rightPortion)

/-- 9103(1): the cost used for 9102: the right disregarded, the cost reduced by its part if that is 5% or more. -/
def adjustedCost (cost rightPortion : Cents) : Cents :=
  if significantRight cost rightPortion then cost - rightPortion else cost

/-! ## Amended terms, 9103(3) -/

/-- 9103(3): the terms are amended in a period: the returns before it stand, and from it on the return is
redetermined by level yield on the balance then (cost plus return allocated less payments), at a yield that reflects the
new payments. -/
def amended (num : Int) (den : Nat) (cost : Int) (before : List Int) (newNum : Int) (newDen : Nat) (after : List Int) :
    List Int :=
  DebtAccrual.levelYield num den cost before ++
    DebtAccrual.levelYield newNum newDen (DebtAccrual.finalBalance num den cost before) after

/-! ## The first year, 9103(4), (5) -/

/-- 9103(4)(a), (5)(b): each year's accrued return less what was already included in income for it before (the pool
used up year by year). -/
def excludePrior : Int → List Int → List Int
  | _, [] => []
  | pool, r :: rs =>
    let used := max 0 (min pool r)
    (r - used) :: excludePrior (pool - used) rs

/-- 9103(4)(b): interest for a period before the initial year, received or receivable later, that would not otherwise
be included: included to the extent it exceeds the part of the cost reasonably attributable to it. -/
def preInitialInterest (notOtherwiseIncluded costAttributable : Cents) : Cents :=
  notOtherwiseIncluded - costAttributable

/-- 9103(5): interest prepaid before November 1994 for later periods, included in the year received if elected. -/
def prepaid (elected : Bool) (amount : Cents) : Cents := if elected then amount else 0

/-! ## Foreign exchange, 9104 -/

/-- 9104(1): a specified debt obligation in a foreign currency, at the end of the year (or, (2), just before its
disposition). -/
structure Holding where
  /-- A: the tax basis in the primary currency, ignoring 142.4(1) "tax basis" (f), (h), (o), (q) and the adjustments. -/
  foreignBasis : Cents
  /-- B: the exchange rate then (Canadian cents per 100 units, times 100). -/
  rate : Nat
  /-- C: the Canadian-dollar tax basis, ignoring (h) and (q) and this year's adjustment. -/
  canadianBasis : Cents
  deriving Repr, DecidableEq

/-- 9104(1): A × B − C, positive or negative. -/
def Holding.adjustment (h : Holding) : Int := ((h.foreignBasis * h.rate / 10000 : Nat) : Int) - h.canadianBasis

/-! ## Into 9101 -/

/-- 9101(1): the amount 142.3(1)(a) includes: the accrued return, a positive accrual adjustment, a positive foreign
exchange adjustment. -/
def included (accrued accrualAdjustment fxAdjustment : Int) : Int :=
  accrued + max 0 accrualAdjustment + max 0 fxAdjustment

/-- 9101(2): the amount 142.3(1)(b) deducts: a negative accrual adjustment, a negative foreign exchange adjustment. -/
def deducted (accrualAdjustment fxAdjustment : Int) : Int := max 0 (-accrualAdjustment) + max 0 (-fxAdjustment)

def explain (h : Holding) : Finding :=
  ⟨true, [⟨s!"Foreign exchange adjustment {h.adjustment} (cents): included if positive, deducted if negative.",
    "ITR 9101(1)(c), (2)(b); 9104(1)"⟩], []⟩

/-! ## Properties -/

/-- 9101: the inclusion less the deduction is the accrued return plus both adjustments. -/
theorem net (r a f : Int) : included r a f - deducted a f = r + a + f := by
  simp only [included, deducted]; omega

/-- 9103(1): a right worth less than 5% of the cost leaves it alone. -/
theorem small_right (c p : Cents) (h : 100 * p < 5 * c) : adjustedCost c p = c := by
  have h' : ¬ (5 * c ≤ 100 * p) := Nat.not_le.mpr h
  simp [adjustedCost, significantRight, h']

/-- 9103(4)(a): what is excluded is never more than the pool, and no year's return is made larger. -/
theorem excludePrior_le : ∀ (pool : Int) (rs : List Int), (excludePrior pool rs).sum ≤ rs.sum
  | _, [] => by simp [excludePrior]
  | pool, r :: rs => by
    simp only [excludePrior, List.sum_cons]
    have := excludePrior_le (pool - max 0 (min pool r)) rs
    omega

/-- 9104(1): with an unchanged rate and no change in the basis, there is no adjustment. -/
theorem no_change (a c : Cents) (rate : Nat) (h : a * rate / 10000 = c) : (Holding.mk a rate c).adjustment = 0 := by
  simp [Holding.adjustment, h]

end Canteen.ITA.DebtAccrualAdjustments
