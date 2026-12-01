import Canteen.ITA.S85.TransferToCorporation
import Canteen.Core.Date

/-!
# Subsections 85(2) and (3): a partnership's property to a corporation, and the wind-up after

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-85-2-3.txt`):

**85(2)** Where (a) a partnership has disposed of partnership property to a taxable Canadian corporation for
consideration that includes shares of it, the property being (i) capital property (other than real
property, an option on it or an interest in it, if the partnership was not a Canadian partnership),
(ii) property described in 85(1.1)(c) to (f), or (iii) property that would be described in 85(1.1)(g)
or (g.1) (inventory, other than real property) if "taxpayer" read "partnership"; and (b) the corporation
and all the members of the partnership jointly elected, in time (85(6)): 85(1)(a) to (i) apply as if the
partnership were a taxpayer resident in Canada.

**85(3)** Where 85(2) applies, (b) the partnership is wound up within 60 days after the disposition, and
(c) immediately before, it had only money and the consideration from the corporation: (d) a member's
cost of property other than shares received for its interest is its value; (e) of each class of
preferred shares, (i) where it also receives common shares, the lesser of (A) their value and (B) their
proportion, by value among its preferred shares, of the excess of the adjusted cost base of its interest
over the value of the consideration other than shares, and (ii) otherwise (B); (f) of each class of
common shares, their proportion, by value among its common shares, of that excess less the cost of the
preferred shares; (g) its proceeds for the interest are the cost of the shares and property plus the
money; (h) the partnership disposes of what it distributes at its cost amount.

85(1) is applied through `TransferToCorporation`, with its eligibility and election replaced by those of
85(2). "Within 60 days" is counted from the disposition, both days included. Each member's share of the
consideration is given. The consideration other than shares, for (e) and (f), includes money. Proportions
are rounded down to the cent.
-/

namespace Canteen.ITA.PartnershipToCorporation

open Canteen.ITA

inductive PropertyType where
  /-- (a)(i) capital property; `realProperty`: real or immovable property, an option on it, or an interest in it. -/
  | capital (realProperty : Bool)
  /-- (a)(ii) property described in 85(1.1)(c) to (f) (resource properties, eligible capital property and the like). -/
  | listed
  /-- (a)(iii) inventory other than real property, described in 85(1.1)(g) or (g.1) as for a partnership. -/
  | inventory
  /-- Anything else (inventory that is real property, an eligible derivative under 10.1(6), say). -/
  | other
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  transfer : TransferToCorporation.Facts
  propertyType : PropertyType
  /-- The partnership was a Canadian partnership at the time of the disposition. -/
  canadianPartnership : Bool := true
  /-- (b): the corporation and all the members jointly elected, in time. -/
  allMembersElected : Bool
  deriving Repr, Inhabited

/-- 85(2)(a)(i) to (iii). -/
def eligible (f : Facts) : Bool := match f.propertyType with
  | .capital rp => !rp || f.canadianPartnership
  | .listed => true
  | .inventory => true
  | .other => false

/-- 85(1), as 85(2) applies it. -/
def asTransfer (f : Facts) : TransferToCorporation.Facts :=
  { f.transfer with eligible := eligible f, jointElection := f.allMembersElected }

def applies (f : Facts) : Bool := TransferToCorporation.rollover.holds (asTransfer f)

/-- The partnership's proceeds: the elected amount, or the value without 85(2). -/
def proceeds (f : Facts) : Cents := if applies f then TransferToCorporation.electedAmount (asTransfer f) else f.transfer.fairMarketValue

/-! ## 85(3) -/

structure Shares where
  name : String
  /-- Its value immediately after the winding-up. -/
  value : Cents
  deriving Repr, DecidableEq, Inhabited

structure Member where
  name : String
  /-- The adjusted cost base of its partnership interest immediately before the winding-up. -/
  acb : Cents
  money : Cents := 0
  /-- (d): the value of the other property (not shares) it receives. -/
  property : Cents := 0
  preferred : List Shares := []
  common : List Shares := []
  deriving Repr, DecidableEq, Inhabited

def Member.nonShare (m : Member) : Cents := m.money + m.property
def Member.preferredTotal (m : Member) : Cents := (m.preferred.map (·.value)).sum
def Member.commonTotal (m : Member) : Cents := (m.common.map (·.value)).sum

/-- (e)(i)(B): the excess of the adjusted cost base over the consideration other than shares. -/
def Member.excess (m : Member) : Cents := m.acb - m.nonShare

def proportion (x part whole : Cents) : Cents := if whole = 0 then 0 else x * part / whole

/-- (e): a class of preferred shares. -/
def Member.preferredCost (m : Member) (s : Shares) : Cents :=
  let b := proportion m.excess s.value m.preferredTotal
  if m.common.isEmpty then b else min s.value b

def Member.preferredCostTotal (m : Member) : Cents := (m.preferred.map m.preferredCost).sum

/-- (f): a class of common shares. -/
def Member.commonCost (m : Member) (s : Shares) : Cents := proportion (m.excess - m.preferredCostTotal) s.value m.commonTotal

def Member.commonCostTotal (m : Member) : Cents := (m.common.map m.commonCost).sum

/-- (g): its proceeds for the partnership interest. -/
def Member.proceeds (m : Member) : Cents := m.property + m.preferredCostTotal + m.commonCostTotal + m.money

def Member.gain (m : Member) : Cents := m.proceeds - m.acb
def Member.loss (m : Member) : Cents := m.acb - m.proceeds

structure WindUp where
  disposedOn : Date
  woundUpOn : Date
  /-- (c): immediately before, only money and the consideration from the corporation. -/
  onlyMoneyAndConsideration : Bool
  members : List Member
  deriving Repr, DecidableEq, Inhabited

/-- 85(3)(a) to (c). -/
def WindUp.applies (w : WindUp) (f : Facts) : Bool :=
  PartnershipToCorporation.applies f && w.disposedOn.withinDaysAfter w.woundUpOn 60 && w.onlyMoneyAndConsideration

/-- (h): the partnership's proceeds for what it distributes. -/
def distributedAt (costAmount : Cents) : Cents := costAmount

def explain (f : Facts) (w : WindUp) : Finding :=
  let c := formatCents
  let t := TransferToCorporation.explain (asTransfer f)
  let head : Step := if eligible f then ⟨"The partnership's property is of a kind 85(2) reaches.", "ITA 85(2)(a)"⟩
    else ⟨"The partnership's property is not of a kind 85(2) reaches.", "ITA 85(2)(a)"⟩
  let tail : List Step :=
    if w.applies f then
      w.members.map fun m =>
        ⟨s!"{m.name}: money {c m.money} and other property at its value {c m.property}; preferred shares at {c m.preferredCostTotal}, " ++
          s!"common shares at {c m.commonCostTotal}: proceeds of {c m.proceeds} for an interest costing {c m.acb}.", "ITA 85(3)(d) to (g)"⟩
    else [⟨"The partnership was not wound up within 60 days holding only money and the consideration: 85(3) does not apply.", "ITA 85(3)(b), (c)"⟩]
  ⟨applies f, head :: t.steps ++ tail, t.reliesOn⟩

/-! ## Truths -/

/-- 85(2) never reaches real property of a partnership that is not a Canadian partnership. -/
theorem foreign_real_property (f : Facts) (h : f.propertyType = .capital true) (hc : f.canadianPartnership = false) :
    applies f = false := by
  simp [applies, asTransfer, eligible, h, hc, TransferToCorporation.rollover, TransferToCorporation.Facts.eligibleProperty]

private theorem self_div (a v : Nat) (h : 0 < v) : a * v / v = a := Nat.mul_div_cancel _ h

private theorem add_sub (p m a : Nat) (h : m + p ≤ a) : p + 0 + (a - (m + p)) + m = a := by omega

/-- (e)(i): with common shares too, a class of preferred shares never costs more than its value. -/
theorem preferred_le_value (m : Member) (s : Shares) (h : m.common.isEmpty = false) : m.preferredCost s ≤ s.value := by
  simp [Member.preferredCost, h, Nat.min_le_left]

/-- (f), (g): for common shares of one class (no preferred), where the money and other property do not exceed the
adjusted cost base, the proceeds are the adjusted cost base: no gain or loss. -/
theorem no_gain (m : Member) (s : Shares) (hp : m.preferred = []) (hc : m.common = [s]) (hv : 0 < s.value)
    (h : m.nonShare ≤ m.acb) : m.proceeds = m.acb := by
  have hpt : m.preferredCostTotal = 0 := by simp [Member.preferredCostTotal, hp]
  have hct : m.commonTotal = s.value := by simp [Member.commonTotal, hc]
  have hcc : m.commonCostTotal = m.acb - m.nonShare := by
    simp only [Member.commonCostTotal, hc, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
    simp only [Member.commonCost, proportion, hct, hpt, Nat.sub_zero, Nat.ne_of_gt hv, ite_false, Member.excess]
    exact self_div _ _ hv
  unfold Member.proceeds
  rw [hpt, hcc]
  exact add_sub _ _ _ h

/-- (g): where money and other property exceed the adjusted cost base, the shares cost nothing. -/
theorem shares_nil (m : Member) (h : m.acb ≤ m.nonShare) : m.preferredCostTotal = 0 ∧ m.commonCostTotal = 0 := by
  have he : m.excess = 0 := Nat.sub_eq_zero_of_le h
  have hp : ∀ x : Shares, m.preferredCost x = 0 := fun x => by simp [Member.preferredCost, proportion, he]
  have hc : ∀ x : Shares, m.commonCost x = 0 := fun x => by simp [Member.commonCost, proportion, he]
  constructor
  · unfold Member.preferredCostTotal
    induction m.preferred with
    | nil => rfl
    | cons x xs ih => simp [hp x, ih]
  · unfold Member.commonCostTotal
    induction m.common with
    | nil => rfl
    | cons x xs ih => simp [hc x, ih]

end Canteen.ITA.PartnershipToCorporation
