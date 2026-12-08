import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Acquisitions of control deemed and denied: 256(7)(a)(i)(E), (a)(ii)(B), (b) to (j), and 256(8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-256-7-8.txt`):

**256(7)(a)** Control is not acquired solely because of (i)(E) a corporation's acquisition of shares on a 55(1)
distribution by a specified corporation in a 55(3)(b) reorganization, or (ii)(B) a redemption, cancellation or change
of rights of shares held by an estate, where each controller after was related to the corporation immediately before
the death. **(b)** On an amalgamation, (i) control is not acquired solely because of it, except that (ii) whoever
controls the new corporation and did not control a predecessor is deemed to have acquired control of that predecessor
(and the corporations it controlled) just before, and (iii) control of each predecessor is deemed acquired unless (A) it
was related to each other predecessor, (B) one person acquiring all the new shares its shareholders (or a controlling
predecessor's) received would have controlled the new corporation, or (C) the clause would deem control of every
predecessor acquired on an amalgamation of two corporations, or of two parents and subsidiaries they would control if
one person held their shares. **(c)** Where two or more persons exchange shares of a corporation for shares of an
acquiring corporation, control of the acquiring corporation (and what it controls) is acquired unless (i) the two
were related, or (ii) one person acquiring all the shares the transferors received would not control it. **(c.1)**
Two or more persons acquiring shares of a corporation for interests in a SIFT trust, SIFT partnership or REIT (as part
of a series) acquire control of it unless (i) an affiliated person held more than 50% of each corporation's shares by
value throughout since the latest of July 14, 2008, its creation and the last acquisition of control by such a person,
(ii) one person acquiring all the securities would neither control it nor hold more than 50% of its shares by value,
or (iii) (c.1) already applied in the series. **(c.2)** The same for interests in a partnership or trust, with (i)
an affiliated person holding more than 50% immediately before, and (iii) (c.1) applying, or (c.1) or (c.2) having
applied, in the series. **(d)** A corporation that takes shares of a particular corporation for consideration that
includes its own shares does not acquire control of it if, immediately after, both are controlled by those who
controlled the particular corporation before and who do not, in the series, cease to control the acquirer. **(e)** A
corporation that acquires shares of another solely for its own shares does not acquire control of it where,
immediately after (or on completion of a plan of arrangement), it owns all the shares of each class (other than a
specified class under 88(1)(c.8)), is not controlled by anyone, and those shares are at least 95% of the value of its
assets. **(f)** A trust that is the only beneficiary of another trust, and is a (c) "SIFT trust wind-up event" trust,
does not acquire control of a corporation the other trust controlled because of the other trust's distribution of its
shares. **(g)** A corporation does not acquire control of another on a SIFT trust wind-up event distribution by a trust
whose only beneficiary it is, where the trust controlled the other, the corporation became the only beneficiary in a
series in which two or more persons exchanged their trust interests for its shares, and one person acquiring all those
shares would control it with more than 50% of its shares by value. **(h)** A trust's loss restriction event (after
September 12, 2013) is an acquisition of control of every corporation the trust (or a group including it) controls.
**(i)** A change of trustee is not an acquisition of control of a corporation the trust controls if it is not part of a
series changing the beneficial ownership of the trust's property and no distribution depends on a discretionary power.
**(j)** Nor is a change of trustee of an employee ownership trust that remains one.

**256(8)** Where a taxpayer acquires a 251(5)(b) right to a share, and one of the main purposes is to avoid a limit on
losses or resource expenses, 10(10), 13(24), 37(1)(h), 55(2), 88(1)(c.3), 111(4), (5.1), (5.3), 181.1(7), 190.1(6),
251.2(2), the 127(9) investment tax credit limits or 251.1, or to affect section 80, the taxpayer is treated, for
deciding whether control was acquired, as having exercised the right at that time.

Relationships, affiliation, control (before, after and hypothetically), values and purposes are given. Who controls is
`ControlExceptions` and `RelatedPersons`; 256(7)(a)(i)(A) to (D), (ii)(A) and (iii) are in `LossRestrictionEvent`,
which also takes the consequences.
-/

namespace Canteen.ITA.ControlAcquisition

open Canteen

/-! ## 256(7)(a): further exceptions -/

/-- (a)(i)(E): shares acquired on a 55(1) distribution in a reorganization whose dividend 55(3)(b) protects. -/
def butterflyException (distribution protectedBy55_3b : Bool) : Bool := distribution && protectedBy55_3b

/-- (a)(ii)(B): a redemption or change of rights of an estate's shares, each controller after related to the
corporation immediately before the death. -/
def estateRedemptionException (estateHeldShares controllersRelatedBeforeDeath : Bool) : Bool :=
  estateHeldShares && controllersRelatedBeforeDeath

/-! ## 256(7)(b): amalgamations -/

structure Predecessor where
  /-- (ii): the controllers of the new corporation controlled this predecessor immediately before (true if no one
  controls the new corporation). -/
  controlledByNewControllers : Bool
  /-- (iii)(A): related (other than by a 251(5)(b) right) to each other predecessor. -/
  relatedToEachOther : Bool
  /-- (iii)(B): one person acquiring all the new shares its shareholders (or a controlling predecessor's) received
  would control the new corporation. -/
  shareholdersWouldControl : Bool
  /-- A subsidiary in (iii)(C)(II) (the two parents' shares in it would give one person control). -/
  subsidiary : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (iii) before clause (C). -/
def Predecessor.iiiRaw (p : Predecessor) : Bool := !p.relatedToEachOther && !p.shareholdersWouldControl

/-- (iii)(C): two corporations, or two parents with subsidiaries. -/
def mergerOfEquals (ps : List Predecessor) : Bool :=
  ps.all Predecessor.iiiRaw && (ps.filter (!·.subsidiary)).length == 2

/-- (b): control of each predecessor is deemed acquired, under (ii) or (iii); otherwise (i) it is not. -/
def amalgamation (ps : List Predecessor) : List Bool :=
  ps.map fun p => !p.controlledByNewControllers || (p.iiiRaw && !mergerOfEquals ps)

/-! ## 256(7)(c), (c.1), (c.2): exchanges -/

/-- (c): a share-for-share exchange by two or more transferors. -/
def shareExchange (transferors : Nat) (related oneWouldControl : Bool) (aException : Bool := false) : Bool :=
  !aException && decide (2 ≤ transferors) && !related && oneWouldControl

structure Conversion where
  /-- (c.1) for a SIFT trust, SIFT partnership or REIT; otherwise (c.2) for a partnership or trust. -/
  sift : Bool
  acquirers : Nat
  /-- (i): an affiliated person held more than 50% by value (throughout the (c.1) period, or immediately before). -/
  affiliatedMajority : Bool
  /-- (ii): one person acquiring all the securities would control the corporation, and the value acquired. -/
  oneWouldControl : Bool
  acquiredValue : Cents
  sharesValue : Cents
  /-- (iii): (c.1) applies (for (c.2)), or (c.1) or (c.2) already applied in the series. -/
  alreadyApplied : Bool := false
  siftApplies : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (c.1)(ii), (c.2)(ii): not controlling and not more than 50% by value. -/
def Conversion.small (c : Conversion) : Bool := !c.oneWouldControl && decide (2 * c.acquiredValue ≤ c.sharesValue)

/-- (c.1), (c.2): control is deemed acquired. -/
def conversion (c : Conversion) : Bool :=
  decide (2 ≤ c.acquirers) && !c.affiliatedMajority && !c.small && !c.alreadyApplied && (c.sift || !c.siftApplies)

/-! ## 256(7)(d), (e): new holding corporations -/

/-- (d): the same controllers before and after, who stay in control of the acquirer. -/
def holdingInsertion (sharesInConsideration sameControllers keptControl : Bool) : Bool :=
  sharesInConsideration && sameControllers && keptControl

structure PublicInsertion where
  solelyShares : Bool
  ownsAllShares : Bool
  acquirerUncontrolled : Bool
  sharesValue : Cents
  assetsValue : Cents
  /-- (ii): the conditions are met on completion of a plan of arrangement instead. -/
  planOfArrangement : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (e): control is deemed not acquired. -/
def PublicInsertion.protected (p : PublicInsertion) : Bool :=
  p.solelyShares && p.ownsAllShares && p.acquirerUncontrolled && decide (100 * p.sharesValue ≥ 95 * p.assetsValue)

/-! ## 256(7)(f) to (j): trusts -/

/-- (f): a sole-beneficiary trust receiving shares the other trust controlled, on a SIFT trust wind-up event. -/
def trustOfTrust (soleBeneficiary windUpTrust otherControlled : Bool) : Bool :=
  soleBeneficiary && windUpTrust && otherControlled

/-- (g): a corporation that is the trust's sole beneficiary, the trust controlling the other corporation, two or more
persons having exchanged their interests for its shares and one holding them all controlling it with more than half
its value. -/
def siftWindUp (soleBeneficiary trustControlled exchanges oneWouldControl : Bool) (exchangedValue sharesValue : Cents) :
    Bool :=
  soleBeneficiary && trustControlled && exchanges && oneWouldControl && decide (sharesValue < 2 * exchangedValue)

/-- (h): a trust's loss restriction event is an acquisition of control of the corporations it controls. -/
def trustEvent (lossRestrictionEvent trustControls : Bool) : Bool := lossRestrictionEvent && trustControls

/-- (i), (j): a change of trustee that is not an acquisition of control. -/
def trusteeChange (beneficialChangeInSeries discretionary employeeOwnershipTrustAfter : Bool) : Bool :=
  employeeOwnershipTrustAfter || (!beneficialChangeInSeries && !discretionary)

/-! ## 256(8): deemed exercise of rights -/

/-- 256(8): control is tested as if a 251(5)(b) right were exercised, where avoiding a listed rule is a main purpose. -/
def controlAcquired (controlWithoutRight controlIfExercised rightAcquired mainPurpose : Bool) : Bool :=
  controlWithoutRight || (rightAcquired && mainPurpose && controlIfExercised)

def explain (ps : List Predecessor) : Finding :=
  let r := amalgamation ps
  ⟨r.any id, [
    ⟨s!"Amalgamation of {ps.length} corporations: control is deemed acquired of {(r.filter id).length} of them" ++
      (if mergerOfEquals ps then ", none by (iii), a merger of two." else "."), "ITA 256(7)(b)"⟩], []⟩

/-! ## Truths -/

/-- (b)(iii)(C): an amalgamation of two unrelated corporations of which neither's shareholders would control the new
one, and whose controllers (if any) controlled each, is not an acquisition of control of either. -/
theorem merger_of_two (p q : Predecessor) (hp : p.controlledByNewControllers = true)
    (hq : q.controlledByNewControllers = true) (hs : p.subsidiary = false) (hs' : q.subsidiary = false)
    (h1 : p.iiiRaw = true) (h2 : q.iiiRaw = true) : amalgamation [p, q] = [false, false] := by
  simp [amalgamation, mergerOfEquals, hp, hq, hs, hs', h1, h2]

/-- (c): related parties never trigger the deeming. -/
theorem related_exchange (n : Nat) (w a : Bool) : shareExchange n true w a = false := by simp [shareExchange]

/-- 256(8) only adds: control that exists without the right is still control. -/
theorem rights_only_add (a e r m : Bool) (h : a = true) : controlAcquired a e r m = true := by
  simp [controlAcquired, h]

/-- (e) needs the 95% test. -/
theorem public_needs_value (p : PublicInsertion) (h : 100 * p.sharesValue < 95 * p.assetsValue) :
    p.protected = false := by
  simp [PublicInsertion.protected, Nat.not_le.mpr h]

end Canteen.ITA.ControlAcquisition
