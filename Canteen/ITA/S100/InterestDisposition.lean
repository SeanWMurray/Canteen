import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 100(2) to (5): disposing of a partnership interest

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-100-2-5.txt`):

**100(2)** The gain from disposing of a partnership interest includes, besides the 40(1) gain, the excess of
the 53(2) deductions in its adjusted cost base immediately before over its cost and the 53(1) additions.
**(2.1)** On an amalgamation, a predecessor's partnership interest passing to a new corporation to which it
was not related is disposed of at its adjusted cost base, and acquired at that cost.

**100(3)** Where, because of an individual's death, a taxpayer acquires an interest in a partnership (not
one 98.1 applies to) and is not, and does not become, a member: (a) it acquires a right to receive
partnership property, not a partnership interest, (b) at a cost equal to the deceased's proceeds under
70(5)(a) or 70(6)(d), and (c) section 43 does not apply to it.

**100(4)** The capital loss on a partnership interest is reduced by the total by which its share of the
partnerships' losses on shares they hold would be reduced under 112(3.1), were their fiscal periods to
end then and the shares disposed of at value.

**100(5)** A taxpayer who, after disposing of a partnership interest (or after acquiring a 100(3) right), pays
an amount it is legally obliged to pay that would have been a contribution of capital (53(1)(e)(iv)) were
it still a member, has a capital loss of that amount.

The adjusted cost base under 54 is never negative: the 40(1) gain is computed on a nil base, and the
negative part is added by 100(2). The 100(4) reduction (from 112(3.1), whose partnership rules are not
encoded) is given. A capital loss is never reduced below nil.
-/

namespace Canteen.ITA.InterestDisposition

structure Facts where
  proceeds : Cents
  /-- Outlays and expenses of the disposition. -/
  outlays : Cents := 0
  /-- (b)(i): the interest's cost, for its adjusted cost base. -/
  cost : Cents
  /-- (b)(ii): the 53(1) additions. -/
  additions : Cents := 0
  /-- (a): the 53(2) deductions. -/
  deductions : Cents := 0
  /-- 100(4): the 112(3.1) reduction of the share of the partnerships' losses on shares. -/
  stopLoss : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The adjusted cost base under 54, nil if the deductions exceed the cost and additions. -/
def acb (f : Facts) : Cents := (f.cost + f.additions) - f.deductions

/-- 100(2): the excess of the deductions over the cost and additions. -/
def negative (f : Facts) : Cents := f.deductions - (f.cost + f.additions)

/-- 40(1)(a): the gain on the nil-or-positive base. -/
def gain40 (f : Facts) : Cents := f.proceeds - (acb f + f.outlays)

/-- 100(2): the gain. -/
def gain (f : Facts) : Cents := gain40 f + negative f

/-- 40(1)(b) and 100(4): the loss, less the stop-loss reduction. A negative cost leaves no loss. -/
def loss (f : Facts) : Cents := if negative f > 0 then 0 else ((acb f + f.outlays) - f.proceeds) - f.stopLoss

/-- 100(3): an heir who is not and does not become a member. -/
structure Inherited where
  /-- 98.1 applied to the interest immediately before the death. -/
  residual : Bool := false
  /-- The heir is, or becomes by the acquisition, a member. -/
  member : Bool := false
  /-- The deceased's proceeds under 70(5)(a) or 70(6)(d). -/
  deceasedProceeds : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 100(3)(a): what the heir holds is a right to receive partnership property. -/
def Inherited.isRight (i : Inherited) : Bool := !i.residual && !i.member

/-- 100(3)(b): its cost. -/
def Inherited.cost (i : Inherited) : Option Cents := if i.isRight then some i.deceasedProceeds else none

/-- 100(5): a payment after leaving. -/
structure Payment where
  amount : Cents
  /-- (a), (b): after disposing of the interest (or acquiring a 100(3) right). -/
  afterDisposition : Bool := true
  /-- (c): it would have been a 53(1)(e)(iv) contribution of capital, were the taxpayer a member. -/
  capitalContribution : Bool := true
  /-- (d): paid under a legal obligation. -/
  legallyObliged : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Payment.capitalLoss (p : Payment) : Cents :=
  if p.afterDisposition && p.capitalContribution && p.legallyObliged then p.amount else 0

/-- 100(2.1): the predecessor's proceeds on an amalgamation with an unrelated new corporation. -/
def amalgamationProceeds (acbBefore : Cents) (related : Bool) : Option Cents := if related then none else some acbBefore

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨gain f > 0, [
    ⟨s!"Adjusted cost base: cost {c f.cost} plus additions {c f.additions} less deductions {c f.deductions}: {c (acb f)}.", "ITA 53(1), (2); 54"⟩,
    ⟨s!"Gain on proceeds of {c f.proceeds} less outlays of {c f.outlays}: {c (gain40 f)}" ++
      (if negative f > 0 then s!", plus the {c (negative f)} by which the deductions exceed the cost and additions: {c (gain f)}." else "."),
      "ITA 40(1)(a); 100(2)"⟩,
    ⟨s!"Capital loss: {c (loss f)}" ++ (if f.stopLoss > 0 then s!", after the {c f.stopLoss} stop-loss reduction." else "."), "ITA 40(1)(b); 100(4)"⟩], []⟩

/-! ## Truths -/

private theorem conserve' (p o c a d : Nat) (h : c + a ≤ d) (hp : o ≤ p) :
    ((p - ((c + a - d) + o) + (d - (c + a)) : Nat) : Int) = (p : Int) - o - ((c : Int) + a - d) := by omega

/-- 100(2): with a negative cost, the gain is the proceeds less outlays, less the (negative) cost: the excess
of deductions is taxed. -/
theorem negative_taxed (f : Facts) (h : f.cost + f.additions ≤ f.deductions) (hp : f.outlays ≤ f.proceeds) :
    (gain f : Int) = (f.proceeds : Int) - f.outlays - ((f.cost : Int) + f.additions - f.deductions) := by
  unfold gain gain40 negative acb
  exact conserve' _ _ _ _ _ h hp

/-- With a positive cost, the gain is the ordinary one. -/
theorem positive_cost (f : Facts) (h : f.deductions ≤ f.cost + f.additions) : negative f = 0 ∧ gain f = gain40 f := by
  have : negative f = 0 := Nat.sub_eq_zero_of_le h
  exact ⟨this, by simp [gain, this]⟩

/-- 100(4): the stop-loss never increases the loss. -/
theorem loss_le (f : Facts) : loss f ≤ loss { f with stopLoss := 0 } := by
  unfold loss
  by_cases h : negative f > 0
  · simp [h]
  · have h' : ¬ negative { f with stopLoss := 0 } > 0 := h
    simp only [h, h', ite_false, Nat.sub_zero]
    exact Nat.sub_le _ _

/-- A negative cost leaves no loss. -/
theorem no_loss_with_negative (f : Facts) (h : f.cost + f.additions < f.deductions) : loss f = 0 := by
  have : 0 < negative f := Nat.sub_pos_of_lt h
  simp [loss, this]

end Canteen.ITA.InterestDisposition
