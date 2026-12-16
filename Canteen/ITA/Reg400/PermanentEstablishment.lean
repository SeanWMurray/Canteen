import Canteen.Core.Finding

/-!
# Permanent establishments: Regulations 400(2) and 8201

*Income Tax Regulations*, as consolidated to 2026-10-29 (400(2) verbatim in
`statute/ITA-124-ITR-400-413.txt`, 8201 in `statute/ITR-8201.txt`):

**400(2)** For the provincial allocation of a corporation's taxable income, a permanent establishment is a fixed place
of business (an office, branch, mine, oil well, farm, timberland, factory, workshop or warehouse), and (a) with no fixed
place of business, the principal place where the business is conducted; (b) a place where an employee or agent with
general authority to contract, or with a stock of the corporation's merchandise from which orders are regularly filled,
is established; (c) for an insurer, each province and country where it is registered or licensed; (d) land owned in a
province, for a corporation otherwise having a permanent establishment in Canada; (e) a place where it uses substantial
machinery or equipment in the year; and (e.1) failing all else, its designated head or registered office; (f) dealings
through a commission agent, broker or other independent agent, or an office solely for buying merchandise, and (g) a
subsidiary at a place, do not of themselves make one.

**8201** For 16.1(1), 18(5), 100(1.3), 112(2), 125.4(1), 125.5(1), 127(9), 128.1(4)(b)(ii), 181.3(5)(a), 190.14(2)(b),
233.8, 248(1) "Canadian banking business" and 260(5)(a), the same for any person or partnership, but without (d) or
(e.1), the principal place counting only where there is no fixed place of business at all; and for a resident of a
treaty country whose treaty gives "permanent establishment" a meaning, that meaning applies.

Each place's facts are given.
-/

namespace Canteen.ITA.PermanentEstablishment

open Canteen

structure Place where
  name : String
  inCanada : Bool := true
  fixedPlaceOfBusiness : Bool := false
  principalPlace : Bool := false
  /-- (b), 8201(a). -/
  agentWithAuthority : Bool := false
  agentWithStock : Bool := false
  /-- (c), 8201(b): an insurer registered or licensed there. -/
  insurerRegistered : Bool := false
  /-- (d): land owned there. -/
  landOwned : Bool := false
  /-- (e), 8201(c). -/
  substantialMachinery : Bool := false
  /-- (e.1): designated in the incorporating documents or by-laws as the head or registered office. -/
  designatedHeadOffice : Bool := false
  deriving Repr, DecidableEq, Inhabited

inductive Regime where
  /-- Part IV, provincial allocation of a corporation's income. -/
  | allocation
  /-- 8201, the Act's other uses. -/
  | general
  deriving Repr, DecidableEq, Inhabited

/-- The places that are establishments by (b), (c) and (e) or as fixed places of business. -/
def Place.direct (p : Place) : Bool :=
  p.fixedPlaceOfBusiness || p.agentWithAuthority || p.agentWithStock || p.insurerRegistered || p.substantialMachinery

structure Facts where
  places : List Place
  /-- 8201: the treaty meaning, for a resident of a treaty country that defines the expression. -/
  treatyEstablishments : Option (List String) := none
  deriving Repr, DecidableEq, Inhabited

def Facts.anyFixed (f : Facts) : Bool := f.places.any (·.fixedPlaceOfBusiness)

/-- The establishments before (d) and (e.1): the direct ones, and the principal place where there is no fixed place. -/
def Facts.basic (f : Facts) : List Place :=
  f.places.filter (fun p => p.direct || (!f.anyFixed && p.principalPlace))

def Facts.establishments (f : Facts) (r : Regime) : List String :=
  match r with
  | .general =>
    match f.treatyEstablishments with
    | some l => l
    | none => f.basic.map (·.name)
  | .allocation =>
    let base := f.basic
    let inCanada := base.any (·.inCanada)
    let withLand := f.places.filter (fun p => p.direct || (!f.anyFixed && p.principalPlace) ||
      (inCanada && p.landOwned && p.inCanada))
    if withLand.isEmpty then (f.places.filter (·.designatedHeadOffice)).map (·.name) else withLand.map (·.name)

def Facts.has (f : Facts) (r : Regime) (name : String) : Bool := (f.establishments r).contains name

/-! ## Truths -/

theorem independent_agent_alone (n : String) :
    (Facts.mk [{ name := n }] none).establishments .general = [] := by
  simp [Facts.establishments, Facts.basic, Facts.anyFixed, Place.direct]

theorem treaty_governs (f : Facts) (l : List String) (h : f.treatyEstablishments = some l) :
    f.establishments .general = l := by
  simp [Facts.establishments, h]

def explain (f : Facts) (r : Regime) : Finding :=
  ⟨!(f.establishments r).isEmpty,
    [⟨s!"Permanent establishments: {f.establishments r}.", "ITR 400(2); 8201"⟩], []⟩

end Canteen.ITA.PermanentEstablishment
