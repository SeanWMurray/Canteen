import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 85.1, the rest: arrangements through a trust, the partnership and successor rules for (4), foreign
share-for-share exchanges, and SIFT wind-up exchanges

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-85.1-2.2-4.1-4.2-5-8.txt`):

**85.1(2.2), (6.1)** Under a court-approved arrangement, shares the purchaser issues to a trust in exchange for listed
shares disposed of solely for its widely traded listed shares are deemed issued to the vendor. **(4.1)** For (4)(a): a
partnership and another party deal at arm's length if any member does (or, both partnerships, if either or any of their
members do); and the acquirer is a non-resident not at arm's length if a member does not deal at arm's length with the
other party and the acquirer (or a member of it) is non-resident. **(4.2)** A particular person is a Canadian resident not
at arm's length with the taxpayer, a successor corporation (87(1) amalgamation, 88(1) wind-up, or a successor of one), or
a Canadian resident not at arm's length with either.

**85.1(5)** Subject to (3), (6) and 95(2), where a non-resident corporation issues its shares to a vendor in exchange for
shares of another non-resident corporation held as capital property, unless the vendor reports a gain or loss, the
vendor disposes of the exchanged shares at their adjusted cost base and acquires the new shares at that cost (taxable
Canadian property for 60 months if the old shares were). **(6)** Not where (a) they were not at arm's length before
(other than through the purchaser's 251(5)(b) right), (b) the vendor's group controls the purchaser or owns more than 50%
of its value immediately after, (c) the vendor received other consideration for the exchanged shares, (d) a foreign
affiliate vendor includes the gain in its FAPI, or (e) a foreign affiliate vendor's exchanged shares are excluded
property.

**85.1(7), (8)** A disposition before 2013 of SIFT wind-up entity equity to a taxable Canadian corporation, within a period of
no more than 60 days ending with the corporation owning all of it, solely for shares of a single class, without 85(1) or
(2): (a) the proceeds and the share's cost are the unit's cost amount; (b) taxable Canadian property carries over for 60
months; (c) a share worth more than the unit, or (d) a unit worth more than the share where the excess is a benefit
desired for a non-arm's length person, is a section 15 benefit; (e) the corporation's cost is the lesser of the unit's
value and B; (f) paid-up capital is ground by (A − B) × C/A, B being the contributed capital less returns of capital (D − E).

Residence, relationships, values, cost bases and contributed capital are given; amounts are rounded down.
-/

namespace Canteen.ITA.ForeignShareExchange

/-- (2.2), (6.1): whether shares issued to a trust under an arrangement count as issued to the vendor. -/
def throughTrust (courtApproved listedOld solelyListedWidelyTraded : Bool) : Bool :=
  courtApproved && listedOld && solelyListedWidelyTraded

/-- (4.1)(a): arm's length, given whether each member (of the partnership side) deals at arm's length with the other. -/
def armsLengthMembers (membersArmsLength : List Bool) : Bool := membersArmsLength.any id

/-- (4.1)(b): the acquirer is a non-arm's length non-resident: some member is not at arm's length, and the acquirer (or
some member of it) is non-resident. -/
def nonArmsNonResident (membersArmsLength : List Bool) (acquirerSideNonResident : Bool) : Bool :=
  membersArmsLength.any (!·) && acquirerSideNonResident

/-- (4.2): a particular person. -/
inductive Particular where
  | canadianNonArms
  | successor
  | canadianNonArmsWithEither
  | none
  deriving Repr, DecidableEq

def Particular.counts (p : Particular) : Bool := p != .none

/-- (5), (6): a foreign share-for-share exchange. -/
structure Exchange where
  acb : Cents
  value : Cents
  capitalProperty : Bool := true
  /-- The vendor reports a gain or loss. -/
  reports : Bool := false
  /-- (6)(a): not at arm's length before, other than through the purchaser's 251(5)(b) right. -/
  nonArmsBefore : Bool := false
  /-- (6)(b): the vendor's group controls the purchaser or owns more than 50% of its value after. -/
  controlsAfter : Bool := false
  /-- (6)(c): other consideration for the exchanged shares. -/
  boot : Bool := false
  /-- (6)(d), (e): a foreign affiliate vendor with the gain in FAPI, or excluded property. -/
  faapiOrExcluded : Bool := false
  wasTcp : Bool := false
  deriving Repr, DecidableEq

def Exchange.rolls (e : Exchange) : Bool :=
  e.capitalProperty && !e.reports && !e.nonArmsBefore && !e.controlsAfter && !e.boot && !e.faapiOrExcluded

/-- (5): the gain on the exchange (nil if it rolls). -/
def Exchange.gain (e : Exchange) : Cents := if e.rolls then 0 else e.value - e.acb

/-- (5): the cost of the new shares. -/
def Exchange.newCost (e : Exchange) : Cents := if e.rolls then e.acb else e.value

/-- (5): months after the exchange during which the new shares are taxable Canadian property. -/
def Exchange.tcpMonths (e : Exchange) : Nat := if e.rolls && e.wasTcp then 60 else 0

/-- (7), (8): a SIFT wind-up unit exchanged. -/
structure SiftUnit where
  costAmount : Cents
  unitValue : Cents
  shareValue : Cents
  /-- (8)(d): the excess of the unit's value is a benefit desired for a non-arm's length person. -/
  desiredBenefit : Bool := false
  /-- (8)(f) D and E: contributed capital and returns of capital for the unit. -/
  contributed : Cents
  returned : Cents := 0
  deriving Repr, DecidableEq

/-- (8)(f) B. -/
def SiftUnit.b (u : SiftUnit) : Cents := u.contributed - u.returned

/-- (8)(c), (d): the section 15 benefit. -/
def SiftUnit.benefit (u : SiftUnit) : Cents :=
  if u.unitValue < u.shareValue then u.shareValue - u.unitValue
  else if u.desiredBenefit then u.unitValue - u.shareValue else 0

/-- (8)(e): the corporation's cost of the unit. -/
def SiftUnit.corporationCost (u : SiftUnit) : Cents := min u.unitValue u.b

/-- (8)(f): the paid-up capital grind for a class: (A − B) × C / A. -/
def siftGrind (a b c : Cents) : Cents := if a = 0 then 0 else (a - b) * c / a

/-- (7): the conditions. -/
def siftApplies (before2013 periodDays : Nat) (ownsAllAtEnd soleConsideration no85 singleClass : Bool) : Bool :=
  decide (before2013 < 2013) && decide (periodDays ≤ 60) && ownsAllAtEnd && soleConsideration && no85 && singleClass

/-- (5): a rollover gives no gain. -/
theorem rolls_nil (e : Exchange) (h : e.rolls = true) : e.gain = 0 := by simp [Exchange.gain, h]

/-- (6)(c): boot breaks the rollover. -/
theorem boot_breaks (e : Exchange) (h : e.boot = true) : e.rolls = false := by simp [Exchange.rolls, h]

/-- (8)(f): never more than the class's increase. -/
theorem grind_le (a b c : Cents) : siftGrind a b c ≤ c := by
  unfold siftGrind; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.mul_le_mul_right c (Nat.sub_le a b))

/-- (8)(e): never more than the unit's value. -/
theorem cost_le (u : SiftUnit) : u.corporationCost ≤ u.unitValue := Nat.min_le_left _ _

def explain (e : Exchange) : Finding :=
  ⟨e.rolls,
    [⟨s!"Capital property, gain not reported: {e.capitalProperty && !e.reports}.", "ITA 85.1(5)"⟩,
     ⟨s!"Excluded by (6): {e.nonArmsBefore || e.controlsAfter || e.boot || e.faapiOrExcluded}.", "ITA 85.1(6)"⟩,
     ⟨s!"Gain: {e.gain}; cost of the new shares: {e.newCost}.", "ITA 85.1(5)(a), (b)"⟩], []⟩

end Canteen.ITA.ForeignShareExchange
