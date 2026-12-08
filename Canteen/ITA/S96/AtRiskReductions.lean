import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# A limited partner's at-risk room after credits, farm losses and resource expenses, and a transferee's cost:
# 96(2.1)(b)(ii) to (iv), (f), 96(2.3), 111(1)(e)(ii)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-96-2.1-2.3-111-1-e.txt`):

**96(2.1)** A limited partner's share of the partnership's losses from a business (other than farming) or property for
a fiscal period is deductible only up to (b) its at-risk amount at the end of the period less (ii) the investment tax
credits and the CCUS, clean technology, clean hydrogen, CTM and clean electricity credits the partnership adds to its
credits (127(8), 127.44(11), 127.45(8), 127.48(12), 127.49(8), 127.491(12)), (iii) its share of the partnership's
farming losses and (iv) its share of the partnership's foreign resource pool expenses, Canadian exploration,
development and oil and gas property expenses. The excess (c) is not deductible, (d) is not a non-capital loss, (e) is
the taxpayer's limited partnership loss if it is not a partnership, and (f) if it is a partnership, reduces its own
share of the loss instead. **96(2.3)** For 96(2.2), a limited partner that bought its interest from someone other
than the partnership computes its cost as the lesser of its actual cost and the transferor's adjusted cost base (not
below nil). **111(1)(e)** Limited partnership losses of earlier years are deductible only up to (i) the at-risk amount
at the end of the period less (ii) (A) the same credits, (B) its share of the period's losses from a business or
property (farming included) and (C) the same resource expenses.

So credits and resource expenses that flow out to the partner are taken off what it has at risk before losses are.
The at-risk amount (96(2.2)) is `Partnership.Member.atRisk`; here it is given, with the shares and the credits.
-/

namespace Canteen.ITA.AtRiskReductions

open Canteen

structure Period where
  /-- 96(2.2): the at-risk amount at the end of the fiscal period. -/
  atRisk : Cents
  /-- The share of the period's losses from a business other than farming, or from property. -/
  loss : Cents
  /-- (iii): the share of the period's farming losses. -/
  farmLoss : Cents := 0
  /-- (ii): the credits the partnership adds to the member's credits for the year. -/
  credits : Cents := 0
  /-- (iv): the share of the period's resource expenses. -/
  resourceExpenses : Cents := 0
  /-- (f): the member is itself a partnership. -/
  memberIsPartnership : Bool := false
  /-- 111(1)(e): limited partnership losses of earlier years not yet deducted. -/
  lossesCarried : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 96(2.1)(b): the at-risk amount less (ii) to (iv). -/
def Period.room (p : Period) : Cents := p.atRisk - (p.credits + p.farmLoss + p.resourceExpenses)

/-- 96(2.1): the loss deductible this year. -/
def Period.deductible (p : Period) : Cents := min p.loss p.room

/-- 96(2.1)(e): the limited partnership loss (nil for a partnership member). -/
def Period.limitedPartnershipLoss (p : Period) : Cents := if p.memberIsPartnership then 0 else p.loss - p.deductible

/-- 96(2.1)(f): a partnership member's own share of the loss, reduced by the excess. -/
def Period.partnershipShare (p : Period) : Cents := if p.memberIsPartnership then p.deductible else p.loss

/-- 111(1)(e): earlier limited partnership losses deductible this year. -/
def Period.carryforwardDeduction (p : Period) : Cents :=
  min p.lossesCarried (p.atRisk - (p.credits + (p.loss + p.farmLoss) + p.resourceExpenses))

/-- 96(2.3): a transferee's cost for the at-risk amount: the lesser of its cost and the transferor's adjusted cost
base (not below nil); where that cannot be determined, the 96(2.2)(c), (d) amounts given. -/
def transfereeCost (cost : Cents) (transferorACB : Option Int) (fallback : Cents) : Cents :=
  match transferorACB with
  | some acb => min cost (max acb 0).toNat
  | none => min cost fallback

def explain (p : Period) : Finding :=
  let c := formatCents
  ⟨p.deductible < p.loss, [
    ⟨s!"At risk {c p.atRisk}, less credits {c p.credits}, farm losses {c p.farmLoss} and resource expenses " ++
      s!"{c p.resourceExpenses}: room of {c p.room} for losses of {c p.loss}; {c p.deductible} deductible.",
      "ITA 96(2.1)(b)"⟩,
    if p.memberIsPartnership then
      ⟨s!"A partnership member: its share of the loss becomes {c p.partnershipShare}.", "ITA 96(2.1)(f)"⟩
    else ⟨s!"Limited partnership loss carried forward: {c p.limitedPartnershipLoss}.", "ITA 96(2.1)(e)"⟩,
    ⟨s!"Earlier limited partnership losses deducted: {c p.carryforwardDeduction}.", "ITA 111(1)(e)"⟩], []⟩

/-! ## Truths -/

/-- Nothing is lost: what is not deductible is carried forward (for a partner that is not a partnership). -/
theorem split (p : Period) (h : p.memberIsPartnership = false) : p.deductible + p.limitedPartnershipLoss = p.loss := by
  simp only [Period.limitedPartnershipLoss, h, Bool.false_eq_true, ↓reduceIte, Period.deductible]
  exact Nat.add_sub_cancel' (Nat.min_le_left _ _)

/-- Credits flowed out shrink the room: no more is deductible with them than without. -/
theorem credits_reduce (p : Period) (x : Cents) :
    ({ p with credits := p.credits + x } : Period).deductible ≤ p.deductible := by
  simp only [Period.deductible, Period.room]
  exact Nat.le_min.mpr ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _)
    (Nat.sub_le_sub_left (Nat.add_le_add_right (Nat.add_le_add_right (Nat.le_add_right _ _) _) _) _)⟩

/-- 96(2.3): never more than the cost paid. -/
theorem transferee_le (cost : Cents) (a : Option Int) (f : Cents) : transfereeCost cost a f ≤ cost := by
  cases a <;> simp [transfereeCost, Nat.min_le_left]

/-- 96(2.1)(f): a partnership member carries nothing forward. -/
theorem partnership_no_lpl (p : Period) (h : p.memberIsPartnership = true) : p.limitedPartnershipLoss = 0 := by
  simp [Period.limitedPartnershipLoss, h]

end Canteen.ITA.AtRiskReductions
