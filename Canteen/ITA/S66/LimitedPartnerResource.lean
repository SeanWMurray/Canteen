import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 66.8: a limited partner's resource expenses

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66.8.txt`):

**66.8(1)** A limited partner's shares of the partnership's Canadian oil and gas property, development and exploration
expenses and foreign resource and foreign exploration and development expenses for a fiscal period are limited to its
at-risk amount (96(2.2), as (3)(a.1) modifies it) less its share of investment tax credits (127(8) and the clean economy
credits) and of farming losses. **(b)** The excess reduces its shares in that order: property expenses first, then
development, then exploration, then each country's foreign resource expenses (in the order it specifies), then global
foreign expenses; **(c)** its shares are deemed to be what is left. **(2)** The reductions are added to its shares of
the same classes for the next fiscal period.

The shares, the at-risk amount and the credits and farming losses are given.
-/

namespace Canteen.ITA.LimitedPartnerResource

structure Shares where
  property : Cents := 0
  development : Cents := 0
  exploration : Cents := 0
  /-- Each country's foreign resource expenses, in the order the partner specifies. -/
  countrySpecific : List Cents := []
  global : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The shares in the order of (b). -/
def Shares.ordered (s : Shares) : List Cents := [s.property, s.development, s.exploration] ++ s.countrySpecific ++ [s.global]

def Shares.total (s : Shares) : Cents := s.ordered.sum

/-- (b): the reductions, applying the excess to each share in turn. -/
def reductions : Cents → List Cents → List Cents
  | _, [] => []
  | e, s :: ss => min e s :: reductions (e - min e s) ss

/-- (a): the excess of the shares over the at-risk amount less credits and farming losses. -/
def excess (s : Shares) (atRisk credits farmingLosses : Cents) : Cents := s.total - (atRisk - (credits + farmingLosses))

/-- Rebuild shares from a list in the order of (b). -/
def fromOrdered (s : Shares) (xs : List Cents) : Shares :=
  let n := s.countrySpecific.length
  { property := xs.getD 0 0, development := xs.getD 1 0, exploration := xs.getD 2 0,
    countrySpecific := (xs.drop 3).take n, global := xs.getD (3 + n) 0 }

/-- (b): the reductions, as shares. -/
def Shares.reduction (s : Shares) (atRisk credits farmingLosses : Cents) : Shares :=
  fromOrdered s (reductions (excess s atRisk credits farmingLosses) s.ordered)

/-- (c): the deemed shares. -/
def Shares.deemed (s : Shares) (atRisk credits farmingLosses : Cents) : Shares :=
  fromOrdered s (List.zipWith (· - ·) s.ordered (reductions (excess s atRisk credits farmingLosses) s.ordered))

/-- (2): the next period's shares, with this period's reductions added. -/
def Shares.carry (next reduced : Shares) : Shares :=
  { property := next.property + reduced.property, development := next.development + reduced.development,
    exploration := next.exploration + reduced.exploration,
    countrySpecific := List.zipWith (· + ·) next.countrySpecific reduced.countrySpecific ++
      (reduced.countrySpecific.drop next.countrySpecific.length),
    global := next.global + reduced.global }

def explain (s : Shares) (atRisk credits farming : Cents) : Finding :=
  let c := formatCents
  ⟨excess s atRisk credits farming > 0, [⟨s!"Resource expense shares of {c s.total} against an at-risk amount of {c atRisk}: " ++
    s!"{c (excess s atRisk credits farming)} deferred to the next fiscal period.", "ITA 66.8(1), (2)"⟩], []⟩

/-! ## Truths -/

private theorem step (e s t : Nat) : min e s + min (e - min e s) t = min e (s + t) := by omega

/-- (b): the reductions total the lesser of the excess and the shares. -/
theorem reductions_sum : ∀ (e : Cents) (xs : List Cents), (reductions e xs).sum = min e xs.sum
  | e, [] => by simp [reductions]
  | e, x :: xs => by
    simp only [reductions, List.sum_cons]
    rw [reductions_sum]; exact step e x xs.sum

private theorem fits (t a cf : Nat) (h : t + cf ≤ a) : t ≤ a - cf := by omega

/-- No reduction for a partner fully at risk. -/
theorem fully_at_risk (s : Shares) (a c f : Cents) (h : s.total + (c + f) ≤ a) : excess s a c f = 0 := by
  unfold excess; exact Nat.sub_eq_zero_of_le (fits _ _ _ h)

/-- What is reduced is never more than the shares. -/
theorem reduced_le (s : Shares) (a c f : Cents) : (reductions (excess s a c f) s.ordered).sum ≤ s.total := by
  rw [reductions_sum]; exact Nat.min_le_right _ _

end Canteen.ITA.LimitedPartnerResource
