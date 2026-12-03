import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S127.ScientificResearch

/-!
# Section 127(18) to (20), (10.7), (10.8), (11.1)(a), (b), 127(9) (e.1); paragraph 20(1)(hh): assistance applied to
# investment tax credits, and its repayment

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-18-20-10.7-10.8-11.1-20-1-hh.txt`):

**127(18)** Government or non-government assistance, or a contract payment, for scientific research and experimental
development that the taxpayer has received, is entitled to or can reasonably expect by its filing-due date reduces its
qualified expenditures for that work in the year, to the extent not applied in earlier years. **(19)** Where it exceeds
what was applied earlier, the recipient's own qualified expenditures for the work, and those of non-arm's length persons
performing it in years ending in the recipient's year, it reduces those persons' qualified expenditures. **(20)**
Otherwise, the recipient and a non-arm's length performer may agree to apply the lesser of an agreed amount and the
performer's qualified expenditures to reduce them.

**127(11.1)** For the investment tax credit, (a) capital cost excludes interest capitalized under section 21, and (b) is
reduced by assistance for the property that, when the return for the year of acquisition is filed, the taxpayer has
received, is entitled to or can reasonably expect (and is computed without 13(7.1) and (7.4)).

**127(9) "investment tax credit" (e.1)** The specified percentage of a repayment in the year, the 10 before or the 3
after, of assistance or a contract payment that reduced capital cost under (11.1)(b) or qualified expenditures under (18)
to (20). **127(10.7)** A repayment of assistance that reduced qualified expenditures under (18) to (20) for an earlier
year adds to the 127(10.1) amount the excess of what that amount would have been for the earlier year without the
reduction, to the extent repaid, over what it was. **(10.8)** Assistance so applied that was not received and ceased to be
reasonably expected is deemed repaid in that year.

**20(1)(hh)** A taxpayer deducts amounts repaid under a legal obligation of amounts included under 12(1)(x), or excluded
by 12(1)(x)(vi) or 12(2.2), that relate to an outlay or expense (not the cost of property, and not a resource expense)
that would have been deductible had it not been received.

The (10.7) amount reuses the SR&ED credit of `ScientificResearch`, with the repaid reduction restored to the earlier
year's current qualified expenditures.
-/

namespace Canteen.ITA.AssistanceRepayments

open ScientificResearch

/-! ## Applying assistance to qualified expenditures, 127(18) to (20) -/

structure Year where
  /-- The recipient's qualified expenditures for the work in the year, before (18). -/
  own : Cents
  /-- (19)(c), (20)(e): non-arm's length performers' qualified expenditures for the work, in their years ending in
  the recipient's year. -/
  related : Cents := 0
  /-- (20)(c), (d): the amount specified in an agreement with them. -/
  agreed : Cents := 0
  deriving Repr

structure Applied where
  own : Cents
  /-- (19). -/
  related : Cents
  /-- (20). -/
  transferred : Cents
  deriving Repr, DecidableEq

def Applied.total (a : Applied) : Cents := a.own + a.related + a.transferred

/-- One year, with `remaining` of the assistance not yet applied. -/
def applyYear (remaining : Cents) (y : Year) : Applied :=
  let own := min remaining y.own
  if remaining > y.own + y.related then ⟨own, y.related, 0⟩
  else ⟨own, 0, min (min y.agreed (remaining - own)) y.related⟩

/-- The assistance applied year by year. -/
def apply (assistance : Cents) : List Year → List Applied
  | [] => []
  | y :: ys => let a := applyYear assistance y; a :: apply (assistance - a.total) ys

def totals : List Applied → Cents
  | [] => 0
  | a :: as => a.total + totals as

/-! ## Investment tax credit capital cost, 127(11.1)(a), (b) -/

/-- The capital cost for the credit: without section 21 interest, less assistance received or expected. -/
def creditCapitalCost (capitalCost section21Interest assistance : Cents) : Cents :=
  capitalCost - section21Interest - assistance

/-! ## Repayments -/

/-- 127(10.8): assistance applied but not received, once it ceases to be reasonably expected, is deemed repaid. -/
def deemedRepaid (applied received : Cents) (stillExpected : Bool) : Cents :=
  if stillExpected then 0 else applied - received

/-- (e.1)(i): the specified percentage of a repayment of assistance that reduced capital cost. -/
def propertyRestored (percent : Nat) (repaid : Cents) : Cents := percent * repaid / 100

/-- (e.1)(iv): 15% (the (a.1) rate) of a repayment of assistance that reduced qualified expenditures. -/
def basicRestored (repaid : Cents) : Cents := 15 * repaid / 100

/-- 127(10.7): the earlier year's (10.1) amount recomputed with the repaid reduction restored, less what it was. -/
def enhancedRestored (c : Corporation) (y : ScientificResearch.Year) (reduction repaid : Cents) : Cents :=
  let r := min repaid reduction
  enhanced c { y with currentQualified := y.currentQualified + r } - enhanced c y

/-- 20(1)(hh). -/
structure Repayment where
  amount : Cents
  legalObligation : Bool := true
  /-- (i): the amount repaid was included under 12(1)(x). -/
  included : Bool := false
  /-- (ii): it was excluded by 12(1)(x)(vi) or 12(2.2), and relates to an outlay or expense that is not the cost of
  property or a resource expense, and that would have been deductible had it not been received. -/
  excluded : Bool := false
  propertyCost : Bool := false
  resource : Bool := false
  wouldBeDeductible : Bool := true
  deriving Repr

def Repayment.deduction (r : Repayment) : Cents :=
  if r.legalObligation && (r.included || (r.excluded && !r.propertyCost && !r.resource && r.wouldBeDeductible))
  then r.amount else 0

/-! ## Results -/

private theorem year_lemma (rem o rel ag : Nat) :
    (if rem > o + rel then min rem o + rel + 0 else min rem o + 0 + min (min ag (rem - min rem o)) rel) ≤ rem := by
  split <;> omega

theorem applyYear_le (rem : Cents) (y : Year) : (applyYear rem y).total ≤ rem := by
  have := year_lemma rem y.own y.related y.agreed
  unfold applyYear Applied.total
  split <;> simp_all

theorem applyYear_bounds (rem : Cents) (y : Year) :
    (applyYear rem y).own ≤ y.own ∧ (applyYear rem y).related + (applyYear rem y).transferred ≤ y.related := by
  unfold applyYear
  split
  · exact ⟨Nat.min_le_right _ _, Nat.le_of_eq (Nat.add_zero _)⟩
  · exact ⟨Nat.min_le_right _ _, by simp only [Nat.zero_add]; exact Nat.min_le_right _ _⟩

private theorem chain (t r s : Nat) (h1 : t ≤ r) (h2 : s ≤ r - t) : t + s ≤ r := by omega

/-- Assistance is applied at most once: over all the years, never more than the amount. -/
theorem applied_le : ∀ (a : Cents) (ys : List Year), totals (apply a ys) ≤ a
  | _, [] => Nat.zero_le _
  | a, y :: ys => chain _ _ _ (applyYear_le a y) (applied_le _ ys)

/-- (19): assistance beyond the recipient's and the related performers' expenditures reduces all of both. -/
theorem excess_reduces_all (rem : Cents) (y : Year) (h : rem > y.own + y.related) :
    applyYear rem y = ⟨y.own, y.related, 0⟩ := by
  have : min rem y.own = y.own := Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_le_of_lt (Nat.le_add_right _ _) h))
  simp [applyYear, h, this]

private theorem base_step (k n n' l r : Nat) (h1 : n ≤ n') (h2 : n' ≤ n + r) :
    min k (min n' l) ≤ min k (min n l) + r := by omega

private theorem base_step' (n n' l r : Nat) (_h1 : n ≤ n') (h2 : n' ≤ n + r) :
    min n' (min n' l) ≤ min n (min n l) + r := by omega

private theorem net_bounds (cq cap ti to sa r : Nat) :
    cq + cap + ti - to - sa ≤ cq + r + cap + ti - to - sa ∧ cq + r + cap + ti - to - sa ≤ cq + cap + ti - to - sa + r := by
  omega

private theorem rounding (b b' r : Nat) (h : b' ≤ b + r) : 20 * b' / 100 - 20 * b / 100 ≤ 20 * r / 100 + 1 := by omega

/-- 127(10.7): restoring the reduction never adds more than 20% of the repayment (to the cent). -/
theorem enhanced_restored_le (c : Corporation) (y : ScientificResearch.Year) (reduction repaid : Cents) :
    enhancedRestored c y reduction repaid ≤ 20 * min repaid reduction / 100 + 1 := by
  unfold enhancedRestored enhanced
  apply rounding
  have hn := net_bounds y.currentQualified y.capitalQualified y.transferredIn y.transferredOut y.superAllowance
    (min repaid reduction)
  unfold enhancedBase ScientificResearch.Year.net ScientificResearch.Year.pool
  dsimp only
  split
  · exact Nat.zero_le _
  · cases y.claim with
    | none => exact base_step' _ _ _ _ hn.1 hn.2
    | some k => exact base_step k _ _ _ _ hn.1 hn.2

private theorem limit_lemma (n n' l : Nat) (h1 : l ≤ n) (h2 : n ≤ n') :
    20 * min n' (min n' l) / 100 - 20 * min n (min n l) / 100 = 0 := by
  have a : min n' (min n' l) = l := by omega
  have b : min n (min n l) = l := by omega
  rw [a, b]; exact Nat.sub_self _

/-- An earlier year already at the expenditure limit gets nothing back under (10.7): the repayment earns only the
(e.1) 15%. -/
theorem at_limit (c : Corporation) (y : ScientificResearch.Year) (reduction repaid : Cents) (hc : y.claim = none)
    (h : c.expenditureLimit ≤ y.net) : enhancedRestored c y reduction repaid = 0 := by
  unfold enhancedRestored enhanced enhancedBase
  have hn := net_bounds y.currentQualified y.capitalQualified y.transferredIn y.transferredOut y.superAllowance
    (min repaid reduction)
  unfold ScientificResearch.Year.net ScientificResearch.Year.pool at h
  dsimp only
  simp only [hc, Option.getD_none]
  unfold ScientificResearch.Year.net ScientificResearch.Year.pool
  split
  · exact Nat.sub_self _
  · exact limit_lemma _ _ _ h hn.1

/-- 127(10.8): assistance still expected is not deemed repaid; assistance received in full never is. -/
theorem deemed_none (applied received : Cents) (b : Bool) (h : applied ≤ received) :
    deemedRepaid applied received b = 0 := by
  unfold deemedRepaid; split
  · rfl
  · exact Nat.sub_eq_zero_of_le h

/-- 20(1)(hh): a repayment of assistance for the cost of property is not deductible unless it was included. -/
theorem property_cost (r : Repayment) (hi : r.included = false) (hp : r.propertyCost = true) : r.deduction = 0 := by
  simp [Repayment.deduction, hi, hp]

def explain (c : Corporation) (y : ScientificResearch.Year) (reduction repaid : Cents) : Finding :=
  ⟨true, [⟨s!"Repaying {formatCents repaid} of SR&ED assistance: {formatCents (basicRestored (min repaid reduction))} under (e.1) and {formatCents (enhancedRestored c y reduction repaid)} under 127(10.7).",
    "ITA 127(9) \"investment tax credit\" (e.1), 127(10.7)"⟩], []⟩

end Canteen.ITA.AssistanceRepayments
