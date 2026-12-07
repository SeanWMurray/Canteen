import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Control and association: specified shares, safeguarding arrangements, executors and trustees, control in fact,
# simultaneous control, and corporations without share capital: 256(1.6), (3) to (5), (5.11), (6) to (6.2), (8.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-256-1.6-3-5-5.11-6-6.2-8.1.txt`):

**256(1.6)** For the 256(1.2) association tests, a term preferred share during its applicable time, and a share of a
specified class, is not outstanding or owned, and the greater of its paid-up capital and its redemption amount is a
liability. **(3)** Corporations are not associated through control the Minister accepts exists only to safeguard a debt
owed to the controller, or shares to be redeemed or bought, under an enforceable agreement by which control is
reasonably expected to pass to arm's length persons; **(6)** nor, on the same facts, is the controller treated as
controlling. **(4)** Corporations controlled by the same executor or trustee are not associated if the control did not
come from estates or trusts of the same (or non-arm's length) individuals and each arose only on a death. **(5)** A
corporation is not associated with a corporate trustee merely because the trustee controls it under the trust, unless
a settlor controlled the trustee (alone or in a related group) in the year. **(5.11)** Control in fact considers every
relevant factor and is not limited to legal rights over the board. **(6.1), (6.2)** A subsidiary controlled by a parent
is also controlled by whoever controls the parent, and a corporation controlled by a group is also controlled by any
group formed by replacing members with their controllers (directly or indirectly, for 256(5.1)). **(8.1)** For 256(7)
and (8), a corporation without share capital has one class, and its members and policyholders hold a reasonable number
of shares.

Shares, values and the facts are given. Persons are numbered.
-/

namespace Canteen.ITA.ControlExceptions

open Canteen

/-! ## Specified shares, 256(1.6) -/

structure Share where
  owner : Nat
  value : Cents
  /-- A term preferred share during its applicable time, or a share of a specified class. -/
  specified : Bool := false
  paidUpCapital : Cents := 0
  redemptionAmount : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The shares counted for 256(1.2). -/
def counted (ss : List Share) : List Share := ss.filter (!·.specified)

/-- The liabilities the specified shares become. -/
def deemedLiability (ss : List Share) : Cents :=
  ((ss.filter (·.specified)).map fun s => max s.paidUpCapital s.redemptionAmount).sum

/-! ## Safeguarding arrangements, 256(3), (6) -/

structure Safeguard where
  enforceableAgreement : Bool
  /-- On a condition or event reasonable to expect, control passes to arm's length persons. -/
  passesToArmsLength : Bool
  /-- The control safeguards a debt owed to the controller, or shares to be redeemed or bought. -/
  safeguardsDebtOrShares : Bool
  deriving Repr, DecidableEq, Inhabited

def Safeguard.applies (s : Safeguard) : Bool := s.enforceableAgreement && s.passesToArmsLength && s.safeguardsDebtOrShares

/-- (6): treated as controlling. -/
def controls (otherwise : Bool) (s : Safeguard) : Bool := otherwise && !s.applies

/-- (3): associated through that control (the Minister being satisfied). -/
def associatedThroughControl (otherwise ministerSatisfied : Bool) (s : Safeguard) : Bool :=
  otherwise && !(ministerSatisfied && s.applies)

/-! ## Executors and trustees, 256(4), (5) -/

/-- (4): associated only through a common executor or trustee. -/
def executorAssociated (otherwise sameOrRelatedCreators aroseOnlyOnDeath : Bool) : Bool :=
  otherwise && (sameOrRelatedCreators || !aroseOnlyOnDeath)

/-- (5): associated only because the other corporation is the trustee controlling it. -/
def trusteeAssociated (otherwise settlorControlledTrustee : Bool) : Bool := otherwise && settlorControlledTrustee

/-! ## Control in fact, 256(5.11) -/

/-- Any relevant factor (economic dependence, family ties, contracts, history, de jure rights) may give influence. -/
def influence (legalRightOverBoard : Bool) (otherFactors : List Bool) : Bool := legalRightOverBoard || otherFactors.any id

/-! ## Simultaneous control, 256(6.1) -/

/-- (a): every person controlling a corporation up the chain (given each corporation's direct controller). -/
def controllers (direct : Nat → Option Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | fuel + 1, c => match direct c with
    | some p => p :: controllers direct fuel p
    | none => []

/-- (b): the groups controlling: each member, or its controller, in every combination. -/
def groups (direct : Nat → Option Nat) : List Nat → List (List Nat)
  | [] => [[]]
  | m :: ms =>
    let rest := groups direct ms
    let options := m :: (match direct m with | some p => [p] | none => [])
    options.flatMap fun o => rest.map (o :: ·)

/-! ## Corporations without share capital, 256(8.1) -/

/-- Each participant's deemed shares, as the Minister considers reasonable. -/
def participantShares (participants : List (Nat × Nat)) : List Share :=
  participants.map fun (p, n) => { owner := p, value := n }

theorem safeguard_not_control (s : Safeguard) (h : s.applies = true) (o : Bool) : controls o s = false := by
  simp [controls, h]

theorem counted_le (ss : List Share) : (counted ss).length ≤ ss.length := List.length_filter_le _ _

theorem trustee_rule (o : Bool) : trusteeAssociated o false = false := by simp [trusteeAssociated]

def explain (otherwise : Bool) (s : Safeguard) : Finding :=
  ⟨controls otherwise s,
    [⟨if controls otherwise s then "The controller controls the corporation."
        else "The controller is not treated as controlling the corporation.", "ITA 256(6)"⟩], []⟩

end Canteen.ITA.ControlExceptions
