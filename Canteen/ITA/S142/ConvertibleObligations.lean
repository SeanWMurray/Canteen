import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S142.DebtAccrual

/-!
# Convertible and amended specified debt obligations, and those held before the financial institution rules applied:
# Regulation 9103

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-9103.txt`):

**9103(1)** For 9102, if a specified debt obligation's terms let the holder exchange it for shares of the debtor or of a
corporation related to the debtor, (a) the right is disregarded, exercised or not, but (b) if 5% or more of the
obligation's cost is attributable to the right, the cost is deemed to be the cost less that part. **(3)** If the terms
are amended in a year to change the timing or amount of any later payment, the accrued returns for that year and later
years are redetermined under 9102 by a reasonable method that fully reflects the change. **(4)** For an obligation held
at the start of the first year 142.3(1) applied to it (the initial year), (a) the accrued return for the initial or a
later year excludes amounts already included in income for an earlier year, and (b) interest for a period before the
initial year that becomes receivable or is received in the initial or a later year, and would otherwise never be
included in income, is added to the accrued return to the extent it exceeds the part of the obligation's cost
reasonably attributable to it. **(5)** (Interest prepaid before November 1994: spent.)

The part of the cost attributable to the conversion right, the balance at the amendment, and the interest and cost
attributable to it are given. The redetermination in (3) spreads the remaining return (the new payments less the balance
at the amendment) by whatever reasonable method the taxpayer uses.
-/

namespace Canteen.ITA.ConvertibleObligations

open Canteen

/-- 9103(1): the cost used for 9102, given the part attributable to the exchange right. -/
def costFor9102 (cost rightPart : Cents) : Cents := if cost ≤ 20 * rightPart then cost - rightPart else cost

/-- 9103(1)(a): whether the right is simply disregarded (under 5% of cost). -/
def disregarded (cost rightPart : Cents) : Bool := decide (20 * rightPart < cost)

/-- 9103(3): the return still to be accrued after an amendment: the new payments less the balance (cost, plus return
already accrued, less payments already received) at the amendment. -/
def remainingReturn (balance : Int) (newPayments : List Int) : Int := newPayments.sum - balance

/-- The balance at the amendment. -/
def balanceAt (cost accrued paidBefore : Int) : Int := cost + accrued - paidBefore

/-- 9103(4)(a): the part of an accrued return not already included before the initial year. -/
def initialYearReturn (accrued includedBefore : Cents) : Cents := accrued - includedBefore

/-- 9103(4)(b): pre-initial-year interest added to the accrued return. -/
def preInitialInterest (otherwiseExcluded costAttributable : Cents) : Cents := otherwiseExcluded - costAttributable

def explain (cost rightPart : Cents) : Finding :=
  let c := formatCents
  let how := if disregarded cost rightPart then "under 5% of cost, so disregarded" else "5% or more of cost, so deducted"
  ⟨!disregarded cost rightPart, [
    ⟨s!"The exchange right ({c rightPart} of {c cost}) is {how}: cost for accrual {c (costFor9102 cost rightPart)}.",
      "ITR 9103(1)"⟩], []⟩

/-! ## Truths -/

/-- A right worth less than 5% of cost leaves the cost unchanged. -/
theorem small_right (cost r : Cents) (h : 20 * r < cost) : costFor9102 cost r = cost := by
  simp [costFor9102, Nat.not_le.mpr h]

/-- The cost for accrual never exceeds the actual cost. -/
theorem cost_le (cost r : Cents) : costFor9102 cost r ≤ cost := by
  unfold costFor9102; split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

private theorem amend_arith (c a p n : Int) : a + (n - (c + a - p)) = p + n - c := by omega

/-- After an amendment, the return accrued before it plus the return still to accrue is the total return on all the
payments, before and after the amendment: nothing is lost or counted twice. -/
theorem amended_total (cost accrued : Int) (before after : List Int) :
    accrued + remainingReturn (balanceAt cost accrued before.sum) after = DebtAccrual.totalReturn cost (before ++ after) := by
  simp only [remainingReturn, balanceAt, DebtAccrual.totalReturn, List.sum_append]
  exact amend_arith _ _ _ _

/-- Pre-initial-year interest never adds more than the interest itself. -/
theorem pre_initial_le (i c : Cents) : preInitialInterest i c ≤ i := Nat.sub_le _ _

/-- `explain` concludes whether the exchange right reduces the cost. -/
theorem explain_sound (cost r : Cents) : (explain cost r).conclusion = !disregarded cost r := rfl

end Canteen.ITA.ConvertibleObligations
