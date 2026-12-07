import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S125_4.FilmCredits

/-!
# Film credits: what labour counts, co-producers, tax shelters, revoked certificates and no doubling: 125.4(1.1), (2),
# (4), (6), (7), 125.5(2), (4) to (6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.4-1.1-2-4-7-125.5-2-4-6.txt`):

**125.4(2), 125.5(2)** Labour expenditure excludes remuneration based on profits or revenues and (for 125.4) for
services rendered by a non-resident who is not a Canadian citizen; post-production services count only for the listed
technical duties (colourists, editors, mixers, sound and effects technicians and the like) or prescribed duties; SR&ED
amounts under section 37 are excluded; (125.4) a co-producer's payments to another qualified corporation for the
production are neither its labour expenditure nor its cost; (125.5) advertising, marketing, promotion, market research
and amounts for other productions are excluded. **125.4(1.1)** Productions with 2020 or 2021 labour expenditure have
three years rather than two for the production commencement time. **125.4(4)** No credit for a production that is (or
whose holder is) a 143.2 tax shelter investment. **125.4(5), 125.5(5)** The credits are government assistance received at
the year-end. **125.4(6), 125.5(6)** A certificate obtained by an omission or misstatement, or for a production that does
not qualify, may be revoked (for a series, episode by episode, the revoked episodes' costs not counting) and is deemed
never issued. **(7)** Canadian Heritage issues guidelines. **125.5(4)** No production services credit for a production
claiming the Canadian production credit.

The facts are given.
-/

namespace Canteen.ITA.FilmCreditRules

open Canteen

/-! ## Labour expenditure, 125.4(2), 125.5(2) -/

inductive Duty where
  | colourist | assistantColourist | mixer | assistantMixer | soundEditor | soundEffectsTechnician | pictureEditor
  | seniorEditor | specialEffectsEditor | computerGraphicsDesigner | animationCameraman | boomOperator | cutter
  | dubbingTechnician | encodingTechnician | subtitleTechnician | otherListedOrPrescribed
  | other
  deriving Repr, DecidableEq, Inhabited

def Duty.listed : Duty → Bool
  | .other => false
  | _ => true

inductive Stage where
  | production | postProduction
  deriving Repr, DecidableEq, Inhabited

structure Payment where
  amount : Cents
  stage : Stage := .production
  duty : Duty := .other
  /-- (a)(i): remuneration based on profits or revenues. -/
  profitBased : Bool := false
  /-- (a)(ii): rendered while non-resident, and a Canadian citizen. -/
  nonResident : Bool := false
  citizen : Bool := false
  /-- (c): an SR&ED amount to which section 37 applies. -/
  section37 : Bool := false
  /-- (d): paid by a co-producer to another qualified corporation for the production (125.4). -/
  toCoProducer : Bool := false
  /-- 125.5(2)(d): advertising, marketing, promotion, market research, or another production. -/
  nonProductionCost : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 125.4(2): whether a payment counts as labour expenditure for the Canadian production credit. -/
def Payment.countsCanadian (p : Payment) : Bool :=
  !p.profitBased && (!p.nonResident || p.citizen) && (p.stage == .production || p.duty.listed) && !p.section37 &&
    !p.toCoProducer

/-- 125.5(2): whether a payment counts as Canadian labour expenditure for the production services credit. -/
def Payment.countsServices (p : Payment) : Bool :=
  !p.profitBased && (p.stage == .production || p.duty.listed) && !p.section37 && !p.nonProductionCost

def labourCanadian (ps : List Payment) : Cents := ((ps.filter (·.countsCanadian)).map (·.amount)).sum

def labourServices (ps : List Payment) : Cents := ((ps.filter (·.countsServices)).map (·.amount)).sum

/-- 125.4(2)(d): the co-producer's cost of the production excludes payments to the other qualified corporation. -/
def coProducerCost (cost paidToOther : Cents) : Cents := cost - paidToOther

/-! ## Commencement, shelters, revocation and doubling, 125.4(1.1), (4), (6), 125.5(4), (6) -/

/-- 125.4(1.1): the years allowed after the certificate application for principal photography to begin. -/
def commencementYears (labourIn2020or2021 : Bool) : Nat := if labourIn2020or2021 then 3 else 2

/-- 125.4(4): no credit for a tax shelter investment. -/
def creditAllowed (taxShelter : Bool) : Bool := !taxShelter

/-- 125.4(6)(b): a series' cost after revoked episodes (each episode's cost, and whether revoked). -/
def seriesCost (episodes : List (Cents × Bool)) : Cents := ((episodes.filter (!·.2)).map (·.1)).sum

/-- 125.4(6)(c), 125.5(6): a revoked certificate is deemed never issued. -/
def certified (issued revoked : Bool) : Bool := issued && !revoked

/-- 125.5(4): the production services credit only where no Canadian production credit is claimed. -/
def servicesCreditAllowed (canadianCreditClaimed : Bool) : Bool := !canadianCreditClaimed

/-- The production's credit after these rules: 125.4(3) on the eligible labour, if certified and not a shelter. -/
def credit (p : FilmCredits.Production) (issued revoked taxShelter : Bool) : Cents :=
  if certified issued revoked && creditAllowed taxShelter then p.credit else 0

theorem profit_based_excluded (p : Payment) (h : p.profitBased = true) : p.countsCanadian = false := by
  simp [Payment.countsCanadian, h]

theorem shelter_nil (p : FilmCredits.Production) (i r : Bool) : credit p i r true = 0 := by
  simp [credit, creditAllowed]

def explain (ps : List Payment) : Finding :=
  ⟨true, [⟨s!"The labour expenditure for the Canadian production credit is {formatCents (labourCanadian ps)}.",
    "ITA 125.4(2)"⟩], []⟩

end Canteen.ITA.FilmCreditRules
