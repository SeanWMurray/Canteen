import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 66(1), (3), (4.1) to (4.3), (5), (10.4), (11.5), (11.6) and (15.1): pre-1972 exploration expenses, foreign
allocations, dealers, joint exploration corporations, and trusts subject to loss restriction events

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66-1-5-10.4-11.6.txt`):

**66(1)** A principal-business corporation deducts the lesser of its undeducted pre-1972 Canadian exploration and
development expenses and its income (before this, section 65 and 66.1(2)) less its 112 and 113 deductions. **(3)**
Anyone else deducts them as it chooses. **(4.1), (4.2)** The (4) foreign exploration and development deduction for
specified expenses applies to a source in the country, allocated reasonably among countries and consistently with the
year before. **(4.3)** An individual becoming or ceasing to be resident applies (4) to the resident period. **(5)**
Dealers in resource rights (other than principal-business corporations) get none of the resource deductions.

**(10.4)** A payment or loan to a joint exploration corporation that renounces resource expenses to the payer: (a) for
capital property received, the renounced expenses reduce its (and substituted property's) adjusted cost base, any excess
being a capital gain; (b) for other property, they reduce its cost, any excess entering 59(3.2)(d); (c) with no property,
they enter 59(3.2)(e) except as 53(2)(f.1) already reduced the cost of shares.

**(11.5)** A taxpayer formed in the 12 months before a loss restriction event is deemed to have existed and been
affiliated throughout. **(11.6)** A trust subject to a loss restriction event is treated as a successor corporation
that acquired all its properties from an original owner at that time (with a deemed foreign resource property and
joint elections), its earlier resource expenses being the original owner's, its partnership resource property
counted by its wind-up share and its production income from the partnership the lesser of its actual share and that
percentage; later acquirers from it are not successors; property acquired to avoid the limits is ignored.

Amounts, incomes and the facts are given.
-/

namespace Canteen.ITA.ExplorationRules

/-! ## Pre-1972 expenses, (1), (3), (5) -/

/-- 66(1): a principal-business corporation's deduction. -/
def principalBusiness (undeducted income dividendDeductions : Cents) : Cents :=
  min undeducted (income - dividendDeductions)

/-- 66(3): anyone else's, as claimed. -/
def other (undeducted claimed : Cents) : Cents := min undeducted claimed

/-- (5): resource deductions are available. -/
def resourceDeductionsAllowed (principalBusinessCorp dealerInRights : Bool) : Bool := principalBusinessCorp || !dealerInRights

theorem pbc_le (u i d : Cents) : principalBusiness u i d ≤ u := Nat.min_le_left _ _

/-! ## Foreign allocations, (4.1) to (4.3) -/

/-- (4.2): an allocation of the (4) deduction among countries by weights (e.g. expenses), the last taking the
remainder. -/
def allocate (deduction : Cents) (weights : List Nat) : List Cents :=
  let total := weights.sum
  let shares := weights.map fun w => if total = 0 then 0 else deduction * w / total
  match shares.reverse with
  | [] => []
  | _ :: rest => (rest.reverse) ++ [deduction - rest.sum]

/-! ## Joint exploration corporations, (10.4) -/

inductive Consideration where
  | capital (adjustedCostBase : Cents)
  | other (cost : Cents)
  | nothing
  deriving Repr, DecidableEq

structure Renunciation where
  /-- Renounced, in total. -/
  renounced : Cents
  /-- (c): already deducted from share cost under 53(2)(f.1). -/
  under53 : Cents := 0
  deriving Repr, DecidableEq

/-- (10.4): the reduced cost or adjusted cost base, and the amount that becomes a capital gain (a) or enters
59(3.2) (b), (c). -/
def renounce (r : Renunciation) : Consideration → Cents × Cents
  | .capital acb => (acb - r.renounced, r.renounced - acb)
  | .other cost => (cost - r.renounced, r.renounced - cost)
  | .nothing => (0, r.renounced - r.under53)

private theorem nat_split (a r : Nat) : (a - r) + r = a + (r - a) := by omega

/-- What the renunciation does not take off the cost is a gain: nothing is lost or counted twice. -/
theorem capital_split (r : Renunciation) (acb : Cents) :
    (renounce r (.capital acb)).1 + r.renounced = acb + (renounce r (.capital acb)).2 :=
  nat_split acb r.renounced

/-! ## Loss restriction events, (11.5), (11.6) -/

/-- (11.5): a taxpayer formed within the 12 months is treated as existing and affiliated throughout. -/
def affiliatedThroughout (formedWithin12 affiliatedSinceFormation : Bool) : Bool := formedWithin12 && affiliatedSinceFormation

/-- (11.6)(a)(vi)(A): the partnership property a trust is deemed to hold: its wind-up share. -/
def deemedHolding (partnershipProperty windUpShare totalWindUp : Cents) : Cents :=
  if totalWindUp = 0 then 0 else partnershipProperty * min windUpShare totalWindUp / totalWindUp

/-- (11.6)(a)(vi)(B): its production income from the partnership: the lesser of its actual share and that at the
wind-up percentage. -/
def productionIncome (actualShare atWindUpPercentage : Cents) : Cents := min actualShare atWindUpPercentage

/-- (11.6)(a)(vii): a later acquirer from the trust is a successor. -/
def laterSuccessor (fromTrustAfterLre : Bool) : Bool := !fromTrustAfterLre

/-- (11.6)(b): property acquired to avoid the limits is ignored. -/
def counted (avoidancePurpose : Bool) (value : Cents) : Cents := if avoidancePurpose then 0 else value

def explain (r : Renunciation) (c : Consideration) : Finding :=
  ⟨decide (0 < (renounce r c).2),
    [⟨s!"Cost after renunciation {formatCents (renounce r c).1}; excess {formatCents (renounce r c).2}.", "ITA 66(10.4)"⟩], []⟩

end Canteen.ITA.ExplorationRules
