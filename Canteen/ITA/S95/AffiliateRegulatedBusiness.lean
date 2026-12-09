import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Debt trading income of a foreign affiliate, and regulated foreign businesses deemed carried on in Canada:
# 95(2)(j.1) to (l)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-j.1-l.txt`):

**95(2)(l)** A foreign affiliate's income from a business (other than an investment business) whose principal purpose is
to derive income from trading or dealing in indebtedness, including earning interest on it (other than (i) debts of
arm's length persons resident in the country where it was formed, exists and principally carries on the business, and
(ii) arm's length trade receivables), is income from property, unless it is established that throughout the period the
business (other than one conducted principally with non-arm's length persons) is carried on as a foreign bank, trust
company, credit union, insurer or securities or commodities dealer regulated under the laws of (A) each country where it
has a permanent establishment and its home country, (B) the country where the business is principally carried on, or (C)
for an affiliate related to a non-resident corporation, that corporation's home country, where those laws are recognized
in the principal country and all of the countries are members of the European Union.

**(j.1), (j.2)** An affiliate (or a partnership of which one is a member) that carries on an insurance business that is
never a taxable Canadian business and is an investment business, a non-qualifying business or an (a.2) or (b) separate
business, and that would, if it were a corporation carrying it on in Canada, be supervised by the Superintendent of
Financial Institutions or a provincial counterpart, is deemed to carry it on in Canada from that year on, supervised by
that regulator, with its life insurance policies treated as Canadian policies. **(k), (k.1)** An affiliate (or such a
partnership) whose business, never a taxable Canadian business, becomes in a year an investment business, a
non-qualifying business, an (a.1) to (b) separate business or an (l) business, having been none of those in the year
before, is deemed to begin carrying it on in Canada at the start of that year and to carry it on there after; if it
would be regulated in Canada it is treated as regulated (its life policies as Canadian), and 138(11.91)(c) to (e) apply
to it for that year as for an insurer beginning to carry on business in Canada. **(k.2)** The part of a business carried
on in Canada is a separate business.

The business's purpose, its counterparties, its regulation and its status in each year are given.
-/

namespace Canteen.ITA.AffiliateRegulatedBusiness

open Canteen

/-! ## Debt trading, (l) -/

structure DebtBusiness where
  income : Cents
  /-- Already an investment business. -/
  investmentBusiness : Bool := false
  /-- Its principal purpose is income from trading or dealing in debts other than (i) local arm's length debts and (ii)
  arm's length trade receivables. -/
  principalPurposeDebt : Bool
  /-- (iii): conducted principally with non-arm's length persons. -/
  principallyNonArmsLength : Bool := false
  /-- (iii): a foreign bank, trust company, credit union, insurer or securities or commodities dealer, regulated
  throughout under (A), (B) or (C). -/
  regulatedKind : Bool := false
  regulatedEveryPEAndHome : Bool := false
  regulatedPrincipalCountry : Bool := false
  regulatedEuropeanUnion : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (l)(iii). -/
def DebtBusiness.regulated (b : DebtBusiness) : Bool :=
  !b.principallyNonArmsLength && b.regulatedKind &&
    (b.regulatedEveryPEAndHome || b.regulatedPrincipalCountry || b.regulatedEuropeanUnion)

/-- (l): whether its income is income from property. -/
def DebtBusiness.caught (b : DebtBusiness) : Bool := !b.investmentBusiness && b.principalPurposeDebt && !b.regulated

def DebtBusiness.propertyIncome (b : DebtBusiness) : Cents := if b.caught then b.income else 0

/-! ## Deemed carried on in Canada, (j.1) to (k.2) -/

/-- What a business is in a year. -/
inductive Status where
  | active
  | investment
  | nonQualifying
  /-- Activities deemed a separate business, other than an active business: by (a.1) to (b); `insuranceOrServices`
  for those deemed by (a.2) or (b). -/
  | separate (insuranceOrServices : Bool)
  /-- Income included by (l). -/
  | debtTrading
  deriving Repr, DecidableEq, Inhabited

/-- One of the kinds in (j.1)(iv). -/
def Status.j1Kind : Status → Bool
  | .investment | .nonQualifying => true
  | .separate s => s
  | _ => false

/-- One of the kinds in (k)(i)(C). -/
def Status.kKind : Status → Bool
  | .active => false
  | _ => true

structure Business where
  /-- (j.1)(ii): it includes insuring risks. -/
  insurance : Bool := false
  /-- (j.1)(iii), (k)(i)(B), (ii)(B): never a taxable Canadian business (the Canadian part being separate, (k.2)). -/
  neverTaxableCanadian : Bool := true
  /-- This year's status, and last year's (none if not carried on). -/
  status : Status
  priorStatus : Option Status := none
  /-- (j.1)(v), (k.1)(ii): it would be supervised by the Superintendent or a provincial regulator if carried on in
  Canada by a corporation. -/
  wouldBeRegulated : Bool := false
  /-- (j.2)(ii)(B), (k.1)(ii)(B): a life insurer and the business is part of a life insurance business. -/
  lifeInsurance : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (j.1). -/
def Business.j1 (b : Business) : Bool :=
  b.insurance && b.neverTaxableCanadian && b.status.j1Kind && b.wouldBeRegulated

/-- (k): it became one of those kinds this year, having been carried on and none of them last year. -/
def Business.k (b : Business) : Bool :=
  b.neverTaxableCanadian && b.status.kKind &&
    match b.priorStatus with
    | some p => !p.kKind
    | none => false

/-- The consequences, from the year on. -/
structure Deemed where
  /-- (j.2)(i), (k.1)(i): carried on in Canada (from the start of the year, for (k.1)). -/
  inCanada : Bool
  beginsThisYear : Bool
  /-- (j.2)(ii)(A), (k.1)(ii)(A): treated as supervised by the regulator. -/
  regulated : Bool
  /-- (j.2)(ii)(B), (k.1)(ii)(B): its life insurance policies are Canadian policies. -/
  canadianPolicies : Bool
  /-- (k.1)(iii): 138(11.91)(c) to (e) apply for the year. -/
  insurerStart : Bool
  deriving Repr, DecidableEq, Inhabited

def Business.deemed (b : Business) : Deemed :=
  let k := b.k
  let on := b.j1 || k
  let reg := on && b.wouldBeRegulated
  { inCanada := on, beginsThisYear := k, regulated := reg, canadianPolicies := reg && b.lifeInsurance,
    insurerStart := k }

/-! ## Truths -/

theorem regulated_not_caught (b : DebtBusiness) (h : b.regulated = true) : b.propertyIncome = 0 := by
  simp [DebtBusiness.propertyIncome, DebtBusiness.caught, h]

theorem investment_not_caught (b : DebtBusiness) (h : b.investmentBusiness = true) : b.caught = false := by
  simp [DebtBusiness.caught, h]

theorem active_stays (b : Business) (h : b.status = .active) : b.k = false := by
  simp [Business.k, h, Status.kKind]

theorem new_business_not_k (b : Business) (h : b.priorStatus = none) : b.k = false := by
  simp [Business.k, h]

def explain (b : DebtBusiness) : Finding :=
  ⟨b.caught, [⟨s!"Income of {formatCents b.income} from a debt trading business: {formatCents b.propertyIncome} is " ++
    "income from property.", "ITA 95(2)(l)"⟩], []⟩

end Canteen.ITA.AffiliateRegulatedBusiness
