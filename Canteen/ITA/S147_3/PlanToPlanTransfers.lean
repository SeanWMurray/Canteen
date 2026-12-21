import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Other transfers between registered plans, and when an RPP transfer makes the plan revocable
(147.3(2), (3), (4.1), (6) to (8), (12) to (14.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.3-other-transfers.txt`):

**147.3** An amount is transferred from a registered pension plan in accordance with: **(2)** if a single amount for a
member out of a money purchase provision, directly to another RPP to fund defined benefits for the member; **(3)** if a
single amount of property of a defined benefit provision, directly to a defined benefit provision of another RPP because
benefits are now provided there to former members (but not to an individual pension plan for service with an unrelated
former employer); **(4.1)** if actuarial surplus of a defined benefit provision, directly to another RPP and allocated
under a money purchase provision to its members; **(6)** if a single amount returning a member's pre-1991 defined
benefit contributions with reasonable interest, directly to an RPP, RRSP or RRIF for the member; **(7)** if a single
amount, no part surplus, to which a spouse or former spouse is entitled on the member's death, directly to an RPP, RRSP
or RRIF for them; **(8)** if a single amount of surplus, directly to a money purchase provision of another RPP, in a
conversion of all or a significant number of members from defined benefit to money purchase, with the Minister's written
acceptance. **(12)** An RPP becomes revocable on a transfer to an RPP, RRSP or RRIF unless it is in accordance with any
of (1) to (8) or, for an individual, deductible under 60(j) or (j.2) or required to stay locked in by pension standards
law. **(13)** If a (1) or (2) transfer is made in a year at whose end the plan is revocable because of a pension credit
or contribution excess under 147.1(8) or (9) for the member, the part derived from the year's allocations to the member
and their earnings is deemed not in accordance, unless the Minister provides otherwise. **(14)** Property of one plan
made available to pay benefits under another is deemed transferred; **(14.1)** between two benefit provisions of one
plan, (9) to (11) apply as if the provisions were in different plans.

The provisions involved, the parties' entitlements and the Minister's acceptance are given.
-/

namespace Canteen.ITA.PlanToPlanTransfers

open Canteen

inductive Provision where
  | moneyPurchase
  | definedBenefit
  deriving Repr, DecidableEq

inductive Dest where
  | rppDefinedBenefit
  | rppMoneyPurchase
  | rrsp
  | rrif
  | other
  deriving Repr, DecidableEq

/-- The facts about an amount moving out of an RPP. -/
structure Transfer where
  amount : Cents
  single : Bool
  direct : Bool
  source : Provision
  dest : Dest
  /-- Whether the amount is, or includes, actuarial surplus. -/
  surplus : Bool
  /-- (3): defined benefits are now provided by the other plan to former members of this one. -/
  benefitsMoved : Bool
  /-- (3): an individual pension plan receiving amounts for service with an unrelated former employer. -/
  ippForFormerEmployer : Bool
  /-- (4.1): allocated to members under a money purchase provision. -/
  allocatedToMembers : Bool
  /-- (6): a return of the member's pre-1991 defined benefit contributions with reasonable interest. -/
  pre1991Refund : Bool
  /-- (7): paid to a spouse or former spouse entitled on the member's death. -/
  survivingSpouse : Bool
  /-- (8): part of a conversion of all or a significant number of members, accepted in writing by the Minister. -/
  conversionAccepted : Bool
  /-- (12)(b): deductible under 60(j) or (j.2), or locked in by pension standards law. -/
  otherwiseSheltered : Bool
  deriving Repr, DecidableEq

def isRpp : Dest → Bool
  | .rppDefinedBenefit | .rppMoneyPurchase => true
  | _ => false

def isRegistered : Dest → Bool
  | .other => false
  | _ => true

/-- The subsections among (2) to (8) the transfer is in accordance with. ((1), (4) and (5) are in
    `PensionTransfers`.) -/
def accordingTo (t : Transfer) : List String :=
  let base := t.single && t.direct
  (if base && t.source == .moneyPurchase && t.dest == .rppDefinedBenefit then ["ITA 147.3(2)"] else []) ++
  (if base && t.source == .definedBenefit && t.dest == .rppDefinedBenefit && t.benefitsMoved &&
      !t.ippForFormerEmployer then ["ITA 147.3(3)"] else []) ++
  (if t.direct && t.surplus && t.source == .definedBenefit && t.dest == .rppMoneyPurchase && t.allocatedToMembers
    then ["ITA 147.3(4.1)"] else []) ++
  (if base && t.source == .definedBenefit && t.pre1991Refund && isRegistered t.dest then ["ITA 147.3(6)"] else []) ++
  (if base && !t.surplus && t.survivingSpouse && isRegistered t.dest then ["ITA 147.3(7)"] else []) ++
  (if base && t.surplus && t.source == .definedBenefit && t.dest == .rppMoneyPurchase && t.conversionAccepted
    then ["ITA 147.3(8)"] else [])

/-- (12): whether the transfer makes the transferor plan revocable. `inAccordanceElsewhere` covers (1), (4) and (5). -/
def makesRevocable (t : Transfer) (inAccordanceElsewhere : Bool) : Bool :=
  isRegistered t.dest && (accordingTo t).isEmpty && !inAccordanceElsewhere && !t.otherwiseSheltered

/-- (13): the part of a (1) or (2) transfer deemed not in accordance when the plan is revocable at year end for the
    member's excess, being the part derived from the year's allocations and their earnings, unless the Minister
    provides otherwise. -/
def taintedPart (transferred derivedFromYear : Cents) (revocableForExcess ministerRelief : Bool) : Cents :=
  if revocableForExcess && !ministerRelief then min transferred derivedFromYear else 0

def explain (t : Transfer) (elsewhere : Bool) : Finding :=
  ⟨makesRevocable t elsewhere,
    [⟨if (accordingTo t).isEmpty then "The transfer is not in accordance with any of 147.3(2) to (8)."
      else s!"The transfer is in accordance with {String.intercalate ", " (accordingTo t)}.", "ITA 147.3(2)-(8)"⟩,
     ⟨if elsewhere then "It is in accordance with 147.3(1), (4) or (5)." else "Nor with 147.3(1), (4) or (5).",
      "ITA 147.3(1), (4), (5)"⟩,
     ⟨if t.otherwiseSheltered then "It is deductible under 60(j) or (j.2), or locked in by pension standards law."
      else "It is neither deductible under 60(j) or (j.2) nor locked in.", "ITA 147.3(12)(b)"⟩],
    ["the provisions involved", "the parties' entitlements", "the Minister's acceptance"]⟩

/-! ## Truths -/

/-- A transfer in accordance with any of (2) to (8) never makes the plan revocable. -/
theorem accordance_safe (t : Transfer) (e : Bool) (h : accordingTo t ≠ []) : makesRevocable t e = false := by
  cases hc : accordingTo t with
  | nil => exact absurd hc h
  | cons _ _ => simp [makesRevocable, hc]

/-- A transfer that is not single never qualifies under (2). -/
theorem not_single (t : Transfer) (h : t.single = false) : "ITA 147.3(2)" ∉ accordingTo t := by
  simp [accordingTo, h]

/-- The tainted part never exceeds the amount transferred. -/
theorem tainted_le (a d : Cents) (r m : Bool) : taintedPart a d r m ≤ a := by
  unfold taintedPart
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- `explain` concludes revocable exactly when the transfer makes the plan revocable. -/
theorem explain_sound (t : Transfer) (e : Bool) : (explain t e).conclusion = makesRevocable t e := rfl

end Canteen.ITA.PlanToPlanTransfers
