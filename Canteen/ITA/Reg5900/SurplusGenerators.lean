import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S91.FapiTiming

/-!
# Foreign tax credit generators in underlying foreign tax: Regulations 5907(1.03) to (1.09)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-1.03-1.09.txt`):

**5907(1.03)** For A in "underlying foreign tax", the income or profits tax paid on a foreign affiliate's taxable
earnings or on a dividend it receives from another affiliate, and the increases to underlying foreign tax under (1.092),
(1.1) and (1.2), exclude tax (and increases) in respect of the affiliate's foreign accrual property income for a year if,
at any time in the year, a specified owner of the Canadian corporation is considered, under the tax law of a foreign
country taxing the income of (a) a corporation that is a pertinent person or partnership, to own less than all of its
shares the owner is considered to own for the Act; or (b) a partnership that is a pertinent person or partnership, to
have a lesser share of its income than for the Act.

**(1.04)** A *specified owner* of a corporation is the corporation, a partnership of which it is a member, its foreign
affiliate, a partnership with such an affiliate as member, or (under (1.06)(a)) a related Canadian person whose
affiliate funded the particular affiliate, that person's affiliates and their partnerships. **(1.05)** A *pertinent
person or partnership* of a particular affiliate is the affiliate, another affiliate in which it has, or that has in it,
an equity percentage, a partnership with a pertinent member, or (under (1.06)(b)) the funding affiliate or partnership,
non-resident corporations in which it has (or that have in it) an equity percentage, and their partnerships. **(1.06)**
That extension applies where, as part of the series that includes earning the FAPI, an affiliate of the corporation or
of a related Canadian person (or its partnership) funded the particular affiliate (or its partnership) other than by
arm's length debt or by acquiring shares.

**(1.07)** A specified owner does not own less than all the shares solely because it or the other corporation is not
treated as a corporation abroad. **(1.08)** A partner does not have a lesser share solely because of differences in
computing or allocating the partnership's income on admissions or withdrawals, treating the partnership as a
corporation, or not treating the member as a corporation. **(1.09)** A specified owner of shares whose dividends are
treated abroad as interest or another deductible payment is considered to own less than all of them.

The foreign-law treatment of each holding (in `FapiTiming.Holding`, shared with the parallel 91(4.1) to (4.7) rule for
foreign accrual tax), the parties' relationships and whether the funding was at arm's length are given.
-/

namespace Canteen.ITA.SurplusGenerators

open Canteen Canteen.ITA

/-- Who holds, for (1.04). -/
inductive Owner where
  | corporation | partnershipOfCorporation | foreignAffiliate | partnershipOfAffiliate
  /-- (1.06)(a): the related Canadian person, its affiliates, or their partnerships; `funded`: its affiliate funded
  the particular affiliate as part of the series, other than by arm's length debt or shares. -/
  | relatedFunder (funded : Bool)
  | other
  deriving Repr, DecidableEq

def Owner.specified : Owner → Bool
  | .relatedFunder f => f
  | .other => false
  | _ => true

/-- What is held, for (1.05). -/
inductive Entity where
  | particularAffiliate
  /-- Another affiliate with an equity percentage in, or of, the particular affiliate. -/
  | equityLinkedAffiliate
  | partnershipWithPertinentMember
  /-- (1.06)(b): the funding affiliate or partnership, entities equity-linked to it, and their partnerships; `funded`
  as for `Owner.relatedFunder`. -/
  | fundingChain (funded : Bool)
  | other
  deriving Repr, DecidableEq

def Entity.pertinent : Entity → Bool
  | .fundingChain f => f
  | .other => false
  | _ => true

/-- A holding by an owner in an entity, with its treatment under the foreign law taxing the entity's income. -/
structure Link where
  owner : Owner
  entity : Entity
  foreignLaw : FapiTiming.Holding
  deriving Repr, DecidableEq

/-- (1.03) to (1.09): the link is a generator mismatch. -/
def Link.generator (l : Link) : Bool := l.owner.specified && l.entity.pertinent && l.foreignLaw.mismatch

/-- A tax paid (or an increase) counted toward underlying foreign tax. -/
structure Tax where
  amount : Cents
  /-- In respect of the particular affiliate's foreign accrual property income. -/
  onFapi : Bool
  deriving Repr, DecidableEq

/-- (1.03): the amount counted in A of "underlying foreign tax". -/
def counted (t : Tax) (links : List Link) : Cents :=
  if t.onFapi && links.any Link.generator then 0 else t.amount

def explain (t : Tax) (links : List Link) : Finding :=
  ⟨decide (counted t links < t.amount), [
    ⟨s!"Underlying foreign tax counts {formatCents (counted t links)} of {formatCents t.amount}.",
      "ITR 5907(1.03)-(1.09)"⟩], []⟩

/-! ## Truths -/

/-- Tax on active business earnings is never excluded. -/
theorem active_counts (a : Cents) (ls : List Link) : counted ⟨a, false⟩ ls = a := rfl

/-- A difference only in entity classification is not a generator (1.07). -/
theorem classification_only (o : Owner) (e : Entity) :
    (Link.generator ⟨o, e, { ownsLessAbroad := true, onlyEntityClassification := true }⟩) = false := by
  simp [Link.generator, FapiTiming.Holding.mismatch]

/-- Deductible dividends always count as owning less (1.09), between a specified owner and a pertinent entity. -/
theorem deductible_dividends : (Link.generator ⟨.foreignAffiliate, .particularAffiliate,
    { dividendsDeductible := true }⟩) = true := rfl

/-- An unrelated holder's mismatch does not matter. -/
theorem other_owner (e : Entity) (h : FapiTiming.Holding) : (Link.generator ⟨.other, e, h⟩) = false := rfl

/-- Arm's length funding brings no related funder into the rule. -/
theorem arms_length_funding (e : Entity) (h : FapiTiming.Holding) :
    (Link.generator ⟨.relatedFunder false, e, h⟩) = false := rfl

/-- The same chain gives the same answer as the 91(4.1) rule for foreign accrual tax. -/
theorem parallels_fat (a : Cents) (ls : List Link) :
    counted ⟨a, true⟩ ls = FapiTiming.foreignAccrualTax a ((ls.filter fun l => l.owner.specified && l.entity.pertinent).map
      (·.foreignLaw)) := by
  simp only [counted, Bool.true_and, FapiTiming.foreignAccrualTax]
  congr 1
  simp only [List.any_map, List.any_filter, Function.comp_def]
  rfl

/-- `explain` concludes whether any tax is excluded. -/
theorem explain_sound (t : Tax) (ls : List Link) : (explain t ls).conclusion = decide (counted t ls < t.amount) := rfl

end Canteen.ITA.SurplusGenerators
