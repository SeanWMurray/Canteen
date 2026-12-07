import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 40, the rest: professional partnerships, capital contributions returned in a series, specified members by
# design, grandfathered interests and the priority rules for a partner's negative cost; flow-through share gifts: 40(3.111),
# (3.13), (3.131), (3.15), (3.19), (3.2), (12)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-40-3.111-3.2-12.txt`):

**40(3.111)** A *professional partnership* carries on a profession governed or regulated by Canadian or provincial law.
**(3.13)** For 53, a capital contribution after February 21, 1994 by a member who would be a 40(3.1) member is deemed not
made if, as part of a series with it, the partnership (or a non-arm's length person) lends to the member (or a non-arm's
length person), distributes profits or capital to it, or it becomes indebted to them. **(3.131)** A member who was not a
specified member at all times since joining, one of the main reasons being to avoid 40(3.1), is deemed to have been one.
**(3.15)** An *excluded interest* is in a partnership actively carrying on the same business (or earning income from
the same property) since February 22, 1994, with no substantial capital contribution or increase in debt since.
**(3.19)** 40(3) does not apply where 40(3.1) does; **(3.2)** 40(3.1) does not apply where 98(1)(c) or 98.1(1)(c) does.

**40(12)** A donor of flow-through share class property to which 38(a.1)(i) or (iii) applies has a further capital gain
of the lesser of its exemption threshold for the class and its capital gain on the gift, so the part representing the
original cost is not tax-free.

The member's status, the series, main reasons and substantial changes are given; the 40(3.1) gain is the negative
adjusted cost base. 40(3.17), (3.18) (1994 transitional), 40(13) to (16) (eligible capital property before 2017), 40(4)
to (7.1) (principal residences), 40(1.01) (gifts of non-qualifying securities) and 40(9) (1995 non-residents) are not
encoded here.
-/

namespace Canteen.ITA.NegativeCostRules

open Canteen

/-- (3.111). -/
def professionalPartnership (regulatedProfession : Bool) : Bool := regulatedProfession

/-- (3.131): a specified member for 40(3.1). -/
def specifiedMember (atAllTimes avoidanceReason : Bool) : Bool := atAllTimes || avoidanceReason

/-- (3.15): an excluded interest. -/
def excludedInterest (sameActivitySince1994 substantialChange : Bool) : Bool := sameActivitySince1994 && !substantialChange

/-- A member's contributions in the fiscal period, with whether each was part of a series with a loan, distribution or
debt back to it ((3.13)). -/
structure Contribution where
  amount : Cents
  returnedInSeries : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (3.13): the contributions that count in the adjusted cost base. -/
def countedContributions (cs : List Contribution) : Cents := ((cs.filter (!·.returnedInSeries)).map (·.amount)).sum

/-- 40(3.1) as limited by (3.131), (3.15), (3.2): a limited partner or specified member (other than with an excluded
interest), and 98(1)(c) or 98.1(1)(c) not applying. -/
def gainApplies (limitedPartner specifiedMember excluded under98 : Bool) : Bool :=
  (limitedPartner || specifiedMember) && !excluded && !under98

/-- 40(3.1): the gain at the end of the fiscal period: the negative cost (the amounts deducted from it less the amounts
added, with (3.13) contributions left out). -/
def gain (applies : Bool) (additions : Cents) (cs : List Contribution) (deductions : Cents) : Cents :=
  if applies then deductions - (additions + countedContributions cs) else 0

/-- (3.19): 40(3) (the ordinary negative cost gain) applies only where 40(3.1) does not. -/
def ordinaryRuleApplies (rule3_1Applies : Bool) : Bool := !rule3_1Applies

/-- 40(12): the further capital gain on a gift of flow-through share class property. -/
def flowThroughGain (exemptionThreshold giftGain : Cents) : Cents := min exemptionThreshold giftGain

theorem returned_ignored (cs : List Contribution) (h : cs.all (·.returnedInSeries) = true) : countedContributions cs = 0 := by
  unfold countedContributions
  have : cs.filter (!·.returnedInSeries) = [] := by
    rw [List.filter_eq_nil_iff]; intro x hx
    have := List.all_eq_true.mp h x hx; simp [this]
  simp [this]

theorem gain_needs_rule (a : Cents) (cs : List Contribution) (d : Cents) : gain false a cs d = 0 := rfl

theorem flowThrough_le (t g : Cents) : flowThroughGain t g ≤ g := Nat.min_le_right _ _

def explain (applies : Bool) (additions : Cents) (cs : List Contribution) (deductions : Cents) : Finding :=
  ⟨decide (0 < gain applies additions cs deductions),
    [⟨s!"Contributions counted: {formatCents (countedContributions cs)}.", "ITA 40(3.13)"⟩,
     ⟨s!"Gain on the negative adjusted cost base: {formatCents (gain applies additions cs deductions)}.", "ITA 40(3.1)"⟩], []⟩

end Canteen.ITA.NegativeCostRules
