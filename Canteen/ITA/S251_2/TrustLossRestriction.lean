import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# A trust's loss restriction event: 251.2(1), (2)(b), (3) to (7)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-251.2-1-2-b-3-7.txt`):

**251.2(2)(b)** A trust is subject to a loss restriction event when, after March 20, 2013 and after its creation, a
person becomes a majority-interest beneficiary (more than half of the value of all income or all capital interests),
or a group becomes a majority-interest group of beneficiaries. **(1)** A *fixed interest* depends on no discretion
other than commercial, arm's length and immaterial powers. An *investment fund* is a resident trust with
132(6)(c)-compliant units and only fixed-interest beneficiaries, a diversified investment policy, an undertaking limited
to investing, no control of a corporation, and no business property, real property, resource property, or more than 20%
of a class of a person's securities (unless no more than 10% of its equity value and of its liabilities). A
*subsidiary* of a person is an entity more than half of whose equity value the person and its affiliates hold
(directly or through other property). A *specified right* is a right to acquire or cause the redemption of equity
(other than one contingent on death, bankruptcy or disability).

**(3)** No one becomes a majority-interest beneficiary solely because of (a) an acquisition from an affiliated person,
by a person affiliated with the trust, by an estate on a death, or from such an estate by a person affiliated with the
deceased; (b) a variation, a power or a redemption, if every majority-interest beneficiary afterwards was affiliated
with the trust before; (c) a transfer of all the trust's equity for equity of a fresh entity not a subsidiary of, or
controlled by, anyone; (d) a transfer to an entity controlled by the same majority-interest beneficiaries throughout
the series; (e) a pre-March 21, 2013 written agreement; or (f) trading in an investment fund's units, not in a series
in which it stops being one. **(4)** One becomes a majority-interest beneficiary (a) when an existing one becomes the
subsidiary of an acquirer not affiliated with the trust, or (b) when two or more persons acquire equity in a series on
a distribution from, or redemption of equity of, another entity, unless an affiliate of that entity was already one,
one person holding it all would not be, or (b) already applied in the series. **(5)** Family members are affiliated;
acquisitions made to satisfy an affiliation condition are ignored; and value acquired or shifted, and specified rights
acquired, to avoid (2)(b) are ignored or treated as exercised. **(6)** The event occurs at the start of its day unless
the trust elects otherwise. **(7)** The year ending before it has its return and related filings due on the balance-due
day.

Values (in basis points of all interests), affiliations and the facts are given.
-/

namespace Canteen.ITA.TrustLossRestriction

open Canteen

/-! ## The event, 251.2(2)(b) -/

/-- 251.1(3): a majority-interest beneficiary: more than half of the value of the income or the capital interests. -/
def majority (incomeBp capitalBp : Nat) : Bool := decide (5000 < incomeBp) || decide (5000 < capitalBp)

/-- (2)(b): whether the trust has an event: a person (or group) becomes a majority-interest beneficiary after March 20,
2013 and after the trust's creation. -/
def becomes (beforeIncome beforeCapital afterIncome afterCapital : Nat) : Bool :=
  !majority beforeIncome beforeCapital && majority afterIncome afterCapital

def afterStart (created time : Date) : Bool :=
  decide (Date.toDays ⟨2013, 3, 20⟩ < time.toDays) && decide (created.toDays < time.toDays)

/-! ## Exceptions, 251.2(3) -/

