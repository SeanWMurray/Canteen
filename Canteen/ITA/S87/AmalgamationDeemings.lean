import Canteen.Core.Answer
import Canteen.Core.Date
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 87(1.1), (1.2) and (4.1) to (4.4): shares, pools, exchanged shares and flow-through shares on an amalgamation

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-1.1-1.2-4.1-4.4.txt`):

**87(1.1)** On a merger of a corporation with its subsidiary wholly-owned corporations, or of sister subsidiary
wholly-owned corporations, a shareholder's uncancelled predecessor shares are deemed new corporation shares received on
the merger (so 87(1)(c), that all shareholders receive shares, is met). **(1.2)** On such an amalgamation (or of
subsidiaries wholly owned by the same person), the new corporation continues each predecessor for the resource rules
(59(3.3), 66 to 66.7): its pools carry on without the successor limits.

**87(4.1)** For "term preferred share", a new share issued for a predecessor share on the same or substantially the same
terms is deemed issued when (and under the agreement by which) the old one was, the new corporation continuing the
predecessor. **(4.2)** Likewise for 112(2.2), (2.4), Parts IV.1 and VI.1 and the grandfathered share rules: the new share
is issued and acquired when the old one was, keeps its grandfathered status, takes over a 191.2 election and a 191(4)
specified amount. **(4.3)** A listed right exchanged for a grandfathered right is the same right. **(4.4)** On an
amalgamation of principal-business corporations (or corporations that never carried on business), a new share issued on
the same terms for a flow-through share (or the obligation to issue one under a right) continues the predecessor's
flow-through agreement: the new corporation may renounce under it, as the same corporation.

Whether terms are substantially the same is a fact or a judgment call.
-/

namespace Canteen.ITA.AmalgamationDeemings

/-! ## 87(1.1), (1.2) -/

inductive Merger where
  /-- (1.1)(a): a parent and its subsidiary wholly-owned corporations. -/
  | vertical
  /-- (1.1)(b): sister subsidiary wholly-owned corporations of the same corporation (or (1.2), the same person). -/
  | sister
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 87(1)(c), (1.1): every shareholder of a predecessor (other than a predecessor) receives new corporation shares,
counting uncancelled shares on a vertical or sister merger. -/
def sharesReceived (m : Merger) (allReceiveNew uncancelledHeld : Bool) : Bool :=
  allReceiveNew || (m != .other && uncancelledHeld)

/-- 87(1.2): the predecessors' resource pools continue in full (otherwise, 66.7's successor rules apply: the caller's). -/
def poolsContinue (m : Merger) : Bool := m != .other

/-- The new corporation's pool where (1.2) applies: the sum of the predecessors'. -/
def continuedPool (m : Merger) (pools : List Cents) : Option Cents := if poolsContinue m then some pools.sum else none

/-! ## 87(4.1), (4.2) -/

structure ExchangedShare where
  /-- The same or substantially the same terms and conditions. -/
  sameTerms : Answer
  issued : Date
  acquired : Date
  grandfathered : Bool := false
  /-- 191.2(1): the predecessor's election for the class. -/
  elected191_2 : Bool := false
  /-- 191(4): a specified amount for the old share, repeated for the new. -/
  specified191_4 : Option Cents := none
  deriving Repr, Inhabited

/-- The new share's treatment. -/
structure NewShare where
  issued : Option Date
  acquired : Option Date
  grandfathered : Bool
  elected191_2 : Bool
  specified191_4 : Option Cents
  deriving Repr, Inhabited

/-- 87(4.1), (4.2): the new share carries the old share's dates and status if the terms are the same; otherwise it is a
new issue (dates unknown here: the amalgamation's). -/
def carry (x : ExchangedShare) : NewShare :=
  if x.sameTerms.value then
    { issued := some x.issued, acquired := some x.acquired, grandfathered := x.grandfathered, elected191_2 := x.elected191_2,
      specified191_4 := x.specified191_4 }
  else { issued := none, acquired := none, grandfathered := false, elected191_2 := false, specified191_4 := none }

/-! ## 87(4.4) -/

structure FlowThrough where
  /-- (a): every predecessor a principal-business corporation or one that never carried on business. -/
  principalBusiness : Bool := true
  /-- (c), (d): the old share (or right) was a flow-through share, and the new share is on the same terms (or the new
  corporation must issue one under the right). -/
  flowThroughOld : Bool := true
  sameTerms : Answer := .fact true
  deriving Repr, Inhabited

/-- 87(4.4)(e) to (h): the new corporation may renounce under the predecessor's agreement. -/
def FlowThrough.continues (f : FlowThrough) : Bool := f.principalBusiness && f.flowThroughOld && f.sameTerms.value

def explain (x : ExchangedShare) : Finding :=
  ⟨x.sameTerms.value, [⟨if x.sameTerms.value then "The new share is on the same terms: issued and acquired when the old one was."
    else "The new share is not on the same terms: a new issue.", "ITA 87(4.1), (4.2)"⟩], x.sameTerms.judgments⟩

/-! ## Truths -/

/-- 87(1.1): on a vertical merger, a shareholder keeping uncancelled shares meets 87(1)(c). -/
theorem vertical_kept (a : Bool) : sharesReceived .vertical a true = true := by simp [sharesReceived]

/-- 87(1.2): on a vertical or sister amalgamation the pools add up. -/
theorem pools_add (ps : List Cents) : continuedPool .vertical ps = some ps.sum := by simp [continuedPool, poolsContinue]

/-- 87(4.2)(a), (c): same terms, same dates. -/
theorem same_dates (x : ExchangedShare) (h : x.sameTerms.value = true) :
    (carry x).issued = some x.issued ∧ (carry x).acquired = some x.acquired := by
  simp [carry, h]

/-- 87(4.2)(b): different terms lose grandfathering. -/
theorem lose_grandfather (x : ExchangedShare) (h : x.sameTerms.value = false) : (carry x).grandfathered = false := by
  simp [carry, h]

end Canteen.ITA.AmalgamationDeemings
