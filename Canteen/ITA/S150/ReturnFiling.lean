import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Returns of income: who files, when, and bare trusts: 150(1) to (3), (5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-150-1-3-5.txt`):

**150(1)** A return is filed without demand: **(a)** by a corporation within six months after its year-end, if in the
year it was resident in Canada, carried on business in Canada (other than only as an actor taxed under 212(5.1)), had a
taxable capital gain or disposed of taxable Canadian property (other than in an excluded disposition), or owes (or but
for a treaty would owe) Part I tax; **(b)** for an individual dying after October and on or before its filing-due date,
by the later of that date and six months after death; **(c)** by a trust within 90 days after its year-end; **(d)** by
anyone else by April 30, or June 15 for an individual who carried on business in the year (unless primarily in tax
shelter investments) or the cohabiting spouse of one, or six months after the death of a spouse to whom (b) applies;
**(e)** otherwise by whoever the Minister requires. **(1.1)** No return is needed for a registered charity corporation,
or an individual with no tax payable, no taxable capital gain or disposition of capital property (non-residents:
taxable Canadian property, other than excluded dispositions) and no HBP or LLP balance; **(1.2)** but a resident express
trust must file unless (among others) it existed under three months, held under $50,000 throughout, is a small trust of
related individuals holding listed or cash assets under $250,000, a lawyer's pooled trust, a charity, non-profit,
mutual fund, listed or plan trust, a graduated rate estate, a qualified disability trust, a statutory trust or an
employee ownership trust. **(1.3)** A *bare trust* (a legal owner acting as agent for the beneficial owners) is a trust
for this section, **(1.31)** unless the owners are the beneficiaries, it holds a related family's or spouse's principal
residence, a partnership's property for its filing partners, property under court order, listed companies' resource
property, government funds of exempt persons, or reported securities with a dealer or trust company trustee. **(2), (3)**
The Minister may demand a return; receivers, trustees in bankruptcy and the like file for those they administer. **(5)**
A disposition is *excluded* if by a non-resident owing no tax for the year or earlier years, and each taxable Canadian
property is excluded property or covered by a 116 certificate.

Dates and the facts are given.
-/

namespace Canteen.ITA.ReturnFiling

open Canteen Canteen.ITA.Reassessment

/-! ## Excluded dispositions, 150(5) -/

def excludedDisposition (nonResident noTaxForYear noPriorDebt allExcludedOrCertified : Bool) : Bool :=
  nonResident && noTaxForYear && noPriorDebt && allExcludedOrCertified

/-! ## Who files, 150(1)(a), (1.1) -/

structure Corporation where
  resident : Bool := false
  /-- Carried on business in Canada, other than only as an actor taxed under 212(5.1). -/
  carriesOnBusiness : Bool := false
  /-- A taxable capital gain, or a disposition of taxable Canadian property, other than in an excluded disposition. -/
  gainOrTcp : Bool := false
  /-- Part I tax payable, or payable but for a treaty (other than on treaty-protected property). -/
  taxPayable : Bool := false
  registeredCharity : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Corporation.mustFile (c : Corporation) : Bool :=
  !c.registeredCharity && (c.resident || c.carriesOnBusiness || c.gainOrTcp || c.taxPayable)

/-- (1.1)(b): an individual files only with tax payable, a gain or disposition, or an HBP or LLP balance. -/
def individualMustFile (taxPayable gainOrDisposition hbpOrLlpBalance : Bool) : Bool :=
  taxPayable || gainOrDisposition || hbpOrLlpBalance

/-! ## When, 150(1)(a) to (d) -/

inductive Filer where
  | corporation (yearEnd : Date)
  | trust (yearEnd : Date)
  /-- An individual: the calendar year, whether it (or its cohabiting spouse) carried on business (not primarily tax
  shelter investments), its date of death, and its spouse's date of death. -/
  | individual (year : Nat) (business spouseBusiness : Bool) (death spouseDeath : Option Date)
  deriving Repr, DecidableEq, Inhabited

/-- (d)(i), (ii): April 30, or June 15 with a business. -/
def livingDue (year : Nat) (business : Bool) : Date := if business then ⟨year + 1, 6, 15⟩ else ⟨year + 1, 4, 30⟩

/-- (b): a death after October and on or before the filing-due date moves it to six months after death. -/
def afterDeath (year : Nat) (normal : Date) : Option Date → Date
  | some d =>
    if decide (Date.toDays ⟨year, 10, 31⟩ < d.toDays) && !normal.before d then
      (let six := addMonths d 6; if normal.before six then six else normal)
    else normal
  | none => normal

def dueDate : Filer → Date
  | .corporation e => addMonths e 6
  | .trust e => e.addDays 90
  | .individual y b sb death spouseDeath =>
    let normal := livingDue y (b || sb)
    afterDeath y (afterDeath y normal death) spouseDeath

/-! ## Trusts and bare trusts, 150(1.2), (1.3), (1.31) -/

inductive TrustException where
  | underThreeMonths | under50k | smallFamilyTrust | lawyerPooled | charity | nonProfit | mutualFund | listed
  | masterTrust | graduatedRateEstate | qualifiedDisability | employeeLifeHealth | registeredPlan | cemeteryOrFuneral
  | statutory | employeeOwnership
  deriving Repr, DecidableEq, Inhabited

/-- (1.2)(a), (b), (b.1): which value-based exceptions the facts meet. -/
def valueExceptions (ageDays : Nat) (maxValue : Cents) (relatedIndividualsOnly listedOrCashOnly : Bool) :
    List TrustException :=
  (if ageDays < 90 then [.underThreeMonths] else []) ++
  (if maxValue ≤ 50000_00 then [.under50k] else []) ++
  (if relatedIndividualsOnly && listedOrCashOnly && decide (maxValue ≤ 250000_00) then [.smallFamilyTrust] else [])

/-- (1.2): a trust files if it otherwise must, or if it is a resident express trust without an exception. -/
def trustMustFile (resident express : Bool) (exceptions : List TrustException) (otherwise : Bool) : Bool :=
  otherwise || (resident && express && exceptions.isEmpty)

inductive BareException where
  | ownersAreBeneficiaries | familyPrincipalResidence | spousePrincipalResidence | partnershipFiling | courtOrder
  | listedResource | governmentFunds | dealerReported
  deriving Repr, DecidableEq, Inhabited

/-- (1.3), (1.31): a bare trust is a trust for filing, unless an exception applies. -/
def bareTrustFiles (agentForBeneficialOwners : Bool) (exceptions : List BareException) : Bool :=
  agentForBeneficialOwners && exceptions.isEmpty

/-- (3): those who administer another's property file its return. -/
def representativeFiles (administers notFiled : Bool) : Bool := administers && notFiled

theorem charity_not (c : Corporation) (h : c.registeredCharity = true) : c.mustFile = false := by
  simp [Corporation.mustFile, h]

theorem exception_no_bare (a : Bool) (e : BareException) (es : List BareException) :
    bareTrustFiles a (e :: es) = false := by
  simp [bareTrustFiles]

theorem corporation_six_months (e : Date) : dueDate (.corporation e) = addMonths e 6 := rfl

def explain (f : Filer) : Finding :=
  ⟨true, [⟨s!"The return is due on {(dueDate f).toIso}.", "ITA 150(1)"⟩], []⟩

end Canteen.ITA.ReturnFiling
