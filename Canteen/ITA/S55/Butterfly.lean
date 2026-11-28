import Canteen.ITA.S55.IntercorporateDividends

/-!
# Paragraph 55(3)(b) and subsections 55(3.02) to (3.5) and (6): butterfly reorganizations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-55.txt`):

**55(3)(b)** Subsection (2) does not apply to a dividend received (i) in the course of a reorganization
in which (A) a distributing corporation made a distribution to one or more transferee corporations,
and (B) the distributing corporation was wound up, or all its shares owned by each transferee
corporation immediately before the distribution were redeemed or cancelled (otherwise than on a
51(1), 85(1) or 86(1) exchange), and (ii) on a permitted redemption in relation to the distribution
or on the winding-up of the distributing corporation.

**55(1) "distribution"**: a direct or indirect transfer of a distributing corporation's property to
transferee corporations where, for each type of property it owned immediately before, each transferee
receives property of that type worth (or approximately) A × B / C: A the value of all the property of
that type, B the value of the distributing corporation's shares the transferee owned, C the value of
all its issued shares. **55(3.02)**: for a specified corporation's transfer to an acquiror, "each type of
property" and "property of that type" are read as "property".

**"permitted exchange"**: (a) a 51(1) or 86(1) exchange for shares of the distributing corporation
(not one resulting in an acquisition of control); or (b) an exchange by participants of shares of the
distributing corporation for shares of an acquiror in contemplation of the distribution where (i) only
participants own the acquiror's shares immediately after (other than directors' qualifying shares),
and either (ii) the acquiror owns all the participants' shares of the distributing corporation
immediately before the distribution, or (iii) each participant's acquiror shares are worth (or
approximately) (A × B / C) + D. **"permitted redemption"**: (a) by the distributing corporation of all
its shares owned by a transferee; (b) by a transferee (or its subsidiary wholly-owned corporation) of
all its shares acquired by the distributing corporation for the property transferred; (c) by the
distributing corporation, in contemplation, of all its shares of a specified class issued at value
(or issued in exchange for such). **"permitted acquisition"**: on a distribution, or on a permitted
exchange or redemption in relation to another distribution.

**"specified class"**: (a) paid-up capital immediately before the series not less than the value of the
consideration for the shares, (b) convertible only into shares of a specified class or of a transferee,
(c) entitled on redemption to no more than that consideration and unpaid dividends (other than an
early-redemption premium), (d) non-voting for directors except on default. **"qualified person"**: a person
at arm's length throughout the series whose specified-shareholder shares were, before the
distribution, exchanged for or amended into listed specified-class shares, (b) listed before, (c)
listed after, (d) specified-class but for conversion, (e) non-voting, (f) with no greater entitlement.
**"specified corporation"**: a distributing corporation (a) public or a specified wholly-owned
corporation of one, (b) whose shares are exchanged for an acquiror's in an exchange that would be a
permitted exchange read without (a) and (b)(ii), (c) that makes no distribution to a non-acquiror,
and (d) no acquiror of which makes a distribution, after 1998 and before three years after that exchange.