inductive Cause where
  /-- (a)(i) to (iv): from an affiliate, by an affiliate of the trust, by an estate on a death, or from such an estate
  by an affiliate of the deceased. -/
  | affiliatedAcquisition (affiliated : Bool)
  /-- (b): a variation, power or redemption; whether every majority-interest beneficiary afterwards was affiliated
  with the trust before. -/
  | variation (allAffiliatedBefore : Bool)
  /-- (c): a transfer of all the equity to a fresh entity for its equity only, not then a subsidiary or controlled. -/
  | toFreshEntity (onlyEquity nominalBefore subsidiaryOrControlled : Bool)
  /-- (d): a transfer to an entity controlled by the same majority-interest beneficiaries throughout the series. -/
  | toControlledEntity (sameThroughout : Bool)
  /-- (e): a pre-March 21, 2013 written agreement. -/
  | grandfathered
  /-- (f): trading in an investment fund's units, and whether part of a series in which it stops being one. -/
  | fundTrading (investmentFund ceasesInSeries : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

def Cause.excepted : Cause → Bool
  | .affiliatedAcquisition a => a
  | .variation a => a
  | .toFreshEntity e n s => e && n && !s
  | .toControlledEntity s => s
  | .grandfathered => true
  | .fundTrading f c => f && !c
  | .other => false

/-- (5)(a)(iii): an affiliation obtained to satisfy a condition does not count. -/
def affiliationCounts (affiliated toSatisfyCondition : Bool) : Bool := affiliated && !toSatisfyCondition

/-! ## Deemed events, 251.2(4) -/

/-- (4)(a): an existing majority-interest beneficiary becomes a subsidiary of an acquirer. -/
def subsidiaryEvent (becameSubsidiary acquirerAffiliatedWithTrust alreadyApplied : Bool) : Bool :=
  becameSubsidiary && !acquirerAffiliatedWithTrust && !alreadyApplied

/-- (4)(b): two or more persons acquire equity in a series on a distribution or redemption by another entity; the
total acquired in basis points of income and capital interests. -/
def distributionEvent (acquirers : Nat) (affiliateWasMajority alreadyApplied : Bool) (totalIncomeBp totalCapitalBp : Nat) :
    Bool :=
  decide (2 ≤ acquirers) && !affiliateWasMajority && !alreadyApplied && majority totalIncomeBp totalCapitalBp

/-! ## The definitions, 251.2(1) -/

/-- "fixed interest": no discretion other than commercial, arm's length and immaterial powers. -/
def fixedInterest (discretion commercial armsLengthAcceptable immaterial : Bool) : Bool :=
  !discretion || (commercial && armsLengthAcceptable && immaterial)

/-- "investment fund" (b)(vi)(D): a holding of more than 20% of a class is allowed if no more than 10% of both the
equity value and the liabilities. -/
def securitiesOk (classBp equityBp liabilitiesBp : Nat) : Bool :=
  decide (classBp ≤ 2000) || (decide (equityBp ≤ 1000) && decide (liabilitiesBp ≤ 1000))

structure Fund where
  compliantUnits : Bool := true
  resident : Bool := true
  onlyFixedInterests : Bool := true
  diversified : Bool := true
  onlyInvesting : Bool := true
  controlsCorporation : Bool := false
  businessRealOrResourceProperty : Bool := false
  /-- Each holding: basis points of the class, of the equity value and of the liabilities. -/
  holdings : List (Nat × Nat × Nat) := []
  deriving Repr, DecidableEq, Inhabited

def Fund.investmentFund (f : Fund) : Bool :=
  f.compliantUnits && f.resident && f.onlyFixedInterests && f.diversified && f.onlyInvesting &&
    !f.controlsCorporation && !f.businessRealOrResourceProperty &&
    f.holdings.all fun (c, e, l) => securitiesOk c e l

/-- "subsidiary": the person and its affiliates hold more than half of the equity value (directly or through other
property). -/
def subsidiary (heldBp : Nat) : Bool := decide (5000 < heldBp)

/-- "specified right": unless contingent on death, bankruptcy or disability. -/
def specifiedRight (contingentOnDeathEtc : Bool) : Bool := !contingentOnDeathEtc

/-- (5)(b): the share tested: ignoring value acquired or shifted to avoid (2)(b), and with specified rights acquired
for that purpose treated as exercised (all in basis points of the trust). -/
def testedBp (held avoidanceValue rightsExercised : Nat) : Nat := held - avoidanceValue + rightsExercised

/-! ## Timing, 251.2(6), (7) -/

/-- (6): the event is at the start of its day unless the trust elects. -/
def eventAtStartOfDay (elected : Bool) : Bool := !elected

/-- (7): the return for the year ending before the event is due on the balance-due day. -/
def returnDue (balanceDue : Date) : Date := balanceDue

/-- The whole test: an event, unless an exception explains it. -/
def event (created time : Date) (bi bc ai ac : Nat) (cause : Cause) : Bool :=
  afterStart created time && becomes bi bc ai ac && !cause.excepted

theorem grandfathered_none (c t : Date) (bi bc ai ac : Nat) : event c t bi bc ai ac .grandfathered = false := by
  simp [event, Cause.excepted]

theorem no_change (c t : Date) (i k : Nat) (x : Cause) : event c t i k i k x = false := by
  simp [event, becomes]

theorem fixed_without_discretion (a b c : Bool) : fixedInterest false a b c = true := rfl

def explain (c t : Date) (bi bc ai ac : Nat) (x : Cause) : Finding :=
  ⟨event c t bi bc ai ac x,
    [⟨if event c t bi bc ai ac x then "The trust is subject to a loss restriction event."
        else "The trust is not subject to a loss restriction event.", "ITA 251.2(2)(b), (3)"⟩], []⟩

end Canteen.ITA.TrustLossRestriction
