import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S150.ReturnFiling

/-!
# Extended meaning of carrying on business in Canada, and the offshore: sections 253 and 255

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-253-255.txt`):

**253** A non-resident person, or a trust to which Part XII.2 applies, is deemed to have carried on business in Canada
in a year, in respect of the activity or disposition, if in the year it (a) produces, grows, mines, creates,
manufactures, fabricates, improves, packs, preserves or constructs anything in Canada, in whole or in part, whether or
not it exports the thing without selling it first; (b) solicits orders or offers anything for sale in Canada through
an agent or servant, wherever the contract is to be completed; or (c) disposes of (i) Canadian resource property,
unless an amount for the disposition is included under 66.2(1)(a) or 66.4(1)(a), (ii) timber resource property (or an
option on or interest in it) that is not depreciable property, or (iii) real or immovable property in Canada (or an
option on or interest in it) that is not capital property, whether or not it exists.

**255** Canada includes, and always has included, (a) the seabed and subsoil of the submarine areas adjacent to its
coasts for which the federal or a provincial government grants rights to explore for, drill for or take minerals,
petroleum, natural gas or related hydrocarbons, and (b) the seas and airspace above them, for activities connected
with exploring for or exploiting those resources.

Whether the person in fact carries on business in Canada apart from section 253 is given, as are the places and the
kinds of each activity and property.
-/

namespace Canteen.ITA.DeemedBusiness

open Canteen Canteen.ITA

/-- Where an activity takes place, for section 255. -/
inductive Place where
  /-- Canada's land territory and internal waters. -/
  | land
  /-- The seabed and subsoil of a submarine area adjacent to Canada's coasts for which Canada or a province grants
  mineral or hydrocarbon rights. -/
  | licensedSeabed
  /-- The seas or airspace above such an area; `resourceActivity`: in connection with exploring for or exploiting those
  resources. -/
  | aboveLicensed (resourceActivity : Bool)
  /-- Anywhere else (including offshore areas with no such grant). -/
  | outside
  deriving Repr, DecidableEq

/-- 255: whether the place is in Canada. -/
def Place.inCanada : Place → Bool
  | .land | .licensedSeabed => true
  | .aboveLicensed r => r
  | .outside => false

/-- What the non-resident does or disposes of in the year. -/
inductive Activity where
  /-- 253(a): producing, growing, mining, creating, manufacturing, fabricating, improving, packing, preserving or
  constructing anything, in whole or in part, at the place. -/
  | produces (place : Place)
  /-- 253(b): soliciting orders or offering for sale at the place; `throughAgent`: through an agent or servant. -/
  | solicits (place : Place) (throughAgent : Bool)
  /-- 253(c)(i): disposing of Canadian resource property; `included66`: an amount is included under 66.2(1)(a) or
  66.4(1)(a) for it. -/
  | disposesResource (included66 : Bool)
  /-- 253(c)(ii): disposing of timber resource property (or an option on or interest in it). -/
  | disposesTimber (depreciable : Bool)
  /-- 253(c)(iii): disposing of real or immovable property (or an option on or interest in it). -/
  | disposesRealty (inCanada capitalProperty : Bool)
  deriving Repr, DecidableEq

/-- 253(a) to (c): the activity is deemed carrying on business in Canada. -/
def Activity.deemed : Activity → Bool
  | .produces p => p.inCanada
  | .solicits p a => p.inCanada && a
  | .disposesResource i => !i
  | .disposesTimber d => !d
  | .disposesRealty c k => c && !k

/-- The person's year. -/
structure Person where
  /-- A non-resident person, or a trust to which Part XII.2 applies. -/
  covered : Bool := true
  /-- Carries on business in Canada on ordinary principles, without section 253. -/
  inFact : Bool := false
  activities : List Activity := []
  deriving Repr, DecidableEq

/-- The activities deemed to be carrying on business in Canada. -/
def Person.deemedActivities (p : Person) : List Activity :=
  if p.covered then p.activities.filter Activity.deemed else []

/-- Whether the person carries on business in Canada in the year (in fact or under section 253). -/
def Person.carriesOnBusiness (p : Person) : Bool := p.inFact || !p.deemedActivities.isEmpty

/-- 150(1)(a): a non-resident corporation that carries on business in Canada (in fact or by 253) must file. -/
def mustFile (p : Person) (gainOrTcp taxPayable : Bool := false) : Bool :=
  ReturnFiling.Corporation.mustFile
    { resident := false, carriesOnBusiness := p.carriesOnBusiness, gainOrTcp := gainOrTcp, taxPayable := taxPayable }

def explain (p : Person) : Finding :=
  ⟨p.carriesOnBusiness, [
    ⟨if p.inFact then "Carries on business in Canada in fact."
      else s!"{p.deemedActivities.length} activity or disposition deemed to be carrying on business in Canada.",
      "ITA 253, 255"⟩], []⟩

/-! ## Truths -/

/-- Manufacturing in Canada is always deemed business there, even if everything made is exported unsold. -/
theorem produces_on_land : (Activity.produces .land).deemed = true := rfl

/-- Soliciting orders without an agent or servant in Canada is not deemed business. -/
theorem no_agent (p : Place) : (Activity.solicits p false).deemed = false := by
  cases p <;> simp [Activity.deemed]

/-- Selling Canadian real property held as capital property is never deemed business. -/
theorem capital_realty (c : Bool) : (Activity.disposesRealty c true).deemed = false := by
  cases c <;> rfl

/-- Drilling on licensed seabed is in Canada; the airspace above counts only for resource activities. -/
theorem offshore : Place.licensedSeabed.inCanada = true ∧ (Place.aboveLicensed false).inCanada = false := ⟨rfl, rfl⟩

/-- Section 253 does not reach a Canadian resident. -/
theorem resident_untouched (p : Person) (h : p.covered = false) : p.deemedActivities = [] := by
  simp [Person.deemedActivities, h]

/-- A non-resident corporation with a deemed activity must file a return. -/
theorem deemed_files (p : Person) (h : p.carriesOnBusiness = true) : mustFile p = true := by
  simp [mustFile, ReturnFiling.Corporation.mustFile, h]

/-- `explain` concludes whether the person carries on business in Canada. -/
theorem explain_sound (p : Person) : (explain p).conclusion = p.carriesOnBusiness := rfl

end Canteen.ITA.DeemedBusiness
