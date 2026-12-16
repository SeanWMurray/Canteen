import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Short-term, taxable and term preferred shares, taxable RFI shares and grandfathered shares: 248(1) and Regulation
# 6201

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-248-1-preferred-shares-ITR-6201.txt`):

**248(1) "short-term preferred share"** A share (not grandfathered) issued after December 15, 1987 that (a) the
corporation or a specified person is or may be required, within 5 years after its issue, to redeem, acquire or cancel or
whose paid-up capital it must reduce (not only on death or by a conversion right; an agreement to buy at no more than
fair market value, or within 60 days at no more than the greater of the values then and at the agreement, is
disregarded, the latter only for a share that would not otherwise be a taxable preferred share), or (b) that is
convertible within 5 years unless only into shares (or rights to shares) that would not be short-term preferred shares,
cash in lieu of fractions counting only if part of an avoidance series. (c) A change to the relevant terms re-issues it;
(d) a share issued or changed to avoid 191.1(1) because of a debt or short-term preferred share, (e) one that a change
makes reasonably expected to be redeemed within 5 years, (f) one issued while the corporation's existence could end
within 5 years (but not a grandfathered share under an old arrangement, nor a stock option share where its existence was
not so limited when the right was last acquired), and (h) one with a guarantee (not by the corporation or an individual)
to be effected within 5 years limiting the holder's loss, are short-term preferred shares; (g) a share the corporation
or a specified person reacquires and sells at arm's length is re-issued; (i) a prescribed share or a distress share in
its period is not one.

**"taxable preferred share"** (a) A short-term preferred share issued after December 15, 1987, or (b) a share (not
grandfathered) issued after June 18, 1987 whose (i) dividend entitlement is fixed, capped or floored and preferred, (ii)
liquidation or redemption entitlement is fixed, capped or floored (not where redemption is only on death or conversion),
(iii) that is convertible other than only into shares or rights that would not be taxable preferred shares, or (iv) for
which a person other than the corporation gave, in the series that included its issue, a guarantee limiting loss or
ensuring earnings; not a prescribed or distress share. (c), (d) An entitlement set solely by reference to a share of the
corporation or a controlling corporation that would not be one is not fixed; (e) a change re-issues it; (f) agreements
to buy at fair market value (or within 60 days at the greater value) are disregarded; (g) a share whose dividends come
primarily from dividends on taxable preferred shares, as part of an avoidance series, is one.

**"term preferred share"** A share issued or acquired after June 28, 1982 when the issuer's existence was or could be
limited, or issued after November 16, 1978 where (a) (i) the owner may cause, or (ii) the issuer or anyone may be
required to effect, its redemption, acquisition, cancellation or a reduction of its paid-up capital (not only by a
conversion right), (iii) the issuer or anyone gives a guarantee, security or similar covenant, or (iv) it is convertible
other than only into shares or rights that would not be term preferred shares; or (b) the owner, a specified financial
institution or one of its group (acquiring after October 23, 1979), controls or may control the issuer. Not (e) a
distress share for 5 years from issue, (f) a prescribed share, or (f.1) a taxable preferred share a specified financial
institution acquired before December 16, 1987 (unless since re-issued). (i) A change making a redemption reasonably
expected brings in (a); (i.1) derived dividends and (j) avoidance make it one.

**"taxable RFI share"** A share issued before June 18, 1987 (8 p.m.) or grandfathered whose dividend or liquidation
entitlement is fixed, capped or floored (with (c), (d) as above), other than a prescribed, term preferred, distress or
taxable preferred share; (e) derived dividends with avoidance make it one. **"grandfathered share"** One issued after
June 18, 1987 (8 p.m.) under an earlier written agreement, a 1987 public offering, or an exchange or right established
earlier, but not after it is deemed re-issued under any of the above definitions.

**ITR 6201(2)** For term preferred share (f), a listed share acquired after June 28, 1982 is prescribed for a
corporation receiving a dividend on it unless (a) it is a restricted financial institution, the share is not a taxable
preferred share, it and non-arm's length restricted financial institutions receive dividends on more than 5% of the
class and on one acquired after December 15, 1987, (b) it is such an institution, the share is not a taxable preferred
share, and the share was acquired after December 15, 1987 and deemed re-issued by term preferred share (h), or (c) it
and non-arm's length persons receive dividends on more than 10% of the class. **(4)** For taxable RFI share, a listed
share is prescribed for a restricted financial institution unless it and non-arm's length institutions receive dividends
on more than 10% of the class outstanding when one of them last acquired a share of it (5% if one acquired after
December 15, 1987 pays them a dividend). **(5), (5.1)** For a registered securities dealer holding the share for sale,
it is prescribed unless it was acquired to avoid 112(2.1) (or 187.3), or, outside an underwriting, the dealer and the
corporations it controls hold more than 10%, or, for a restricted financial institution, more than 5% with a post-1987
acquisition, or (for (5)) the (h) re-issue. **(6)** A member institution's shares are prescribed for the deposit
insurance corporation.

The share's terms and agreements, the dates, and the holder's percentages (parts per million of the class) are given.
June 18, 1987 at 8 p.m. is read as the end of that day.
-/

namespace Canteen.ITA.PreferredShareDefinitions

open Canteen

def june1982 : Date := ⟨1982, 6, 28⟩
def june1987 : Date := ⟨1987, 6, 18⟩
def dec1987 : Date := ⟨1987, 12, 15⟩

def after (d cutoff : Date) : Bool := decide (cutoff.toDays < d.toDays)

/-- Five years after a date (the same day of the year). -/
def fiveYears (d : Date) : Date := ⟨d.year + 5, d.month, d.day⟩

def withinFive (issue t : Date) : Bool := decide (t.toDays ≤ (fiveYears issue).toDays)

def latest (d : Date) (ds : List (Option Date)) : Date :=
  ds.foldl (fun acc o => match o with | some x => if acc.toDays < x.toDays then x else acc | none => acc) d

/-! ## The share -/

/-- The price at which an agreement provides for the share to be acquired. -/
inductive Price where
  /-- No more than its fair market value at the acquisition (or by a formula used to that end). -/
  | fairValue
  /-- Within 60 days of the agreement, for no more than the greater of its values then and at the agreement. -/
  | within60Days
  | other
  deriving Repr, DecidableEq, Inhabited

/-- A requirement to redeem, acquire or cancel the share or reduce its paid-up capital. -/
structure Obligation where
  /-- The corporation or a specified person in relation to it (any other person, otherwise). -/
  issuerOrSpecified : Bool := true
  /-- The earliest time it may be required. -/
  earliest : Date
  onlyOnDeath : Bool := false
  onlyByConversion : Bool := false
  /-- An agreement to acquire the share at this price, rather than the share's own terms. -/
  agreementPrice : Option Price := none
  deriving Repr, DecidableEq, Inhabited

structure Conversion where
  earliest : Date
  /-- Whether the shares (or shares under the rights) received would, if issued, be of each kind. -/
  intoShortTerm : Bool := false
  intoTaxable : Bool := false
  intoTerm : Bool := false
  /-- Other consideration; whether it is only cash in lieu of fractions, and if so whether it is part of an avoidance
  series. -/
  otherConsideration : Bool := false
  fractionsOnly : Bool := false
  fractionAvoidance : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Conversion.other (c : Conversion) : Bool := c.otherConsideration && (!c.fractionsOnly || c.fractionAvoidance)

structure Guarantee where
  byIssuer : Bool := false
  /-- By an individual other than a trust. -/
  byIndividual : Bool := false
  /-- Given after the share's issue, at this time. -/
  given : Option Date := none
  /-- Short-term (h): to be effected within 5 years after the issue. -/
  withinFiveYears : Bool := true
  limitsLoss : Bool := true
  ensuresEarnings : Bool := false
  inIssueSeries : Bool := true
  /-- An agreement to purchase the share at this price. -/
  purchasePrice : Option Price := none
  deriving Repr, DecidableEq, Inhabited

/-- A dividend or liquidation entitlement. -/
structure Entitlement where
  /-- Fixed, limited to a maximum or not less than a minimum, by a formula or otherwise. -/
  limited : Bool := false
  /-- (c), (d): set solely by reference to a share of the corporation or a controlling corporation that would not be a
  taxable preferred share. -/
  tracksOther : Bool := false
  /-- Limited only by an agreement to acquire the share at this price. -/
  onlyByAgreement : Option Price := none
  deriving Repr, DecidableEq, Inhabited

structure Share where
  issued : Date
  /-- The latest time terms relevant to the definitions were established or changed, or an agreement about them
  changed or entered into, otherwise than under an earlier written arrangement. -/
  modified : Option Date := none
  /-- Short-term (g): reacquired by the corporation or a specified person and then acquired at arm's length. -/
  resoldAtArmsLength : Option Date := none
  /-- One of (a) to (d) of "grandfathered share". -/
  grandfatheredBasis : Bool := false
  dividend : Entitlement := {}
  dividendPreference : Bool := false
  liquidation : Entitlement := {}
  obligations : List Obligation := []
  conversion : Option Conversion := none
  guarantees : List Guarantee := []
  /-- Short-term (e), term (i): after the change, redemption or a reduction of paid-up capital is reasonably expected
  by this time. -/
  expectedRedemption : Option Date := none
  /-- Short-term (f): when issued, the corporation's existence was or could be limited to within 5 years; with a
  grandfathered share's pre-December 16, 1987 written arrangement; a stock option share where it was not so limited when
  the right was last acquired. -/
  existenceLimitedFive : Bool := false
  oldArrangement : Bool := false
  stockOptionException : Bool := false
  /-- Term preferred share: the existence of the issuer was or could be limited (at any time). -/
  existenceLimited : Bool := false
  /-- Term (e): issued by a Canadian resident in financial difficulty, in place of debt, with the proceeds used in its
  Canadian business. -/
  distress : Bool := false
  /-- 6201(7), (8): the named prescribed taxable and short-term preferred shares. -/
  prescribedTaxable : Bool := false
  /-- Short-term (d): issued or changed to avoid 191.1(1). -/
  avoidance191 : Bool := false
  /-- Taxable (g), term (i.1), RFI (e): dividends derived primarily from those kinds, in an avoidance series. -/
  derivedTaxable : Bool := false
  derivedTerm : Bool := false
  derivedRfi : Bool := false
  /-- Term (j): issued or changed to avoid 112(2.1), 138(6) or 258(3). -/
  avoidanceTerm : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Term (e): a distress share in its period (5 years from issue). -/
def Share.distressAt (s : Share) (t : Date) : Bool := s.distress && withinFive s.issued t

/-! ## Taxable preferred share (b) -/

def taxableDisregarded : Option Price → Bool
  | some .fairValue | some .within60Days => true
  | _ => false

/-- Taxable (e) and (b)(iv): the share's deemed issue time. -/
def Share.taxableIssue (s : Share) : Date :=
  let mod := s.modified.filter (after · june1987)
  let gs := s.guarantees.map (fun g => g.given.filter (after · june1987))
  latest s.issued (mod :: gs)

def Share.taxableGrandfathered (s : Share) : Bool := s.grandfatheredBasis && s.taxableIssue == s.issued

def Entitlement.caught (e : Entitlement) : Bool := e.limited && !e.tracksOther && !taxableDisregarded e.onlyByAgreement

/-- (b)(i) to (iv). -/
def Share.taxableTerms (s : Share) : Bool :=
  (s.dividend.caught && s.dividendPreference) || s.liquidation.caught ||
    (match s.conversion with | some c => c.intoTaxable || c.other | none => false) ||
    s.guarantees.any (fun g => !g.byIssuer && (g.limitsLoss || g.ensuresEarnings) && g.inIssueSeries &&
      !taxableDisregarded g.purchasePrice)

def Share.paragraphB (s : Share) : Bool :=
  !s.taxableGrandfathered && after s.taxableIssue june1987 && s.taxableTerms

/-! ## Short-term preferred share -/

def Share.shortIssue (s : Share) : Date :=
  let mod := s.modified.filter (after · dec1987)
  let gs := s.guarantees.map (fun g => g.given.filter (after · dec1987))
  latest s.issued (mod :: s.resoldAtArmsLength :: gs)

def Share.shortGrandfathered (s : Share) : Bool := s.grandfatheredBasis && s.shortIssue == s.issued

/-- (a)(i): the agreement is disregarded; the 60-day price only for a share not otherwise a taxable preferred share. -/
def Share.shortDisregarded (s : Share) : Option Price → Bool
  | some .fairValue => true
  | some .within60Days => !s.paragraphB
  | _ => false

def Share.shortA (s : Share) : Bool :=
  s.obligations.any (fun o => o.issuerOrSpecified && !o.onlyOnDeath && !o.onlyByConversion &&
    withinFive s.shortIssue o.earliest && !s.shortDisregarded o.agreementPrice)

def Share.shortB (s : Share) : Bool :=
  match s.conversion with
  | some c => withinFive s.shortIssue c.earliest && (c.intoShortTerm || c.other)
  | none => false

def Share.shortE (s : Share) : Bool :=
  match s.modified, s.expectedRedemption with
  | some m, some r => after m dec1987 && withinFive m r
  | _, _ => false

def Share.shortF (s : Share) : Bool :=
  s.existenceLimitedFive && !(s.grandfatheredBasis && s.oldArrangement) && !s.stockOptionException

def Share.shortH (s : Share) : Bool :=
  s.guarantees.any (fun g => !g.byIssuer && !g.byIndividual && g.withinFiveYears && g.limitsLoss && g.inIssueSeries)

def Share.shortTerm (s : Share) (t : Date) : Bool :=
  !s.shortGrandfathered && after s.shortIssue dec1987 && !s.prescribedTaxable && !s.distressAt t &&
    (s.shortA || s.shortB || s.avoidance191 || s.shortE || s.shortF || s.shortH)

def Share.taxable (s : Share) (t : Date) : Bool :=
  !s.prescribedTaxable && !s.distressAt t && (s.shortTerm t || s.paragraphB || s.derivedTaxable)

/-! ## The holder, and term preferred shares -/

structure Holder where
  /-- Term (b): a specified financial institution or one of its group, acquiring after October 23, 1979, that controls
  or may control the issuer. -/
  sfiControl : Bool := false
  /-- Term (f.1): a specified financial institution that acquired it before December 16, 1987 (or under an earlier
  agreement before 1989). -/
  sfiBefore1988 : Bool := false
  /-- Acquired after June 28, 1982 (or the share was issued after November 16, 1978). -/
  acquired : Date
  restrictedFI : Bool := false
  /-- 6201: the class is listed in Canada; the holder receives a dividend on it now. -/
  listed : Bool := false
  /-- 6201(2)(c), (5)(b)(i): the percentage of the class (ppm) on which it and non-arm's length persons (for (5),
  corporations it controls) receive dividends. -/
  groupPpm : Nat := 0
  /-- 6201(2)(a)(ii): with non-arm's length restricted financial institutions. -/
  rfiGroupPpm : Nat := 0
  /-- 6201(4), (5.1): the percentage of the class outstanding when one of them last acquired a share of it. -/
  lastAcquisitionPpm : Nat := 0
  /-- A dividend received now by it or such a group member on a share of the class acquired after December 15, 1987. -/
  postDec1987Dividend : Bool := false
  /-- 6201(2)(b), (5)(b)(iii): this share was acquired after December 15, 1987 and deemed re-issued by term (h). -/
  reissuedTermH : Bool := false
  /-- 6201(5), (5.1): a registered securities dealer holding it for sale; acquired in an underwriting; acquired to avoid
  112(2.1) or 187.3. -/
  dealer : Bool := false
  underwriting : Bool := false
  dealerAvoidance : Bool := false
  /-- 6201(6): a deposit insurance corporation holding shares of a member institution. -/
  depositInsurer : Bool := false
  deriving Repr, DecidableEq, Inhabited

def pct5 : Nat := 50000
def pct10 : Nat := 100000

/-- 6201(2), (5), (6): prescribed for term preferred share (f). -/
def prescribedTerm (s : Share) (h : Holder) (t : Date) : Bool :=
  let notTaxable := !s.taxable t
  let rfiA := h.restrictedFI && notTaxable && decide (h.rfiGroupPpm > pct5) && h.postDec1987Dividend
  let rfiB := h.restrictedFI && notTaxable && h.reissuedTermH
  let r2 := h.listed && after h.acquired june1982 && !(rfiA || rfiB || decide (h.groupPpm > pct10))
  let d5 := h.restrictedFI && notTaxable && decide (h.groupPpm > pct5) && h.postDec1987Dividend
  let r5 := h.listed && h.dealer &&
    !(h.dealerAvoidance || (!h.underwriting && (decide (h.groupPpm > pct10) || d5 || rfiB)))
  r2 || r5 || h.depositInsurer

/-- 6201(4), (5.1): prescribed for taxable RFI share. -/
def prescribedRfi (h : Holder) : Bool :=
  let cap := if h.postDec1987Dividend then pct5 else pct10
  let r4 := h.listed && h.restrictedFI && !decide (h.lastAcquisitionPpm > cap)
  let r51 := h.listed && h.dealer && !(h.dealerAvoidance || (!h.underwriting &&
    (decide (h.lastAcquisitionPpm > pct10) ||
      (h.restrictedFI && (decide (h.lastAcquisitionPpm > pct5) && h.postDec1987Dividend || h.reissuedTermH)))))
  r4 || r51

/-- Term (a), with (i). -/
def Share.termA (s : Share) : Bool :=
  s.obligations.any (fun o => !o.onlyByConversion) || !s.guarantees.isEmpty ||
    (match s.conversion with | some c => c.intoTerm || c.other | none => false) ||
    (s.modified.isSome && s.expectedRedemption.isSome)

def termPreferred (s : Share) (h : Holder) (t : Date) : Bool :=
  let basic := (after h.acquired june1982 && s.existenceLimited) || s.termA || h.sfiControl
  let excluded := s.distressAt t || prescribedTerm s h t || (h.sfiBefore1988 && s.taxable t && s.modified.isNone)
  (basic && !excluded) || ((s.derivedTerm || s.avoidanceTerm) && !s.distressAt t && !prescribedTerm s h t)

def taxableRfi (s : Share) (h : Holder) (t : Date) : Bool :=
  let entitled := !after s.issued june1987 || s.grandfatheredBasis
  let limited := (s.dividend.limited && !s.dividend.tracksOther) ||
    (s.liquidation.limited && !s.liquidation.tracksOther)
  let excluded := prescribedRfi h || s.distressAt t
  !excluded && ((entitled && limited && !termPreferred s h t && !s.taxable t) || s.derivedRfi)

/-! ## Truths -/

theorem short_term_taxable (s : Share) (t : Date) (h : s.shortTerm t = true) : s.taxable t = true := by
  have h' := h
  unfold Share.shortTerm at h'
  unfold Share.taxable
  rw [h]
  cases hp : s.prescribedTaxable <;> cases hd : s.distressAt t <;> simp_all

theorem distress_not_taxable (s : Share) (t : Date) (h : s.distressAt t = true) : s.taxable t = false := by
  simp [Share.taxable, h]

theorem prescribed_not_short (s : Share) (t : Date) (h : s.prescribedTaxable = true) : s.shortTerm t = false := by
  simp [Share.shortTerm, h]

theorem fair_value_disregarded (s : Share) : s.shortDisregarded (some .fairValue) = true := rfl

def explain (s : Share) (h : Holder) (t : Date) : Finding :=
  ⟨s.taxable t,
    [⟨s!"Short-term preferred: {s.shortTerm t}; taxable preferred: {s.taxable t}; term preferred: " ++
      s!"{termPreferred s h t}; taxable RFI: {taxableRfi s h t}.", "ITA 248(1); ITR 6201"⟩], []⟩

end Canteen.ITA.PreferredShareDefinitions
