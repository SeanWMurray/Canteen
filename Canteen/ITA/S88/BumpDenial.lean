import Canteen.ITA.S88.WindingUp
import Canteen.Core.Answer

/-!
# Paragraphs 88(1)(c)(iii) to (vi) and (c.2) to (c.9): ineligible property, and the bump denial

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-1.txt` and `statute/ITA-88-1-c.2-c.9.txt`):

**88(1)(c)** The bump (`WindingUp`) is for capital property of the subsidiary held without interruption since the
parent last acquired control of it, other than **ineligible property**: (iii) depreciable property (with (c.7),
leasehold interests in and options on it); (iv) property distributed in a butterfly reorganization in which 55(2) would
apply but for 55(3)(b); (v) property the subsidiary acquired from the parent or a non-arm's length person (or property
substituted for it) as part of the series in which the parent acquired control; and (vi) property distributed where, as
part of the series that includes the winding-up, the parent acquired control of the subsidiary and any distributed
property (or property substituted for it) is acquired by (I) a person, other than a specified person, that was a
specified shareholder of the subsidiary during the series before the acquisition of control; (II) two or more such
persons who together would have been; or (III) a corporation (other than a specified person or the subsidiary) of which
such a person or group is a specified shareholder after the acquisition of control.

**(c.2)** (i) A specified person is the parent and those related to it (without 251(5)(b); a child of a deceased
individual related to the individual's siblings and their children); (i.1) not one made so mainly to avoid the denial;
(ii) partnerships and trusts are corporations, owned by value; (iii) a specified shareholder owns 10% of a class
(248(1)) other than a specified class, of the corporation or a related corporation with a significant interest in it;
a corporation is not its own specified shareholder; (iv) property acquired before the acquisition of control and not
owned after it is not acquired. **(c.3)** Substituted property includes property (other than specified property) more
than 10% of whose value is attributable to the distributed property, and property whose value is determinable primarily
by reference to it; but not money, property not owned after the acquisition of control, property described only because
specified property was received for subsidiary shares, the subsidiary's shares and debts the parent owned just before
the winding-up, or shares and debts whose value is not attributable to distributed property after the winding-up began.
**(c.4), (c.5), (c.9)** Specified property: parent shares (or rights to them) given for shares of the subsidiary (by the
parent or its 90% subsidiary) or issued for money only; parent debt given for subsidiary shares or for money only;
shares or debt of a taxable Canadian corporation given for subsidiary shares by it or by the parent as its 90%
subsidiary; and shares on an amalgamation with a wholly-owned subsidiary. **(c.8)** A specified class: paid-up capital
never below the consideration, non-voting, convertible only into specified classes, and redeemable for no more than the
consideration and unpaid dividends.

The holdings are given with 248(1) "specified shareholder" (a) to (c) and (c.2)(ii) already applied, by class; whether a
person is related to the parent, whether each class is a specified class, and whether each acquisition is direct or of
substituted property (with its facts) are given. (c.6) (control on an arrangement at the end of the day) is a fact.
-/

namespace Canteen.ITA.BumpDenial

/-- (c.8): a class of shares, and whether it is a specified class. -/
structure ShareClass where
  name : String
  /-- (i): paid-up capital never below the value of the consideration for the outstanding shares. -/
  pucAtLeastConsideration : Bool := false
  /-- (ii): non-voting for directors (except on default). -/
  nonVoting : Bool := false
  /-- (iii): convertible or exchangeable only into specified classes. -/
  convertsOnlyToSpecified : Bool := true
  /-- (iv): redeemable for no more than the consideration and unpaid dividends (besides an early redemption premium). -/
  redemptionCapped : Bool := false
  deriving Repr, DecidableEq, Inhabited

def ShareClass.specified (c : ShareClass) : Bool :=
  c.pucAtLeastConsideration && c.nonVoting && c.convertsOnlyToSpecified && c.redemptionCapped

/-- A holding of the subsidiary's (or a related corporation's) shares of a class: held, of issued. -/
structure Holding where
  shareClass : ShareClass
  held : Nat
  issued : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (c.2)(iii), 248(1): 10% or more of the issued shares of a class other than a specified class. -/
def specifiedShareholder (hs : List Holding) : Bool :=
  hs.any fun h => !h.shareClass.specified && 0 < h.issued && decide (h.issued ≤ 10 * h.held)

/-- A person in the series. -/
structure Person where
  name : String
  /-- (c.2)(i)(A) to (C): the parent, or related to it (on the (c.2) reading). -/
  relatedToParent : Bool := false
  /-- (c.2)(i.1): made a specified person mainly to avoid the denial. Often a judgment call. -/
  engineered : Answer := .fact false
  /-- Holdings of the subsidiary's shares (or of a related corporation with a significant interest in it) at some time in
  the series before the acquisition of control. -/
  holdingsBefore : List Holding := []
  deriving Repr, Inhabited

/-- (c.2)(i), (i.1): a specified person. -/
def Person.specified (p : Person) : Bool := p.relatedToParent && !p.engineered.value

/-- (c)(vi)(B): who acquires the property. -/
inductive Acquirer where
  /-- (I): one person. -/
  | person (p : Person)
  /-- (II): two or more persons, their holdings pooled. -/
  | group (ps : List Person)
  /-- (III): a corporation (not a specified person or the subsidiary) of which a (I) person, or a (II) group pooled, is
  a specified shareholder after the acquisition of control. -/
  | corporation (specifiedPerson : Bool) (ownedByTainted : Bool)
  deriving Repr, Inhabited

/-- (c)(vi)(B): the acquirer taints the property. -/
def Acquirer.taints : Acquirer → Bool
  | .person p => !p.specified && specifiedShareholder p.holdingsBefore
  | .group ps => ps.all (!·.specified) && 2 ≤ ps.length &&
      specifiedShareholder ((ps.map (·.holdingsBefore)).foldr (· ++ ·) [] |>.foldl (fun acc h =>
        match acc.find? (·.shareClass == h.shareClass) with
        | some _ => acc.map fun a => if a.shareClass == h.shareClass then { a with held := a.held + h.held } else a
        | none => acc ++ [h]) [])
  | .corporation sp tainted => !sp && tainted

/-- (c.4), (c.9): the kinds of specified property. -/
inductive SpecifiedKind where
  /-- (i)(A): a parent share (or right) given for a subsidiary share, by the parent or its 90% subsidiary ((c.5)). -/
  | parentShareForSubShare (byParentOrSpecifiedSub : Bool)
  /-- (i)(B): a parent share issued for money only. -/
  | parentShareForMoney
  /-- (ii)(A): parent debt given by the parent for a subsidiary share; (B) debt issued for money only. -/
  | parentDebtForSubShare
  | debtForMoney
  /-- (iii), (iv): shares or debt of a taxable Canadian corporation given for a subsidiary share, by it, or by the parent
  as its 90% subsidiary. -/
  | tccForSubShare (byItOrParentAsSpecifiedSub : Bool)
  /-- (v): shares on an amalgamation with a wholly-owned subsidiary, redeemed for money or parent shares or exchanged. -/
  | amalgamation
  deriving Repr, DecidableEq, Inhabited

def SpecifiedKind.qualifies : SpecifiedKind → Bool
  | .parentShareForSubShare b => b
  | .tccForSubShare b => b
  | _ => true

/-- (c.5): a specified subsidiary corporation: 90% of the votes and of the value. -/
def specifiedSubsidiary (votesBp valueBp : Nat) : Bool := decide (9000 ≤ votesBp) && decide (9000 ≤ valueBp)

/-- An acquisition, as part of the series, of distributed property or of other property. -/
structure Acquisition where
  acquirer : Acquirer
  /-- The distributed property itself. -/
  direct : Bool := false
  /-- (c.3)(i): the percentage (basis points) of the property's value attributable to distributed property. -/
  attributableBp : Nat := 0
  /-- (c.3)(ii): its value is determinable primarily by reference to the distributed property (or its proceeds). -/
  primarilyByReference : Bool := false
  /-- (c.4): it is specified property, of this kind. -/
  specifiedProperty : Option SpecifiedKind := none
  /-- (c.3)(iii) money; (iv) not owned after the acquisition of control (also (c.2)(iv)); (v) described only because
  specified property was received for subsidiary shares; (vi) the subsidiary's shares or debt the parent owned just
  before the winding-up; (vii) shares or debt whose value is not attributable to distributed property after the
  winding-up began. -/
  money : Bool := false
  ownedAfterControl : Bool := true
  onlyBecauseOfSpecified : Bool := false
  parentsSubsidiaryShares : Bool := false
  notAttributableAfterWindUp : Bool := false
  deriving Repr, Inhabited

def Acquisition.isSpecifiedProperty (a : Acquisition) : Bool := (a.specifiedProperty.map SpecifiedKind.qualifies).getD false

/-- (c.3): the property is the distributed property or substituted for it. -/
def Acquisition.substituted (a : Acquisition) : Bool :=
  a.ownedAfterControl && (a.direct ||
    (!a.money && !a.onlyBecauseOfSpecified && !a.parentsSubsidiaryShares && !a.notAttributableAfterWindUp &&
      ((!a.isSpecifiedProperty && decide (1000 < a.attributableBp)) || a.primarilyByReference)))

/-- A property of the subsidiary, for the bump. -/
structure Property where
  base : WindingUp.Property
  /-- A capital property of the subsidiary when the parent last acquired control, owned without interruption since. -/
  capitalSinceControl : Bool := true
  /-- (iii), (c.7): depreciable property (or a leasehold interest in or option on it). -/
  depreciable : Bool := false
  /-- (iv): distributed in a butterfly where 55(2) would apply but for 55(3)(b). -/
  butterfly : Bool := false
  /-- (v): acquired from the parent or a non-arm's length person in the series of the acquisition of control. -/
  fromNonArmsLength : Bool := false
  deriving Repr, Inhabited

structure Facts where
  /-- (vi)(A): the parent acquired control of the subsidiary as part of the series that includes the winding-up. -/
  controlInSeries : Bool
  /-- (vi)(B): the acquisitions, in the series, of distributed property or property substituted for it. -/
  acquisitions : List Acquisition := []
  deriving Repr, Inhabited

/-- (c)(vi): the denial: some distributed property (or substitute) goes to a tainted acquirer. -/
def denied (f : Facts) : Bool := f.controlInSeries && f.acquisitions.any fun a => a.substituted && a.acquirer.taints

/-- (c)(iii) to (vi): ineligible property. -/
def ineligible (f : Facts) (p : Property) : Bool := p.depreciable || p.butterfly || p.fromNonArmsLength || denied f

/-- (c): eligible for the bump. -/
def eligible (f : Facts) (p : Property) : Bool := p.capitalSinceControl && !ineligible f p

/-- The property as `WindingUp` takes it, with its eligibility decided. -/
def toWindingUp (f : Facts) (p : Property) : WindingUp.Property := { p.base with eligible := eligible f p }

/-! ## Truths -/

/-- Depreciable property is never bumped. -/
theorem depreciable_ineligible (f : Facts) (p : Property) (h : p.depreciable = true) : eligible f p = false := by
  simp [eligible, ineligible, h]

/-- (c)(vi): no denial where control was not acquired in the series. -/
theorem no_control_no_denial (f : Facts) (h : f.controlInSeries = false) : denied f = false := by simp [denied, h]

/-- (c.2)(i): property going only to persons related to the parent is not denied. -/
theorem specified_persons_ok (f : Facts) (h : ∀ a ∈ f.acquisitions, ∃ p, a.acquirer = .person p ∧ p.specified = true) :
    denied f = false := by
  unfold denied
  cases f.controlInSeries
  · rfl
  · simp only [Bool.true_and, List.any_eq_false]
    intro a ha
    obtain ⟨p, hp, hs⟩ := h a ha
    simp [hp, Acquirer.taints, hs]

/-- (c.3)(iii): money is never substituted property. -/
theorem money_not_substituted (a : Acquisition) (hd : a.direct = false) (hm : a.money = true) : a.substituted = false := by
  simp [Acquisition.substituted, hd, hm]

/-- (c.8): a class of voting shares is never a specified class. -/
theorem voting_not_specified (c : ShareClass) (h : c.nonVoting = false) : c.specified = false := by
  simp [ShareClass.specified, h]

end Canteen.ITA.BumpDenial
