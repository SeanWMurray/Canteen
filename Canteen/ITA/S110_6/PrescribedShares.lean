import Canteen.Core.Finding

/-!
# Shares outside the dividend test for the capital gains deduction: Regulation 6205

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-6205.txt`):

**6205(1)** For 110.6(8) and (9), a prescribed share is one whose terms and agreements, (a)(i) when it is issued, (A) do
not cap, floor or fix its dividends or (B) what it receives on a liquidation, (C) allow no conversion except into a
share that would be prescribed, (D) give the holder no right or obligation to have it redeemed, acquired or cancelled by
the corporation or a specified person, (E) oblige no one to reduce its paid-up capital except by a permitted redemption,
(F) oblige no one (other than by an excluded obligation under 6202.1(5)) to give assistance, a loan, payment, property
or benefit that is a return of the consideration for it, and (G) give the corporation and specified persons no right or
obligation to redeem, acquire or cancel it (except on a permitted conversion); (ii) oblige no one to give an undertaking
to limit the holder's loss or ensure its earnings; and (b) are not expected to change so that it would not be.

**(2)** It is also one (a) issued as part of an arrangement to the person, its spouse, common-law partner or parent (or
a 104(4)(a) trust's settlor, or a sole shareholder of a corporate holder or that shareholder's family) mainly to let
growth accrue to other shares that would be prescribed under (1), if, when it was issued or at the end of the
arrangement, those shares were owned by the original holder, persons not dealing at arm's length with it, trusts for
them, or employees of the corporation or a controlled corporation; or (b) a share of a mutual fund corporation. **(3)**
Not one of a mutual fund corporation (other than an investment corporation) whose value comes primarily from investments
in connected corporations.

**(4)(a), (b)** Dividends or liquidation amounts determined by those of a share meeting (1)(a)(i)(A) or (B), and
dividends that cannot impair the redemption of a (2)(a) share, are not capped or fixed. **(c)** A share issued on a
merger or amalgamation for a predecessor's share is the same share, unless it is not prescribed when issued and its
terms or value differ. **(d)** Rights and obligations in a written agreement among shareholders owning more than 50% of
a private corporation's fully voting shares are ignored for (D), (G) and (ii), unless a main reason for it is to avoid
110.6(8) or (9). **(e)** A share whose terms or agreements change after November 21, 1985 is issued again then. **(f)**
Redemption rights under an employee share purchase agreement with an arm's length employee are ignored where the price
cannot exceed the adjusted cost base (to protect against loss) or the fair market value (to provide a market), and is
not determined by profits except through a valuation formula. **(5)** A specified person is a non-arm's length person,
or a partnership or trust of which the taxpayer or such a person is a member or beneficiary.

Each term, right, obligation, expectation and ownership is given as a fact.
-/

namespace Canteen.ITA.PrescribedShares

/-- How a dividend or liquidation entitlement is set. -/
inductive Entitlement where
  | open
  | cappedFlooredOrFixed
  /-- (4)(a)(i), (b): determined by that of another share that is itself open. -/
  | tracksOpen
  /-- (4)(a)(ii): for dividends, limited only so as not to impair the redemption of a (2)(a) freeze share. -/
  | protectsFreeze
  deriving Repr, DecidableEq, Inhabited

def Entitlement.ok : Entitlement → Bool
  | .cappedFlooredOrFixed => false
  | _ => true

inductive Conversion where
  | none
  /-- Only into another security of the corporation that would be prescribed. -/
  | intoPrescribed
  | other
  deriving Repr, DecidableEq, Inhabited

/-- A right or obligation to redeem, acquire or cancel the share, or an undertaking about it. -/
structure Right where
  /-- (D) the holder's right or obligation; (G) the corporation's or a specified person's. -/
  byHolder : Bool
  /-- Required only by a permitted conversion. -/
  onConversion : Bool := false
  /-- (4)(d): in a written agreement among shareholders owning more than 50% of a private corporation's fully voting
  shares, and whether a main reason for it is to avoid 110.6(8) or (9). -/
  unanimousAgreement : Bool := false
  avoidance : Bool := false
  /-- (4)(f): under an employee share purchase agreement with an arm's length employee, at no more than the adjusted
  cost base or fair market value, and not determined by profits. -/
  employeePlan : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Right.ignoredByAgreement (r : Right) : Bool := r.unanimousAgreement && !r.avoidance

/-- (D), (G) with (4)(d), (f). -/
def Right.counts (r : Right) : Bool := !r.onConversion && !r.ignoredByAgreement && !r.employeePlan

structure Terms where
  dividends : Entitlement := .open
  liquidation : Entitlement := .open
  conversion : Conversion := .none
  rights : List Right := []
  /-- (E): an obligation to reduce its paid-up capital other than by a permitted redemption. -/
  pucReduction : Bool := false
  /-- (F): an obligation (other than an excluded one) to return the consideration. -/
  returnOfConsideration : Bool := false
  /-- (ii): an undertaking to limit loss or ensure earnings, and whether it is in a (4)(d) agreement. -/
  undertaking : Option Right := none
  /-- (b): a change is expected that would make it not prescribed. -/
  expectedChange : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 6205(1). -/
def Terms.prescribed (t : Terms) : Bool :=
  t.dividends.ok && (t.liquidation.ok && t.liquidation != .protectsFreeze) && t.conversion != .other &&
    !(t.rights.any (·.counts)) && !t.pucReduction && !t.returnOfConsideration &&
    !((t.undertaking.map (fun u => !u.ignoredByAgreement)).getD false) && !t.expectedChange

/-- Who owns the growth shares, for (2)(a)(ii). -/
inductive Owner where
  | originalHolder
  | nonArmsLength
  /-- A trust whose beneficiaries are all the original holder or non-arm's length persons. -/
  | familyTrust
  | employee
  | other
  deriving Repr, DecidableEq, Inhabited

def allowed (os : List Owner) : Bool := !os.isEmpty && os.all (· != .other)

/-- 6205(2)(a): a freeze share. -/
structure Freeze where
  /-- Issued as part of the arrangement to the person, its spouse, common-law partner or parent (or the trust's
  settlor, or a corporate holder's sole shareholder or that shareholder's family). -/
  issuedToFamily : Bool
  /-- (i): mainly to let growth accrue to other shares that would be prescribed under (1). -/
  mainPurposeGrowth : Bool
  ownersAtIssue : List Owner
  ownersAtEnd : List Owner
  deriving Repr, DecidableEq, Inhabited

def Freeze.prescribed (f : Freeze) : Bool :=
  f.issuedToFamily && f.mainPurposeGrowth && (allowed f.ownersAtIssue || allowed f.ownersAtEnd)

structure Share where
  /-- (4)(e): the terms as at the last change (the share being issued again then). -/
  terms : Terms := {}
  freeze : Option Freeze := none
  mutualFund : Bool := false
  /-- (3): an investment corporation, and whether its value comes primarily from connected corporations. -/
  investmentCorporation : Bool := false
  valueFromConnected : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 6205(1) to (3). -/
def Share.prescribed (s : Share) : Bool :=
  let excluded := s.mutualFund && !s.investmentCorporation && s.valueFromConnected
  !excluded && (s.terms.prescribed || (s.freeze.map (·.prescribed)).getD false || s.mutualFund)

/-- (4)(c): a share issued on a merger or amalgamation keeps the predecessor's status unless, not prescribed itself, its
terms or value differ. -/
def amalgamationShare (predecessor : Bool) (own sameTerms sameValue : Bool) : Bool :=
  if !own && (!sameTerms || !sameValue) then own else predecessor

/-- 110.6(8), (9): the dividend test reaches only shares that are not prescribed. -/
def dividendTestApplies (s : Share) (dividendsWithheld : Bool) : Bool := !s.prescribed && dividendsWithheld

/-! ## Truths -/

theorem fixed_dividend_not_by_terms (t : Terms) (h : t.dividends = .cappedFlooredOrFixed) : t.prescribed = false := by
  simp [Terms.prescribed, h, Entitlement.ok]

theorem prescribed_escapes (s : Share) (d : Bool) (h : s.prescribed = true) : dividendTestApplies s d = false := by
  simp [dividendTestApplies, h]

theorem conversion_ignored (r : Right) (h : r.onConversion = true) : r.counts = false := by
  simp [Right.counts, h]

def explain (s : Share) : Finding :=
  ⟨s.prescribed, [⟨if s.prescribed then "A prescribed share: 110.6(8) and (9) do not reach it."
    else "Not a prescribed share: 110.6(8) and (9) can deny the deduction.", "ITR 6205"⟩], []⟩

end Canteen.ITA.PrescribedShares
