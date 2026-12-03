import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 95(2)(c), (d), (d.1) and (e): reorganizations among foreign affiliates

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-c-e.txt`):

**95(2)(c)** A foreign affiliate that disposes of shares of another foreign affiliate (not at a loss) to a third, for
consideration including the third's shares: (i) other consideration costs its fair market value; (ii) each share
received costs (A − B) × C/D, A being the relevant cost base of the shares disposed of, B the other consideration, C the
share's value and D all the shares received; (iii) the proceeds are the cost of everything received; (iv) the acquirer's
cost is those proceeds. So the exchange is deferred unless the other consideration exceeds the cost base.

**(d)** On a foreign merger, an affiliate's shares of a predecessor exchanged for shares of the new (or parent)
corporation roll over under 87(4) at their relevant cost base. **(d.1)** A predecessor affiliate's property passes to
the new corporation at its relevant cost base, the new corporation continuing it.

**(e)** On a liquidation and dissolution of one affiliate into another, each distributed property is disposed of, and
acquired, (i) at its relevant cost base if the liquidation is a *designated liquidation and dissolution* (95(1): a
surplus entitlement percentage of at least 90%, at least 90% of the net distributions to one affiliate shareholder with
90% of the votes, or one affiliate holding 90% of each class throughout) or the property is excluded property shares of
another affiliate; (ii) otherwise at fair market value. (iv) Each share of the liquidated affiliate is disposed of for
(A − B)/C (the cost of the property received for the class, less the debts assumed, per share) or, on a designated
liquidation, its adjusted cost base, unless the share is excluded property and that formula is less.

Values and relevant cost bases are given. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.AffiliateReorganizations

/-! ## Share-for-share exchanges, (c) -/

structure Exchange where
  /-- A: the relevant cost base of the shares disposed of. -/
  relevantCostBase : Cents
  /-- The adjusted cost base of the shares disposed of, and the proceeds without (c): (c) does not apply at a loss. -/
  adjustedCostBase : Cents
  proceedsOtherwise : Cents
  /-- B: the fair market value of the consideration other than the acquiring affiliate's shares. -/
  boot : Cents := 0
  /-- C: the fair market value of each class of the acquiring affiliate's shares received. -/
  shareValues : List Cents
  deriving Repr, DecidableEq, Inhabited

/-- (c): it applies. -/
def Exchange.applies (e : Exchange) : Bool := decide (e.adjustedCostBase ≤ e.proceedsOtherwise) && decide (0 < e.shareValues.sum)

/-- (c)(ii): the cost of the shares of each class received. -/
def Exchange.shareCosts (e : Exchange) : List Cents :=
  e.shareValues.map fun v => (e.relevantCostBase - e.boot) * v / e.shareValues.sum

/-- (c)(iii), (iv): the disposing affiliate's proceeds, and the acquiring affiliate's cost. -/
def Exchange.proceeds (e : Exchange) : Cents := e.shareCosts.sum + e.boot

/-- The disposing affiliate's gain. -/
def Exchange.gain (e : Exchange) : Cents := e.proceeds - e.relevantCostBase

/-! ## Foreign mergers, (d), (d.1) -/

/-- (d), 87(4): the cost of the new shares, and the proceeds of the old: their relevant cost base. (d.1)(i): the same for
the predecessor affiliate's property passing to the new corporation. -/
def mergerRollover (relevantCostBase : Cents) : Cents × Cents := (relevantCostBase, relevantCostBase)

/-! ## Liquidations, (e) -/

/-- 95(1) "designated liquidation and dissolution". -/
structure Liquidation where
  /-- (a): the taxpayer's surplus entitlement percentage before the first distribution (basis points). -/
  surplusEntitlementBp : Nat
  /-- (b)(i): the net distributions (value less debts assumed) to one affiliate shareholder, and to all. -/
  netToShareholder : Cents := 0
  netToAll : Cents := 0
  /-- (b)(ii): that shareholder held 90% of the votes at each distribution. -/
  votesThroughout : Bool := false
  /-- (c): one affiliate shareholder owned 90% of each class throughout. -/
  ninetyPctEachClass : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Liquidation.designated (l : Liquidation) : Bool :=
  decide (9000 ≤ l.surplusEntitlementBp) ||
    (decide (0 < l.netToAll) && decide (9 * l.netToAll ≤ 10 * l.netToShareholder) && l.votesThroughout) ||
    l.ninetyPctEachClass

structure Distributed where
  fairMarketValue : Cents
  relevantCostBase : Cents
  /-- (i)(B): shares of another foreign affiliate that were the disposing affiliate's excluded property. -/
  excludedShares : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (e)(i), (ii), (iii): the disposing affiliate's proceeds, and the shareholder affiliate's cost. -/
def Distributed.proceeds (designated : Bool) (d : Distributed) : Cents :=
  if designated || d.excludedShares then d.relevantCostBase else d.fairMarketValue

/-- (e)(iv)(B): (A − B)/C, per share. -/
def formula (costReceived debtsAssumed : Cents) (shares : Nat) : Cents := (costReceived - debtsAssumed) / shares

/-- (e)(iv): each share's proceeds. -/
def shareProceeds (designated : Bool) (adjustedCostBase : Cents) (excludedProperty : Bool)
    (costReceived debtsAssumed : Cents) (shares : Nat) : Cents :=
  let f := formula costReceived debtsAssumed shares
  if designated then (if excludedProperty then min adjustedCostBase f else adjustedCostBase) else f

def explain (e : Exchange) : Finding :=
  let c := formatCents
  ⟨e.applies, [⟨if e.applies then s!"The exchange is deferred: proceeds {c e.proceeds}, a gain of {c e.gain}."
      else "Shares disposed of at a loss: 95(2)(c) does not apply.", "ITA 95(2)(c)"⟩], []⟩

/-! ## Truths -/

private theorem prop_sum (n : Nat) : ∀ (l : List Nat) (t : Nat), (l.map fun v => n * v / t).sum ≤ n * l.sum / t
  | [], _ => Nat.zero_le _
  | v :: vs, t => by
    simp only [List.map_cons, List.sum_cons]
    refine Nat.le_trans (Nat.add_le_add_left (prop_sum n vs t) _) ?_
    rw [Nat.mul_add]; exact Nat.div_add_div_le_add_div

private theorem cancel (a b : Nat) (h : b ≤ a) : a - b + b = a := Nat.sub_add_cancel h

/-- (c): with other consideration no greater than the cost base, no gain. -/
theorem no_gain (e : Exchange) (h : e.boot ≤ e.relevantCostBase) : e.gain = 0 := by
  have hs : e.shareCosts.sum ≤ e.relevantCostBase - e.boot := by
    unfold Exchange.shareCosts
    refine Nat.le_trans (prop_sum _ _ _) ?_
    rcases Nat.eq_zero_or_pos e.shareValues.sum with h0 | h0
    · rw [h0, Nat.div_zero]; exact Nat.zero_le _
    · rw [Nat.mul_div_cancel _ h0]; exact Nat.le_refl _
  unfold Exchange.gain Exchange.proceeds
  exact Nat.sub_eq_zero_of_le (Nat.le_trans (Nat.add_le_add_right hs _) (Nat.le_of_eq (cancel _ _ h)))

/-- (c): one class of shares received: the proceeds are exactly the cost base (or the other consideration, if more). -/
theorem one_class (e : Exchange) (v : Cents) (hv : e.shareValues = [v]) (hpos : 0 < v) (h : e.boot ≤ e.relevantCostBase) :
    e.proceeds = e.relevantCostBase := by
  simp only [Exchange.proceeds, Exchange.shareCosts, hv, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    Nat.add_zero, Nat.mul_div_cancel _ hpos]
  exact cancel _ _ h

/-- (e)(i): a designated liquidation rolls every property over at its relevant cost base. -/
theorem designated_rollover (d : Distributed) : d.proceeds true = d.relevantCostBase := by
  simp [Distributed.proceeds]

/-- (e)(iv)(A): on a designated liquidation, a share that is not excluded property is disposed of at its cost: no gain
or loss. -/
theorem designated_share (acb cr da : Cents) (n : Nat) : shareProceeds true acb false cr da n = acb := by
  simp [shareProceeds]

/-- (e)(iv)(A)(II)2: an excluded property share never realizes a gain on a designated liquidation. -/
theorem designated_excluded_le (acb cr da : Cents) (n : Nat) : shareProceeds true acb true cr da n ≤ acb := by
  simp only [shareProceeds, ite_true]; exact Nat.min_le_left _ _

end Canteen.ITA.AffiliateReorganizations
