import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S89.CorporationClasses
import Canteen.ITA.S149.ExemptEntities
import Canteen.ITA.Reg400.ProvincialAllocation

/-!
# Federal Crown corporations: section 27, 124(3) and Regulation 7100

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in
`statute/ITA-27-124-3-ITR-7100.txt`):

**27(1)** Part I applies to a federal Crown corporation as if (a) income or loss from a business it carries on as agent
of Her Majesty, or from Her Majesty's property it administers, were its own, and (b) property, obligations and debts it
holds, administers, enters into or incurs as agent were its own. **(2)** A prescribed federal Crown corporation and any
corporation it controls are deemed not to be private corporations, and 149(1)(d) to (d.4) do not apply to them. **(3)**
Land of Her Majesty transferred to a prescribed federal Crown corporation for disposition is deemed not acquired or
disposed of in the course of its business.

**124(3)** No 124(1) abatement is allowed on taxable income that an Act of Parliament makes not subject to Part I tax,
or to a prescribed federal Crown corporation that is an agent of Her Majesty.

**Regulation 7100** The prescribed federal Crown corporations (for 27(2), (3), 89(1) "private corporation" and 124(3))
are the Canada Deposit Insurance Corporation, Canada Hibernia Holding Corporation, Canada Lands Company Limited, Canada
Mortgage and Housing Corporation, Canada Post Corporation, the Canadian Broadcasting Corporation, Cape Breton
Development Corporation, the Freshwater Fish Marketing Corporation, the Royal Canadian Mint, VIA Rail Canada Inc.,
Project Deliver II Ltd. and Build Canada Homes Holdings Inc.

Whether a corporation is a federal Crown corporation, an agent of Her Majesty or controlled by a prescribed one, its
agency income, and the income exempt by another Act are given. Where 27(2) removes 149(1)(d) to (d.4), the first
remaining paragraph found by `ExemptEntities` is not searched past.
-/

namespace Canteen.ITA.CrownCorporations

open Canteen

/-- Regulation 7100. -/
inductive Crown where
  | cdic | canadaHibernia | canadaLands | cmhc | canadaPost | cbc | capeBretonDevelopment | freshwaterFish | mint
  | viaRail | projectDeliverII | buildCanadaHomes
  /-- Any other federal Crown corporation. -/
  | other
  deriving Repr, DecidableEq, Inhabited

def Crown.prescribed : Crown → Bool
  | .other => false
  | _ => true

structure Corporation where
  /-- A federal Crown corporation, and which; none if it is not one. -/
  crown : Option Crown := none
  /-- Controlled by a prescribed federal Crown corporation. -/
  controlledByPrescribed : Bool := false
  /-- An agent of Her Majesty. -/
  agent : Bool := false
  /-- 27(1)(a): its own income, and the income of businesses and property it carries on or administers as agent. -/
  ownIncome : Int := 0
  agencyIncome : Int := 0
  deriving Repr, DecidableEq, Inhabited

def Corporation.prescribed (c : Corporation) : Bool := c.crown.any Crown.prescribed

/-- 27(2): the corporations it reaches. -/
def Corporation.caught (c : Corporation) : Bool := c.prescribed || c.controlledByPrescribed

/-- 27(1)(a): the income Part I sees. -/
def Corporation.income (c : Corporation) : Int :=
  if c.crown.isSome then c.ownIncome + c.agencyIncome else c.ownIncome

/-- 27(2) and 89(1): private status. -/
def Corporation.isPrivate (c : Corporation) (f : CorporationClasses.PrivateFacts) : Bool := !c.caught && f.isPrivate

/-- 27(2): the 149(1) public-sector paragraph that exempts it, with (d) to (d.4) unavailable. -/
def Corporation.exemptUnder (c : Corporation) (p : ExemptEntities.PublicCorp) : Option ExemptEntities.Para :=
  match p.exemptUnder with
  | some q => if c.caught && [ExemptEntities.Para.d, .d1, .d2, .d3, .d4].contains q then none else some q
  | none => none

/-- 27(3): Crown land transferred for disposition is not business property. -/
def Corporation.landOnAccountOfCapital (c : Corporation) (crownLandForDisposition : Bool) : Bool :=
  c.prescribed && crownLandForDisposition

/-- 124(3): the abatement, on the taxable income other than income exempt by an Act of Parliament, and none for a
prescribed agent of Her Majesty. -/
def Corporation.abatement (c : Corporation) (ti exemptByStatute : Cents)
    (es : List ProvincialAllocation.Establishment) : Cents :=
  if c.prescribed && c.agent then 0 else ProvincialAllocation.abatement (ti - exemptByStatute) es

def explain (c : Corporation) : Finding :=
  ⟨c.caught,
    [⟨if c.caught then "A prescribed federal Crown corporation (or controlled by one): not private, no 149(1)(d) to (d.4)."
      else "Not reached by 27(2).", "ITA 27(2); ITR 7100"⟩,
     ⟨if c.prescribed && c.agent then "A prescribed agent of Her Majesty: no provincial abatement."
      else "The abatement is available on taxable income subject to Part I.", "ITA 124(3)"⟩],
    ["Crown status", "agency", "control", "income exempt by statute"]⟩

/-! ## Truths -/

/-- A prescribed federal Crown corporation is never private. -/
theorem prescribed_not_private (c : Corporation) (f : CorporationClasses.PrivateFacts) (h : c.prescribed = true) :
    c.isPrivate f = false := by
  simp [Corporation.isPrivate, Corporation.caught, h]

/-- Nor is its subsidiary. -/
theorem subsidiary_not_private (c : Corporation) (f : CorporationClasses.PrivateFacts)
    (h : c.controlledByPrescribed = true) : c.isPrivate f = false := by
  simp [Corporation.isPrivate, Corporation.caught, h]

/-- A prescribed corporation wholly owned by the Crown is not exempt under 149(1)(d). -/
theorem no_d (c : Corporation) (p : ExemptEntities.PublicCorp) (h : c.prescribed = true)
    (hp : p.exemptUnder = some .d) : c.exemptUnder p = none := by
  simp [Corporation.exemptUnder, hp, Corporation.caught, h]

/-- A prescribed agent of Her Majesty gets no abatement. -/
theorem agent_no_abatement (c : Corporation) (ti x : Cents) (es : List ProvincialAllocation.Establishment)
    (h : c.prescribed = true) (ha : c.agent = true) : c.abatement ti x es = 0 := by
  simp [Corporation.abatement, h, ha]

/-- Agency income is taxed as the federal Crown corporation's own. -/
theorem agency_income (c : Corporation) (h : c.crown.isSome = true) : c.income = c.ownIncome + c.agencyIncome := by
  simp [Corporation.income, h]

/-- Unlisted federal Crown corporations are not prescribed. -/
theorem other_not_prescribed : Crown.other.prescribed = false := rfl

/-- `explain` concludes whether 27(2) reaches the corporation. -/
theorem explain_sound (c : Corporation) : (explain c).conclusion = c.caught := rfl

end Canteen.ITA.CrownCorporations
