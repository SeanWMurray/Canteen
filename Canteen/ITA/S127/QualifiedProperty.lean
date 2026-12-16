import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S127.InvestmentCredits
import Canteen.ITA.S127.PrescribedInvestmentProperty

/-!
# Qualified property for the Atlantic investment tax credit: 127(9) "qualified property" and Regulations 4609, 4610

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (the Act's definition verbatim in
`statute/ITA-127-9-atlantic-apprenticeship.txt`, the Regulations in `statute/ITR-4609-4610.txt`):

**127(9) "qualified property"** is property (other than qualified resource property) that is (a) a prescribed building
acquired after June 23, 1975, (b) prescribed machinery and equipment acquired after June 23, 1975, or (b.1) prescribed
energy generation and conservation property acquired after March 28, 2012, not used or acquired for use or lease for any
purpose before the taxpayer acquired it, and that is (c) to be used by the taxpayer in Canada primarily for (i)
manufacturing or processing goods for sale or lease, (ii) farming or fishing, (iii) logging, (iv) storing grain or (v)
harvesting peat; (c.1) property (other than (b.1) property) to be used primarily to produce or process electricity or
steam in the prescribed area, all or substantially all of it used in the taxpayer's other business or sold to a related
person, and used primarily to manufacture or process goods there for sale or lease; or (d) to be leased to a lessee (not
exempt under 149) reasonably expected to use it primarily for a (c) purpose, but for (b) or (b.1) property only if (i) a
leasing or financing corporation, (ii) a manufacturer, or (iii) a seller or servicer of such property leases it in the
ordinary course of its business in Canada, or (iv) it is a fishing vessel leased by an individual to a corporation it
controls that fishes under the individual's licences. Canada includes the prescribed offshore region.

Which property is a prescribed building, machinery and equipment or energy property (Regulation 4600) is
`PrescribedInvestmentProperty`. **Reg. 4609, 4610** The offshore region off the Gaspé Peninsula and the Atlantic
provinces is prescribed; the prescribed area is those provinces and the Gaspé Peninsula.

The property is a `PrescribedInvestmentProperty.Property`; its use and the lessor's business are given.
-/

namespace Canteen.ITA.QualifiedProperty

open Canteen

open Canteen.ITA.PrescribedInvestmentProperty (Property)

inductive Purpose where
  | manufacturing | farmingOrFishing | logging | grainStorage | peat | other
  deriving Repr, DecidableEq, Inhabited

def Purpose.qualifying : Purpose → Bool
  | .other => false
  | _ => true

inductive Lessor where
  | leasingOrFinance | manufacturer | dealer
  /-- (d)(iv): an individual leasing a fishing vessel to a corporation it controls that fishes under its licences. -/
  | fishingVesselToOwnCorporation
  | other
  deriving Repr, DecidableEq, Inhabited

inductive Use where
  /-- (c): used by the taxpayer, in Canada (with the offshore region), primarily for the purpose. -/
  | own (purpose : Purpose)
  /-- (c.1): electricity or steam in the prescribed area, all or substantially all used in its other business or sold
  to a related person, and used primarily to manufacture or process goods there. -/
  | electricity (conditionsMet : Bool)
  /-- (d): leased to a lessee (not exempt under 149) expected to use it primarily for the purpose. -/
  | leased (purpose : Purpose) (lesseeExempt : Bool) (lessor : Lessor)
  deriving Repr, DecidableEq, Inhabited

structure Acquisition where
  description : String := ""
  property : Property
  acquired : Date
  /-- Used, or acquired for use or lease, before the taxpayer acquired it. -/
  usedBefore : Bool := false
  qualifiedResourceProperty : Bool := false
  use : Use
  inCanada : Bool := true
  /-- Acquired primarily for use in the Atlantic provinces, the Gaspé Peninsula or the offshore region. -/
  atlantic : Bool := true
  capitalCost : Cents
  deriving Repr, DecidableEq, Inhabited

def after (d : Date) (y m dd : Nat) : Bool := (⟨y, m, dd⟩ : Date).toDays < d.toDays

/-- (a), (b), (b.1). -/
def Acquisition.prescribed (q : Acquisition) : Bool :=
  ((q.property.prescribedBuilding || q.property.machinery) && after q.acquired 1975 6 23) ||
    (q.property.energy && after q.acquired 2012 3 28)

def Acquisition.useOk (q : Acquisition) : Bool :=
  match q.use with
  | .own p => q.inCanada && p.qualifying
  | .electricity ok => ok && !q.property.energy
  | .leased p exempt lessor =>
    q.inCanada && p.qualifying && !exempt &&
      (q.property.prescribedBuilding || lessor != .other)

def Acquisition.qualified (q : Acquisition) : Bool :=
  !q.qualifiedResourceProperty && q.prescribed && !q.usedBefore && q.useOk

/-- 127(9) "investment tax credit" (a)(iii) with "specified percentage": 10% in the Atlantic region. -/
def Acquisition.credit (q : Acquisition) : Cents :=
  if q.qualified then InvestmentCredits.atlanticCredit q.atlantic q.capitalCost else 0

/-! ## Truths -/

theorem used_not_qualified (q : Acquisition) (h : q.usedBefore = true) : q.qualified = false := by
  simp [Acquisition.qualified, h]

theorem credit_le (q : Acquisition) : q.credit ≤ q.capitalCost := by
  unfold Acquisition.credit InvestmentCredits.atlanticCredit; split
  · split
    · exact Nat.div_le_self _ _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

theorem unprescribed_not_qualified (q : Acquisition) (h : q.property.prescribed = false) : q.qualified = false := by
  simp [Property.prescribed] at h
  simp [Acquisition.qualified, Acquisition.prescribed, h]

def explain (q : Acquisition) : Finding :=
  ⟨q.qualified, [⟨s!"{q.description}: {if q.qualified then "" else "not "}qualified property; credit " ++
    s!"{formatCents q.credit}.", "ITA 127(9) qualified property"⟩], []⟩

end Canteen.ITA.QualifiedProperty
