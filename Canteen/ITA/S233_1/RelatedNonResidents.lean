import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Information returns for transactions with non-arm's length non-residents (T106) and transfers to foreign trusts (T1141):
# 233.1, 233.2

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-233.1-233.2.txt`):

**233.1(1)** A *reporting person* is resident in Canada, or a non-resident carrying on business in Canada (not as a
partner); a *reporting partnership* has a Canadian-resident member or carries on business in Canada. A *reportable
transaction* (including an arrangement or event) is one relating to a business of the reporter (not carried on as a
partner), or, for a non-resident reporter or a partnership with no resident member, to its business in Canada in the
year or before. **(2), (3)** For each non-resident it (or, for a partnership, a member) does not deal with at arm's
length, and each partnership of which such a non-resident is a member, the reporter files a return on the reportable
transactions in which they participated, by its filing-due date (a partnership's, the Regulation 229 date). **(4)** Only
if those transactions' total value exceeds $1,000,000. **(5)** A member of a member partnership is a member.

**233.2(1)** An *exempt trust* is one governed by a foreign retirement arrangement, a foreign tax-exempt pension or
employee benefit trust for non-residents (or governed by an employees profit sharing plan), or a prescribed unit trust.
**(2)** The 94 definitions apply. **(4)** A person resident in Canada (other than a mutual fund, exempt person,
registered investment, 108(1)(a) to (e.1) trust, a trust held only by those, or a contributor only through a Canadian
such trust) who is a contributor, connected contributor or resident contributor to a trust non-resident at a specified
time (other than an exempt trust or an exempt foreign trust in (c) to (h)) files a return by its filing-due date for the
year in which the trust's year ends. **(4.1)** A non-arm's length transfer or loan to a foreign arrangement or non-resident
entity, not solely for specified foreign property, is reported as if to a non-resident trust, unless the arrangement is
otherwise reported, an exempt foreign trust, a reported foreign affiliate or an exempt trust. **(5)** One of several filers
may elect to rely on another's return, due on the later of their due dates.

Values, residence, relationships and the facts are given; due dates are day numbers.
-/

namespace Canteen.ITA.RelatedNonResidents

open Canteen

/-! ## Transactions with non-arm's length non-residents, 233.1 -/

inductive Reporter where
  | resident
  /-- A non-resident carrying on business in Canada (not as a partner). -/
  | nonResidentInCanada
  /-- A partnership: whether it has a Canadian-resident member, and carries on business in Canada. -/
  | partnership (residentMember carriesOnInCanada : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 233.1(1) "reporting person", "reporting partnership". -/
def Reporter.reporting : Reporter → Bool
  | .resident | .nonResidentInCanada => true
  | .partnership r c => r || c
  | .other => false

/-- Paragraph (a) of "reportable transaction": the non-resident reporter (or partnership with no resident member). -/
def Reporter.canadianBusinessOnly : Reporter → Bool
  | .nonResidentInCanada => true
  | .partnership r _ => !r
  | _ => false

structure Transaction where
  /-- The non-resident (or partnership of which one is a member) not dealing at arm's length with the reporter or, for
  a partnership, a member. -/
  counterparty : String
  nonArmsLengthNonResident : Bool := true
  /-- Relates to a business of the reporter (not as a partner), and to one carried on in Canada in the year or before. -/
  relatesToBusiness : Bool := true
  relatesToCanadianBusiness : Bool := true
  value : Cents
  deriving Repr, DecidableEq, Inhabited

def Transaction.reportable (r : Reporter) (t : Transaction) : Bool :=
  t.nonArmsLengthNonResident && if r.canadianBusinessOnly then t.relatesToCanadianBusiness else t.relatesToBusiness

/-- (4): the total value of the reportable transactions. -/
def reportableValue (r : Reporter) (ts : List Transaction) : Cents :=
  ((ts.filter (·.reportable r)).map (·.value)).sum

/-- (2) to (4): the counterparties for which a return is filed (one each). -/
def returnsFor (r : Reporter) (ts : List Transaction) : List String :=
  if r.reporting && decide (1000000_00 < reportableValue r ts) then ((ts.filter (·.reportable r)).map (·.counterparty)).eraseDups
  else []

/-- (5): a member of a member partnership is a member. -/
def memberOf (direct throughMemberPartnership : Bool) : Bool := direct || throughMemberPartnership

/-! ## Transfers to foreign trusts, 233.2 -/

inductive ForeignTrust where
  | foreignRetirement
  /-- (b): resident and exempt from tax abroad, for pensions or employee benefits, for non-residents or an EPSP. -/
  | foreignPension (taxCountry exemptThere forBenefits forNonResidentsOrEpsp : Bool)
  /-- (c): a unit trust meeting prescribed conditions. -/
  | prescribedUnit (units prescribed : Bool)
  /-- An exempt foreign trust in (c) to (h) of the 94(1) definition. -/
  | exemptForeignCtoH
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 233.2(1) "exempt trust", and the (4) exclusions. -/
def ForeignTrust.excluded : ForeignTrust → Bool
  | .foreignRetirement | .exemptForeignCtoH => true
  | .foreignPension a b c d => a && b && c && d
  | .prescribedUnit u p => u && p
  | .other => false

inductive Contributor where
  | contributor | connected | residentContributor | none
  deriving Repr, DecidableEq, Inhabited

structure Filer where
  resident : Bool := true
  /-- A mutual fund, exempt person, registered investment, 108(1)(a) to (e.1) trust, a trust held only by those, or a
  contributor only through a Canadian such trust. -/
  excludedKind : Bool := false
  role : Contributor := .contributor
  deriving Repr, DecidableEq, Inhabited

/-- (4): a return is required for the trust's year. -/
def mustFile (trustNonResident : Bool) (t : ForeignTrust) (f : Filer) : Bool :=
  trustNonResident && !t.excluded && f.role != .none && f.resident && !f.excludedKind

/-- (4.1): a transfer or loan to a foreign arrangement or non-resident entity reported as if to a non-resident trust. -/
structure Transfer where
  foreignArrangementOrEntity : Bool := true
  armsLength : Bool := false
  /-- Solely in exchange for specified foreign property in (a) to (i). -/
  forSpecifiedProperty : Bool := false
  /-- Otherwise reported under (4), an exempt foreign trust, a reported foreign affiliate or an exempt trust. -/
  otherwiseCovered : Bool := false
  waived : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Transfer.reportable (t : Transfer) : Bool :=
  t.foreignArrangementOrEntity && !t.armsLength && !t.forSpecifiedProperty && !t.otherwiseCovered && !t.waived

/-- (5)(c): the electing person's due date, relying on another's return. -/
def electedDue (own other : Nat) : Nat := max own other

theorem threshold (r : Reporter) (ts : List Transaction) (h : reportableValue r ts ≤ 1000000_00) : returnsFor r ts = [] := by
  have : decide (1000000_00 < reportableValue r ts) = false := decide_eq_false (Nat.not_lt.mpr h)
  simp only [returnsFor, this, Bool.and_false, Bool.false_eq_true, ite_false]

theorem nonResident_not_reporting (r : Reporter) (h : r = .other) : returnsFor r [] = [] := by
  subst h; rfl

theorem exempt_no_return (b : Bool) (f : Filer) : mustFile b .foreignRetirement f = false := by
  simp [mustFile, ForeignTrust.excluded]

theorem elected_ge (a b : Nat) : a ≤ electedDue a b := Nat.le_max_left _ _

def explain (r : Reporter) (ts : List Transaction) : Finding :=
  ⟨!(returnsFor r ts).isEmpty,
    [⟨if (returnsFor r ts).isEmpty then "No T106 information returns are required."
      else s!"Information returns are required for {(returnsFor r ts).length} non-arm's length non-residents.",
      "ITA 233.1(2), (4)"⟩], []⟩

end Canteen.ITA.RelatedNonResidents