**55(3.1)** The butterfly is lost where (a) in contemplation of and before the distribution (unless by a
specified corporation), property became the distributing corporation's (or a controlled corporation's,
or a predecessor's), except by (i) an amalgamation of related corporations, (ii) an amalgamation of a
predecessor with corporations it controls, (iii) another butterfly, or (iv) a transfer among it and its
controlled corporations, or for money or non-convertible debt; (b) as part of the series (i) a vendor
(other than a qualified person) that was a specified shareholder disposed of shares of the
distributing or a transferee corporation (or property 10% or more of whose value derives from them),
and that property or a substitute was acquired, otherwise than on a permitted acquisition, exchange or
redemption, by an unrelated person or a partnership, (ii) control of the distributing or a transferee
corporation was acquired, otherwise than on such a transaction, or (iii) in contemplation, a share of
the distributing corporation was acquired, otherwise than on a permitted acquisition or exchange or an
amalgamation of predecessors, (A) by a transferee (or a person not at arm's length with it) from an
unrelated person or a partnership, (B) by a person acquiring control, or (C), (D) by a partnership or a
person connected with one; (c) a transferee received the dividend from a distributing corporation not
related to it immediately after the reorganization, and more than 10% of the value of the property it
received on the distribution (other than money and non-convertible debt) was, as part of the series,
acquired by unrelated persons (otherwise than in the ordinary course of business, before the
distribution for money or non-convertible debt, on a permitted acquisition, or on a related
amalgamation); (d) the same, the other way round, for a distributing corporation receiving the dividend
and the property it kept.

**55(3.2)** For (3.1)(b): (c) a person acquiring a share of the distributing corporation in contemplation of
the distribution is deemed not related to the person it acquired it from unless (i) it acquired all of
that person's shares, or (ii) it is related to the distributing corporation immediately after the
reorganization, (d) an individual acquiring a share from a personal trust in satisfaction of a capital
interest is deemed related to the trust, (e), (f) a redemption is an acquisition by the corporation
(not on a statutory right of dissent), (g) control is not acquired by incorporation or by a director's
qualifying shares, (h) each corporation (other than a qualified person) that is a shareholder and
specified shareholder of the distributing corporation is deemed a transferee. **55(3.3), (3.4)** For the
specified shareholder tests, a related corporation counts only with a significant interest, and shares
of a specified class are left out of the 10%. **55(3.5)** For (3.1)(c) and (d), an amalgamation of related
corporations is a continuation.

**55(6)** A share is deemed listed, for 116(6) and "taxable Canadian property", if (a) a dividend excluded
by (3)(b) is received in the reorganization; (b) in contemplation of it (i) the share is issued by a
public corporation in exchange for an old share of it, and (ii) exchanged for a share of another
public corporation in an exchange that would be a permitted exchange read without (a) and (b)(ii);
(c) immediately before, the old share is listed and not taxable Canadian property; and (d) the new
share is listed.

"Equal to or approximates" is a tolerance in cents given by the caller. Types of property are named
by the caller (cash and near-cash, investment and business property, in practice). "In contemplation
of", the series, being related, control, and the 51(1), 85(1) and 86(1) exchanges are facts; so are
(3.2)(e) to (h) and (3.5), which the caller applies in giving them. A specified wholly-owned
corporation of a public corporation is a fact. Three years after an exchange is the same day three
years later. More than 10% is strictly more.
-/

namespace Canteen.ITA.Butterfly

/-! ## 55(1) "distribution", with 55(3.02) -/

/-- A type of property the distributing corporation owned immediately before the transfer. -/
structure PropertyType where
  name : String
  /-- A: the value of all its property of the type. -/
  value : Cents
  deriving Repr, DecidableEq, Inhabited

structure Transferee where
  name : String
  /-- B: the value of the distributing corporation's shares it owned immediately before the transfer. -/
  sharesValue : Cents
  /-- The value of the property of each type it received, by the type's name. -/
  received : List (String × Cents)
  deriving Repr, DecidableEq, Inhabited

def Transferee.receivedOf (t : Transferee) (n : String) : Cents := ((t.received.filter (·.1 == n)).map (·.2)).sum
def Transferee.totalReceived (t : Transferee) : Cents := (t.received.map (·.2)).sum

/-- A × B / C. -/
def proRata (a b c : Cents) : Cents := if c = 0 then 0 else a * b / c

/-- Equal to or approximates, within the tolerance. -/
def near (x y tolerance : Cents) : Bool := x ≤ y + tolerance && y ≤ x + tolerance

structure Distribution where
  types : List PropertyType
  transferees : List Transferee
  /-- C: the value of all the distributing corporation's issued shares. -/
  issuedSharesValue : Cents
  /-- "Equal to or approximates": the difference allowed, in cents. -/
  tolerance : Cents := 0
  /-- 55(3.02): the transfer is by a specified corporation to an acquiror. -/
  bySpecifiedCorporationToAcquiror : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Distribution.totalValue (d : Distribution) : Cents := (d.types.map (·.value)).sum

/-- The transferee's pro-rata share of property of the type. -/
def Distribution.share (d : Distribution) (t : Transferee) (p : PropertyType) : Cents := proRata p.value t.sharesValue d.issuedSharesValue

/-- 55(1) "distribution": each transferee receives its pro-rata share of each type (of all the property, under 55(3.02)). -/
def Distribution.holds (d : Distribution) : Bool :=
  !d.transferees.isEmpty && d.transferees.all fun t =>
    if d.bySpecifiedCorporationToAcquiror then near t.totalReceived (proRata d.totalValue t.sharesValue d.issuedSharesValue) d.tolerance
    else d.types.all fun p => near (t.receivedOf p.name) (d.share t p) d.tolerance

/-! ## "permitted exchange", "permitted redemption", "specified class", "qualified person", "specified corporation" -/

structure Participant where
  name : String
  /-- (b)(iii) B: the value of its shares of the distributing corporation immediately before the exchange (not of a
  specified class none or all of which the acquiror acquired). -/
  distributingShares : Cents
  /-- D: the value of the acquiror's shares issued to it for shares of a specified class all of which the acquiror acquired. -/
  specifiedClassConsideration : Cents := 0
  /-- The value of its acquiror shares immediately before the distribution. -/
  acquirorShares : Cents
  deriving Repr, DecidableEq, Inhabited

/-- Permitted exchange (b): participants' shares of the distributing corporation for shares of an acquiror. -/
structure AcquirorExchange where
  /-- (b)(i): no acquiror share outstanding immediately after (other than directors' qualifying shares) is owned by
  anyone but a participant. -/
  onlyParticipants : Bool
  /-- (b)(ii): the acquiror owns, immediately before the distribution, all the participants' shares of the
  distributing corporation. -/
  ownsAll : Bool := false
  /-- (b)(iii) A: the acquiror's shares then outstanding (other than those issued for a specified class acquired whole). -/
  acquirorValue : Cents := 0
  /-- C: the distributing corporation's shares outstanding (other than such specified classes, and dissenters' shares). -/
  distributingValue : Cents := 0
  participants : List Participant := []
  tolerance : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (b)(iii): each participant's acquiror shares are worth (A × B / C) + D. -/
def AcquirorExchange.proportionate (e : AcquirorExchange) : Bool :=
  e.participants.all fun p =>
    near p.acquirorShares (proRata e.acquirorValue p.distributingShares e.distributingValue + p.specifiedClassConsideration) e.tolerance

def AcquirorExchange.permitted (e : AcquirorExchange) : Bool := e.onlyParticipants && (e.ownsAll || e.proportionate)

inductive Exchange where
  /-- (a): an exchange for shares of the distributing corporation to which 51(1) or 86(1) applies (or would). -/
  | rollover (section51or86 resultsInControlAcquisition : Bool)
  /-- (b). -/
  | toAcquiror (e : AcquirorExchange)
  deriving Repr, DecidableEq, Inhabited

def Exchange.permitted : Exchange → Bool
  | .rollover s c => s && !c
  | .toAcquiror e => e.permitted

inductive Redemption where
  /-- (a) by the distributing corporation, as part of the reorganization, of its shares owned by a transferee
  (`all`: all of them). -/
  | ofTransfereesShares (all : Bool)
  /-- (b) by a transferee (or its subsidiary wholly-owned corporation immediately after), of its shares the
  distributing corporation acquired for the property transferred. -/
  | ofDistributorsShares (all : Bool)
  /-- (c) by the distributing corporation, in contemplation, of its shares of a specified class, each issued for
  consideration of equal value (or in contemplation in exchange for such a share). -/
  | ofSpecifiedClass (all issuedAtValue : Bool)
  deriving Repr, DecidableEq, Inhabited

def Redemption.permitted : Redemption → Bool
  | .ofTransfereesShares a => a
  | .ofDistributorsShares a => a
  | .ofSpecifiedClass a v => a && v

/-- A class of the distributing corporation's shares. -/
structure ShareClass where
  /-- (a): paid-up capital immediately before the series. -/
  paidUpCapital : Cents
  /-- (a), (c): the value of the consideration for which the outstanding shares were issued. -/
  consideration : Cents
  /-- (b): convertible or exchangeable only into shares of a specified class or of a transferee. -/
  convertibleOnlyPermitted : Bool := true
  /-- (c): the most a holder may receive on a redemption, cancellation or acquisition by the corporation or a
  non-arm's length person, other than a premium for early redemption. -/
  redemptionEntitlement : Cents
  unpaidDividends : Cents := 0
  /-- (d): non-voting for directors, except on a failure or default. -/
  nonVoting : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 55(1) "specified class". -/
def ShareClass.specified (c : ShareClass) : Bool :=
  c.consideration ≤ c.paidUpCapital && c.convertibleOnlyPermitted &&
    c.redemptionEntitlement ≤ c.consideration + c.unpaidDividends && c.nonVoting

structure QualifiedPersonFacts where
  /-- Deals at arm's length with the distributing corporation throughout the series. -/
  armsLength : Bool
  /-- (a): before the distribution, all its specified-shareholder classes exchanged (as in permitted exchange (a))
  solely for shares of a specified class, or amended into one. -/
  exchangedOrAmended : Bool
  /-- (b), (c). -/
  listedBefore : Bool
  listedAfter : Bool
  /-- (d): the exchanged shares would be of a specified class if not convertible. -/
  specifiedButForConversion : Bool
  /-- (e): new (or amended) and exchanged shares non-voting except on default. -/
  nonVoting : Bool
  /-- (f). -/
  redemptionEntitlement : Cents
  consideration : Cents
  unpaidDividends : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 55(1) "qualified person". -/
def QualifiedPersonFacts.qualified (q : QualifiedPersonFacts) : Bool :=
  q.armsLength && q.exchangedOrAmended && q.listedBefore && q.listedAfter && q.specifiedButForConversion && q.nonVoting &&
    q.redemptionEntitlement ≤ q.consideration + q.unpaidDividends

structure SpecifiedCorporationFacts where
  /-- (a): a public corporation or a specified wholly-owned corporation of one. -/
  publicOrWhollyOwned : Bool
  /-- (b): the date of the exchange with the acquiror, and the exchange. -/
  exchangeDate : Date
  exchange : AcquirorExchange
  /-- (c): its distributions to corporations other than an acquiror. -/
  distributionsToOthers : List Date := []
  /-- (d): distributions by an acquiror. -/
  distributionsByAcquirors : List Date := []
  deriving Repr, DecidableEq, Inhabited

/-- (c), (d): after 1998 and before the day three years after the exchange. -/
def SpecifiedCorporationFacts.inWindow (s : SpecifiedCorporationFacts) (d : Date) : Bool :=
  !d.before ⟨1999, 1, 1⟩ && d.before ⟨s.exchangeDate.year + 3, s.exchangeDate.month, s.exchangeDate.day⟩

/-- 55(1) "specified corporation". -/
def SpecifiedCorporationFacts.specified (s : SpecifiedCorporationFacts) : Bool :=
  s.publicOrWhollyOwned && s.exchange.onlyParticipants && s.exchange.proportionate &&
    !(s.distributionsToOthers.any s.inWindow) && !(s.distributionsByAcquirors.any s.inWindow)

/-! ## Specified shareholders, with 55(3.3) and (3.4) -/

/-- A holding of a class of shares, of the corporation or of a related corporation counted by 55(3.3) (one with a
significant direct or indirect interest in the corporation's shares). -/
structure Holding where
  owned : Nat
  issued : Nat
  /-- (3.4): a class that is a specified class. -/
  specifiedClass : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 248(1) "specified shareholder" (10% or more of the issued shares of a class), with 55(3.4) leaving out shares
of a specified class where it applies. -/
def specifiedShareholder (holdings : List Holding) (leaveOutSpecifiedClass : Bool := true) : Bool :=
  holdings.any fun h => 0 < h.issued && h.issued ≤ 10 * h.owned && !(leaveOutSpecifiedClass && h.specifiedClass)

/-! ## 55(3.1) -/

inductive PriorException where
  /-- (a)(i) an amalgamation of corporations each related to the distributing corporation. -/
  | relatedAmalgamation
  /-- (a)(ii) an amalgamation of a predecessor with corporations it controls. -/
  | predecessorAmalgamation
  /-- (a)(iii) another reorganization with a dividend 55(3)(b) excludes. -/
  | otherButterfly
  /-- (a)(iv)(A), (B) a disposition among the distributing corporation (or a predecessor) and corporations it controls. -/
  | withinGroup
  /-- (a)(iv)(C) a disposition by any of them for money or non-convertible debt only. -/
  | forMoney
  deriving Repr, DecidableEq, Inhabited

/-- (3.1)(a): property that became the distributing corporation's (or a controlled corporation's, or a
predecessor's) in contemplation of and before the distribution. -/
structure PriorAcquisition where
  description : String
  exception : Option PriorException := none
  deriving Repr, DecidableEq, Inhabited

/-- (3.1)(b)(i): a disposition by a vendor. -/
structure VendorSale where
  /-- (A): a share of the distributing or a transferee corporation, or property 10% or more of whose value was
  derived from such shares at any time in the series. -/
  sharesOrDerived : Bool
  /-- (B), (3.2)(a), (3.3), (3.4): the vendor's holdings in the distributing or transferee corporation. -/
  vendorHoldings : List Holding
  /-- (B): the vendor is a qualified person. -/
  vendorQualified : Bool := false
  /-- (C): the property or a substitute was acquired by an unrelated person (or one who ceased to be related) or a
  partnership. -/
  acquiredByUnrelated : Bool
  /-- (C): otherwise than on a permitted acquisition, exchange or redemption. -/
  permitted : Bool := false
  deriving Repr, DecidableEq, Inhabited

def VendorSale.counts (v : VendorSale) : Bool :=
  v.sharesOrDerived && specifiedShareholder v.vendorHoldings && !v.vendorQualified && v.acquiredByUnrelated && !v.permitted

/-- (3.1)(b)(ii): an acquisition of control of the distributing or a transferee corporation. -/
structure ControlAcquisition where
  permitted : Bool := false
  /-- (3.2)(g): solely by incorporation, or by shares acquired solely to qualify as a director. -/
  incorporationOrDirector : Bool := false
  deriving Repr, DecidableEq, Inhabited

def ControlAcquisition.counts (c : ControlAcquisition) : Bool := !c.permitted && !c.incorporationOrDirector

inductive Acquirer where
  /-- (iii)(A) a transferee, or a person or partnership not at arm's length with it. -/
  | transferee
  /-- (iii)(B) a person, or a member of a group, who acquired control of the distributing corporation in the series. -/
  | controller
  /-- (iii)(C), (D) a partnership with an interest held by such a person, or a person not at arm's length with either. -/
  | connected
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (3.1)(b)(iii): a share of the distributing corporation acquired in contemplation of the distribution. -/
structure ShareAcquisition where
  acquirer : Acquirer
  /-- On a permitted acquisition or exchange, or an amalgamation of predecessors of the distributing corporation. -/
  permitted : Bool := false
  /-- (A): acquired from a partnership. -/
  fromPartnership : Bool := false
  /-- (A): the acquirer and the person it acquired from are related, apart from (3.2)(c). -/
  fromRelated : Bool := true
  /-- (3.2)(c)(i): it acquired all the shares of the distributing corporation that person owned in the series. -/
  acquiredAll : Bool := false
  /-- (3.2)(c)(ii): immediately after the reorganization, it was related to the distributing corporation. -/
  relatedAfter : Bool := false
  /-- (3.2)(d): an individual acquiring it from a personal trust in satisfaction of a capital interest. -/
  fromPersonalTrust : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (3.2)(c), (d): related, in respect of the acquisition. -/
def ShareAcquisition.related (s : ShareAcquisition) : Bool :=
  s.fromPersonalTrust || (s.fromRelated && (s.acquiredAll || s.relatedAfter))

def ShareAcquisition.counts (s : ShareAcquisition) : Bool :=
  !s.permitted && match s.acquirer with
    | .transferee => s.fromPartnership || !s.related
    | .controller => true
    | .connected => true
    | .other => false

inductive LaterException where
  /-- (A)(I) in the ordinary course of business. -/
  | ordinaryCourse
  /-- (A)(II) before the distribution, for money or non-convertible debt only. -/
  | beforeForMoney
  /-- (B) on a permitted acquisition. -/
  | permittedAcquisition
  /-- (C) on an amalgamation of corporations related to each other immediately before. -/
  | relatedAmalgamation
  deriving Repr, DecidableEq, Inhabited

/-- (3.1)(c)(ii), (d)(ii): property acquired, as part of the series, from the recipient's side. -/
structure LaterAcquisition where
  description : String
  /-- Its value at the time of acquisition. -/
  value : Cents
  /-- (i): by a person not related (or ceasing to be related) to the dividend recipient, or a partnership. -/
  byUnrelated : Bool := true
  exception : Option LaterException := none
  /-- (ii): money, non-convertible debt, a share of the recipient, or property more than 10% of whose value is
  attributable to such shares. -/
  excludedKind : Bool := false
  /-- (ii)(A) to (C): property received on the distribution (or kept, for (d)), or more than 10% attributable to it,
  or to which its value was attributable. -/
  described : Bool := true
  deriving Repr, DecidableEq, Inhabited

def LaterAcquisition.counts (a : LaterAcquisition) : Bool := a.byUnrelated && a.exception.isNone && !a.excludedKind && a.described

inductive Recipient where
  /-- (3.1)(c): a transferee receives the dividend from the distributing corporation. -/
  | transferee
  /-- (3.1)(d): the distributing corporation receives it from a transferee. -/
  | distributing
  deriving Repr, DecidableEq, Inhabited

/-- 55(3.1)(c) or (d). -/
structure LaterTest where
  recipient : Recipient := .transferee
  /-- The dividend payer and recipient are related immediately after the reorganization. -/
  relatedAfter : Bool := true
  acquisitions : List LaterAcquisition := []
  /-- The value at the distribution of the property (other than money and non-convertible debt) the transferee
  received ((c)), or the distributing corporation kept ((d)). -/
  base : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def LaterTest.acquired (t : LaterTest) : Cents := ((t.acquisitions.filter (·.counts)).map (·.value)).sum

/-- More than 10% acquired by unrelated persons, where the two are not related after. -/
def LaterTest.fails (t : LaterTest) : Bool := !t.relatedAfter && t.base < 10 * t.acquired

/-! ## The reorganization -/

inductive Occasion where
  | permittedRedemption (r : Redemption)
  | windingUp
  | other
  deriving Repr, DecidableEq, Inhabited

structure Reorganization where
  distribution : Distribution
  /-- (3)(b)(i)(B): the distributing corporation was wound up. -/
  woundUp : Bool := false
  /-- (3)(b)(i)(B): all its shares owned by each transferee immediately before the distribution were redeemed or
  cancelled, otherwise than on a 51(1), 85(1) or 86(1) exchange. -/
  transfereesSharesRedeemed : Bool := false
  /-- (3)(b)(ii): what the dividend was received on. -/
  dividendOn : Occasion
  /-- The distributing corporation is a specified corporation in relation to the distribution. -/
  specifiedCorporation : Option SpecifiedCorporationFacts := none
  priorAcquisitions : List PriorAcquisition := []
  vendorSales : List VendorSale := []
  controlAcquisitions : List ControlAcquisition := []
  shareAcquisitions : List ShareAcquisition := []
  later : LaterTest := {}
  deriving Repr, DecidableEq, Inhabited

def Reorganization.bySpecifiedCorporation (r : Reorganization) : Bool := match r.specifiedCorporation with
  | some s => s.specified
  | none => false

def Reorganization.onOccasion (r : Reorganization) : Bool := match r.dividendOn with
  | .permittedRedemption x => x.permitted
  | .windingUp => r.woundUp
  | .other => false

/-- (3.1)(a). -/
def Reorganization.priorProperty (r : Reorganization) : Bool :=
  !r.bySpecifiedCorporation && r.priorAcquisitions.any (·.exception.isNone)

def Reorganization.laterCite (r : Reorganization) : String := match r.later.recipient with
  | .transferee => "ITA 55(3.1)(c)"
  | .distributing => "ITA 55(3.1)(d)"

/-- Paragraph 55(3)(b), with 55(3.1). -/
statute paragraph55_3_b (r : Reorganization) named "paragraph 55(3)(b)" cites "ITA 55(3)(b)"
  applies where
    | "(1) distribution" := (Rule.clause "(1) distribution" "ITA 55(1) \"distribution\"; 55(3.02)" (fun r : Reorganization => r.distribution.holds)
        "Each transferee received its pro-rata share, by value, of each type of the distributing corporation's property."
        "Not every transferee received its pro-rata share of each type of property: there is no distribution.")
    | "(3)(b)(i)(B)" := (Rule.clause "(3)(b)(i)(B)" "ITA 55(3)(b)(i)(B)" (fun r : Reorganization => r.woundUp || r.transfereesSharesRedeemed)
        "The distributing corporation was wound up, or all its shares owned by the transferees were redeemed or cancelled."
        "The distributing corporation was neither wound up nor were the transferees' shares of it redeemed or cancelled.")
    | "(3)(b)(ii)" := (Rule.clause "(3)(b)(ii)" "ITA 55(3)(b)(ii); 55(1) \"permitted redemption\"" Reorganization.onOccasion
        "The dividend was received on a permitted redemption or on the winding-up."
        "The dividend was not received on a permitted redemption or on the winding-up.")
  except where
    | "(3.1)(a)" := (Rule.clause "(3.1)(a)" "ITA 55(3.1)(a)" Reorganization.priorProperty
        "In contemplation of the distribution, property became the distributing corporation's otherwise than in a way (3.1)(a) allows."
        "No property became the distributing corporation's in contemplation of the distribution, except as (3.1)(a) allows (or it is a specified corporation).")
    | "(3.1)(b)(i)" := (Rule.clause "(3.1)(b)(i)" "ITA 55(3.1)(b)(i); 55(3.2)(a), (3.3), (3.4)" (fun r : Reorganization => r.vendorSales.any (·.counts))
        "A specified shareholder (not a qualified person) disposed of shares, and they or a substitute went to an unrelated person."
        "No specified shareholder's shares went, in the series, to an unrelated person.")
    | "(3.1)(b)(ii)" := (Rule.clause "(3.1)(b)(ii)" "ITA 55(3.1)(b)(ii); 55(3.2)(g)" (fun r : Reorganization => r.controlAcquisitions.any (·.counts))
        "Control of the distributing or a transferee corporation was acquired in the series."
        "No acquisition of control of the distributing or a transferee corporation.")
    | "(3.1)(b)(iii)" := (Rule.clause "(3.1)(b)(iii)" "ITA 55(3.1)(b)(iii); 55(3.2)(c), (d)" (fun r : Reorganization => r.shareAcquisitions.any (·.counts))
        "In contemplation of the distribution, a share of the distributing corporation was acquired as (3.1)(b)(iii) describes."
        "No share of the distributing corporation was acquired as (3.1)(b)(iii) describes.")
    | "(3.1)(c), (d)" := (Rule.clause "(3.1)(c), (d)" "ITA 55(3.1)(c), (d); 55(3.5)" (fun r : Reorganization => r.later.fails)
        "More than 10% of the property received (or kept) on the distribution went, as part of the series, to unrelated persons, and the two corporations are not related after."
        "Not more than 10% of the property received (or kept) went to unrelated persons, or the two corporations are related after.")

/-- A qualifying butterfly. -/
def qualifies (r : Reorganization) : Bool := paragraph55_3_b.holds r

/-- The 55(2) facts, with 55(3)(b) decided. -/
def withButterfly (d : IntercorporateDividends.Facts) (r : Reorganization) : IntercorporateDividends.Facts :=
  { d with butterfly := qualifies r }

/-- Paragraph 55(3)(b), as a rule. -/
def rule : Rule Reorganization := paragraph55_3_b

/-! ## 55(6) -/

structure ReorganizationShare where
  /-- (a): a dividend 55(3)(b) excludes is received in the course of the reorganization. -/
  butterflyDividend : Bool
  /-- (b)(i): issued to the taxpayer by a public corporation in exchange for an old share of it. -/
  issuedForOldShare : Bool
  /-- (b)(ii): exchanged for a share of another public corporation, in an acquiror exchange. -/
  exchange : AcquirorExchange
  /-- (c). -/
  oldShareListed : Bool
  oldShareTCP : Bool
  /-- (d). -/
  newShareListed : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 55(6): the share is deemed listed, for 116(6) and "taxable Canadian property". -/
def ReorganizationShare.deemedListed (s : ReorganizationShare) : Bool :=
  s.butterflyDividend && s.issuedForOldShare && s.exchange.onlyParticipants && s.exchange.proportionate &&
    s.oldShareListed && !s.oldShareTCP && s.newShareListed

/-! ## Truths -/

/-- An exactly pro-rata split, by every type, is a distribution. -/
theorem exact_pro_rata (d : Distribution) (h : d.transferees ≠ []) (hs : d.bySpecifiedCorporationToAcquiror = false)
    (he : ∀ t ∈ d.transferees, ∀ p ∈ d.types, t.receivedOf p.name = d.share t p) : d.holds = true := by
  unfold Distribution.holds
  simp only [hs, Bool.false_eq_true, ite_false, Bool.and_eq_true, List.all_eq_true]
  refine ⟨by cases hd : d.transferees <;> simp_all, fun t ht p hp => ?_⟩
  simp [near, he t ht p hp]

/-- (3.1)(b)(i): a qualified person's sale never takes the butterfly away. -/
theorem qualified_vendor (v : VendorSale) (h : v.vendorQualified = true) : v.counts = false := by
  simp [VendorSale.counts, h]

/-- (3.4): holding only shares of a specified class does not make a vendor a specified shareholder. -/
theorem specified_class_only (hs : List Holding) (h : ∀ x ∈ hs, x.specifiedClass = true) : specifiedShareholder hs = false := by
  unfold specifiedShareholder
  rw [List.any_eq_false]
  intro x hx
  simp [h x hx]

/-- (3.1)(c), (d): related after the reorganization, the 10% test never fails. -/
theorem related_after (t : LaterTest) (h : t.relatedAfter = true) : t.fails = false := by
  simp [LaterTest.fails, h]

/-- (3.1)(c), (d): 10% exactly is not more than 10%. -/
theorem ten_percent (t : LaterTest) (h : t.base = 10 * t.acquired) : t.fails = false := by
  simp [LaterTest.fails, h]

/-- (3.1)(a) does not reach a specified corporation's distribution. -/
theorem specified_corporation_prior (r : Reorganization) (h : r.bySpecifiedCorporation = true) : r.priorProperty = false := by
  simp [Reorganization.priorProperty, h]

/-- A qualifying butterfly takes the dividend out of 55(2). -/
theorem butterfly_not_caught (d : IntercorporateDividends.Facts) (r : Reorganization) (h : qualifies r = true) :
    IntercorporateDividends.caught (withButterfly d r) = 0 := by
  simp [IntercorporateDividends.caught, IntercorporateDividends.subsection55_2, withButterfly, h]

end Canteen.ITA.Butterfly
