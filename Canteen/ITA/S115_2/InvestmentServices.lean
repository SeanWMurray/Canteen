import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Non-resident businesses: Canadian investment services to foreign funds, resource businesses ceasing, actors and
# competent-authority agreements: 115.2, 115(2.1), (2.2), (4) to (6), 115.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-115-2.1-2.2-4-6-115.1-115.2.txt`):

**115.2(1)** *Designated investment services* are investment management and advice, trading and exercising rights,
investment administration, and (for a corporation, trust or partnership investing only in qualified investments)
marketing to non-residents. *Qualified investments* are shares and interests (other than unlisted, or 25%-or-more,
interests deriving more than half their value from Canadian real property, resource or timber property), debt,
annuities, exchange-traded commodities, currency and derivatives on them. A *Canadian service provider* is a Canadian
resident corporation or trust, or a Canadian partnership. **(2)** A non-resident does not carry on business in Canada
solely because a Canadian service provider gives it (or its partnership) designated investment services, if (a) an
individual is not affiliated with the provider; (b) a corporation or trust has not promoted itself principally to
Canadian investors, sold outstanding interests to continuing Canadian investors, or filed a Canadian prospectus, and
(after its first year) the provider's affiliates (other than designated entities) own no more than 25% of it; (c) for
a partnership, either it is at most a year old, or its investments are at least four times those of the provider's
affiliates and entities more than 25% owned by them, or the non-resident is not affiliated with the provider or them.
**(3)** Values ignore votes; a *designated entity* is one no more than 25% owned by the provider's affiliates. **(4)**
For 247 the provider not at arm's length with the promoter is not at arm's length with the fund.

**115(2.1), (2.2)** A non-resident actor's 212(5.1) amounts are not in taxable income earned in Canada unless a 216.1
election is made; the actor's corporation's later payment to the actor is neither deductible nor taxable. **115(4)** A
non-resident ceasing to carry on its resource businesses at fixed places in Canada (and not resuming in the year, or
disposing of Canadian resource property while not carrying one on) has a year-end then, disposes of its (and its
partnerships') Canadian resource property at value, and reacquires it at that cost; **(5)** prescribed partnerships
excluded. **115.1** Determinations under a competent-authority agreement with the Minister (or with a transferee the
Minister concurs in) are in accordance with the Act.

Values, affiliations and the facts are given.
-/

namespace Canteen.ITA.InvestmentServices

open Canteen

/-! ## Qualified investments and services, 115.2(1) -/

inductive Investment where
  /-- (a): a share or interest, listed or not, with the non-arm's length group's percentage (basis points) and whether
  more than half its value is Canadian real, resource or timber property. -/
  | equity (listed : Bool) (groupBp : Nat) (canadianPropertyRich : Bool)
  | debt | annuity | exchangeCommodity | currency | derivative
  | other
  deriving Repr, DecidableEq, Inhabited

def Investment.qualified : Investment → Bool
  | .equity listed g rich => !(rich && (!listed || decide (2500 ≤ g)))
  | .other => false
  | _ => true

inductive Service where
  | management | trading | administration | marketingToNonResidents | other
  deriving Repr, DecidableEq, Inhabited

/-- "designated investment services" (d): marketing only for a vehicle investing solely in qualified investments. -/
def Service.designated (onlyQualifiedVehicle : Bool) : Service → Bool
  | .management | .trading | .administration => true
  | .marketingToNonResidents => onlyQualifiedVehicle
  | .other => false

/-! ## The safe harbour, 115.2(2), (3) -/

inductive Client where
  /-- (a): an individual, and whether affiliated with the provider. -/
  | individual (affiliated : Bool)
  /-- (b): a corporation or trust. -/
  | fund (promotedToCanadians soldToContinuingCanadians filedProspectus : Bool) (ageDays : Nat) (affiliatesValue total : Cents)
  /-- (c): a partnership: its age, all investments, those of affiliates and of entities more than 25% affiliate-owned,
  and whether the non-resident member is affiliated with the provider or them. -/
  | partnership (ageDays : Nat) (total tainted : Cents) (memberAffiliated : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- (3)(b): a designated entity: no more than 25% owned by the provider's affiliates. -/
def designatedEntity (affiliatesValue total : Cents) : Bool := decide (4 * affiliatesValue ≤ total)

/-- (2): the non-resident is not carrying on business in Canada solely because of the services. -/
def safeHarbour (provider : Bool) (services : List Service) (onlyQualified : Bool) : Client → Bool
  | c => provider && services.all (·.designated onlyQualified) && match c with
    | .individual aff => !aff
    | .fund promo sold filed age aff total =>
      !promo && !sold && !filed && (decide (age ≤ 365) || designatedEntity aff total)
    | .partnership age total tainted memberAff =>
      decide (age ≤ 365) || decide (4 * tainted ≤ total) || !memberAff

/-- (4): the provider deals with the fund at arm's length for 247 only if it does with the promoter. -/
def armsLengthFor247 (withPromoter : Bool) : Bool := withPromoter

/-! ## Actors, 115(2.1), (2.2) -/

/-- (2.1): the actor's 212(5.1) amount in taxable income earned in Canada. -/
def actorIncluded (amount : Cents) (elected216_1 : Bool) : Cents := if elected216_1 then amount else 0

/-- (2.2): the corporation's later payment to the actor: deductible to it, and taxable to the actor. -/
def actorPayment (taxedUnder212_5_1 : Bool) (amount : Cents) : Cents × Cents :=
  if taxedUnder212_5_1 then (0, 0) else (amount, amount)

/-! ## Resource businesses ceasing, 115(4), (5) -/

structure Cessation where
  /-- Ceased its 66(15) principal-business businesses at fixed places in Canada. -/
  ceased : Bool := true
  /-- And did not resume in the year, or disposed of Canadian resource property in the year while not carrying one on. -/
  resumed : Bool := false
  disposedWhileOut : Bool := false
  /-- The Canadian resource properties held then (directly or through partnerships, not prescribed ones), at cost and
  value. -/
  properties : List (Cents × Cents) := []
  deriving Repr, DecidableEq, Inhabited

def Cessation.applies (c : Cessation) : Bool := c.ceased && (!c.resumed || c.disposedWhileOut)

/-- (4)(a) to (c): the gains in the year deemed ended, and the new costs. -/
def Cessation.gains (c : Cessation) : Cents := if c.applies then (c.properties.map fun (k, v) => v - k).sum else 0
def Cessation.newCosts (c : Cessation) : List Cents :=
  if c.applies then c.properties.map (·.2) else c.properties.map (·.1)

/-! ## Competent-authority agreements, 115.1 -/

/-- 115.1: a determination under an agreement binds (for the original party or a transferee the Minister concurs in). -/
def binding (agreement : Bool) (party transfereeWithConcurrence : Bool) : Bool := agreement && (party || transfereeWithConcurrence)

theorem no_provider (s : List Service) (q : Bool) (c : Client) : safeHarbour false s q c = false := by
  simp [safeHarbour]

theorem newCosts_length (c : Cessation) : c.newCosts.length = c.properties.length := by
  unfold Cessation.newCosts; split <;> simp

def explain (provider : Bool) (services : List Service) (onlyQualified : Bool) (c : Client) : Finding :=
  ⟨safeHarbour provider services onlyQualified c,
    [⟨if safeHarbour provider services onlyQualified c
        then "The non-resident is not carrying on business in Canada solely because of the services."
        else "The 115.2 safe harbour does not apply.", "ITA 115.2(2)"⟩], []⟩

end Canteen.ITA.InvestmentServices
