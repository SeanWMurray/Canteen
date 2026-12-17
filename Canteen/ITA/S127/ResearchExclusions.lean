import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# What SR&ED expenditures do not qualify: Regulations 2900(2), (3), (11), 2902 and 2903, and Act 37(8)(e)

*Income Tax Regulations* and *Income Tax Act*, as consolidated to 2026-11-12 (verbatim in
`statute/ITR-2900-2-3-11-2902-2903.txt`):

**2900(2)** Directly attributable to SR&ED are (a) materials consumed or transformed in it, (b) the reasonable portion of
the salary of an employee who directly undertakes, supervises or supports it, and (c) other expenditures directly related
to it that would not have been incurred without it. **(3)** Directly attributable to providing premises, facilities or
equipment for it are (a) their maintenance and upkeep and (b) other expenditures directly related to that provision that
would not have been incurred without them. **(11)** The depreciable property prescribed for "first term shared-use-
equipment" is (a) a building, (b) a leasehold interest in one, and (c), (d) property (or part of one) intended, when
acquired, to be used for SR&ED during the assembly, construction or commissioning of a commercial facility, plant or line
but primarily for other purposes over its useful life (or to have its value consumed primarily in them).

**2902** A prescribed expenditure, excluded from "qualified expenditure" by 127(9), is (a) a current expenditure on (i)
the general administration or management of a business: (A) administrative salary of a person whose duties are not all
or substantially all directed to SR&ED, except so far as 2900(2) or (3) makes it directly attributable, (B) legal or
accounting fees, (C) 20(1)(c) to (g) amounts (interest, financing and borrowing costs), (D) entertainment, (E)
advertising or selling, (F) conferences or conventions, (G) dues to a scientific or technical society and (H) fines and
penalties, or (ii) maintenance and upkeep of premises, facilities or equipment not attributable to SR&ED; (b) a capital
expenditure (i) to acquire property, other than shared-use equipment or premises, facilities or equipment intended to be
used all or substantially all for SR&ED in Canada over their useful life (or to be consumed all or substantially all in
it), (ii) to acquire qualified property, or (iii) to acquire property used, or acquired for use or lease, by anyone
before; (c) an expenditure to acquire rights in or arising from SR&ED; (d) an SR&ED expenditure deductible as a gift
(110.1, 118.1); and (e) an expenditure so far as it is reimbursed by a resident person other than a government, its agent,
a corporation it controls or a municipal or public body, or by a non-resident so far as the non-resident deducts the
reimbursement in computing its taxable income earned in Canada.

**2903** A special-purpose building has working areas designed and built for a displacement of at most 0.02 µm in any
direction and, per 0.028 cubic metres of air, (a) at most 350 airborne particles, none over 0.1 µm, (b) at most 75, none
over 0.2 µm, (c) at most 30, none over 0.3 µm, or (d) at most 10, none over 0.5 µm. **37(8)(e)** No SR&ED expenditure
includes (i) a capital expenditure to acquire a building or a leasehold interest in one, or (ii) an outlay to use one,
other than a prescribed special-purpose building, or (iii), (iv) a payment to a non-arm's length corporation or approved
institute so far as it funds a building or its rent.

Each expenditure's kind, nature, intended use, reimbursement and whether it is directly attributable are given. Lengths
are in nanometres (0.02 µm is 20 nm).
-/

namespace Canteen.ITA.ResearchExclusions

open Canteen

/-- The kinds of current expenditure 2902(a) and 2900(2), (3) distinguish. -/
inductive Current where
  /-- Salary of a person whose duties are not all or substantially all directed to SR&ED. -/
  | adminSalary
  | legalOrAccounting
  /-- 20(1)(c) to (g): interest, financing and borrowing costs. -/
  | financing
  | entertainment
  | advertising
  | conference
  | membership
  | fine
  /-- Maintenance and upkeep of premises, facilities or equipment. -/
  | upkeep
  | materials
  /-- Salary of an employee who directly undertakes, supervises or supports SR&ED. -/
  | researchSalary
  | other
  deriving DecidableEq, Repr

inductive Nature where
  | current (k : Current)
  /-- A capital expenditure to acquire property. -/
  | capital
  /-- An expenditure to acquire rights in or arising from SR&ED. -/
  | rights
  deriving DecidableEq, Repr

/-- Who reimburses an expenditure (2902(e)). -/
inductive Payer where
  | none
  /-- A government, its agent, a corporation it controls, or a municipal or public body. -/
  | government
  | resident
  /-- A non-resident that deducts the reimbursement in computing its taxable income earned in Canada. -/
  | nonResidentDeducting
  | nonResidentOther
  deriving DecidableEq, Repr

structure Expenditure where
  nature : Nature
  amount : Cents
  /-- Directly attributable to SR&ED (2900(2)) or to providing premises, facilities or equipment for it (2900(3)):
  materials consumed or transformed, the related portion of salary, or expenditures that would not have been incurred
  without it. -/
  attributable : Bool := false
  /-- A capital expenditure: for shared-use equipment, or for premises, facilities or equipment intended to be used (or
  consumed) all or substantially all in SR&ED in Canada over their useful life. -/
  dedicated : Bool := false
  /-- A capital expenditure: for qualified property (127(9)), or for property used or acquired for use before. -/
  qualifiedOrUsed : Bool := false
  /-- Deductible as a gift under 110.1 or 118.1. -/
  gift : Bool := false
  payer : Payer := .none
  reimbursed : Cents := 0
  deriving Repr

/-- 2902(a): a current expenditure on general administration or management, or on upkeep, not attributable to SR&ED. -/
def adminOrUpkeep (attributable : Bool) : Current → Bool
  | .adminSalary | .upkeep => !attributable
  | .legalOrAccounting | .financing | .entertainment | .advertising | .conference | .membership | .fine => true
  | .materials | .researchSalary | .other => false

/-- 2902(a) to (d): the whole expenditure is prescribed. -/
def wholly (e : Expenditure) : Bool :=
  e.gift ||
  match e.nature with
  | .current k => adminOrUpkeep e.attributable k
  | .capital => !e.dedicated || e.qualifiedOrUsed
  | .rights => true

/-- 2902(e): whether a reimbursement by this payer makes the expenditure prescribed. -/
def Payer.counts : Payer → Bool
  | .resident | .nonResidentDeducting => true
  | .none | .government | .nonResidentOther => false

/-- 2902: the prescribed part of an expenditure. -/
def prescribed (e : Expenditure) : Cents :=
  if wholly e then e.amount else if e.payer.counts then min e.reimbursed e.amount else 0

/-- 127(9) "qualified expenditure" (c): the prescribed expenditures among a list. -/
def total (es : List Expenditure) : Cents := (es.map prescribed).sum

/-! ## Buildings -/

structure Building where
  /-- The greatest displacement the working areas are designed for, in nanometres. -/
  displacement : Nat
  /-- The largest airborne particle they allow, in nanometres. -/
  largestParticle : Nat
  /-- The most airborne particles they allow per 0.028 cubic metres. -/
  particles : Nat
  deriving Repr

/-- 2903: a special-purpose building. -/
def Building.specialPurpose (b : Building) : Bool :=
  b.displacement ≤ 20 &&
  ((b.largestParticle ≤ 100 && b.particles ≤ 350) || (b.largestParticle ≤ 200 && b.particles ≤ 75) ||
   (b.largestParticle ≤ 300 && b.particles ≤ 30) || (b.largestParticle ≤ 500 && b.particles ≤ 10))

/-- 37(8)(e)(i), (ii): whether the cost of acquiring, leasing or using a building may be an SR&ED expenditure. -/
def buildingAllowed (b : Building) : Bool := b.specialPurpose

/-- 2900(11): depreciable property prescribed for "first term shared-use-equipment" (so not shared-use equipment): a
building, a leasehold interest in one, or property intended, when acquired, for SR&ED while a commercial facility, plant
or line is assembled, built or commissioned but primarily for other purposes over its useful life. -/
def sharedUseExcluded (building leasehold commissioning primarilyOther : Bool) : Bool :=
  building || leasehold || (commissioning && primarilyOther)

def explain (e : Expenditure) : Finding :=
  ⟨prescribed e != 0, [
    ⟨if wholly e then s!"The expenditure of {formatCents e.amount} is a prescribed expenditure in full."
     else s!"Of {formatCents e.amount}, {formatCents (prescribed e)} is prescribed as reimbursed.", "ITR 2902"⟩,
    ⟨s!"{formatCents (prescribed e)} is not a qualified expenditure.", "ITA 127(9) \"qualified expenditure\" (c)"⟩], []⟩

/-! ## Truths -/

/-- The prescribed part never exceeds the expenditure. -/
theorem prescribed_le (e : Expenditure) : prescribed e ≤ e.amount := by
  unfold prescribed; split
  · exact Nat.le_refl _
  · split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _

/-- Interest and financing costs are never qualified, however attributable. -/
theorem financing_prescribed (e : Expenditure) (h : e.nature = .current .financing) : prescribed e = e.amount := by
  simp [prescribed, wholly, h, adminOrUpkeep]

/-- A government grant that reimburses a current SR&ED expenditure does not make it prescribed (127(18) reduces it
instead). -/
theorem government_not_prescribed (e : Expenditure) (h : e.nature = .current .researchSalary) (hg : e.gift = false)
    (hp : e.payer = .government) : prescribed e = 0 := by
  simp [prescribed, wholly, h, hg, hp, adminOrUpkeep, Payer.counts]

/-- An ordinary building is never an SR&ED expenditure: displacement over 0.02 µm fails 2903. -/
theorem ordinary_building (b : Building) (h : 20 < b.displacement) : buildingAllowed b = false := by
  have : ¬ b.displacement ≤ 20 := by omega
  simp [buildingAllowed, Building.specialPurpose, this]

/-- The total is the sum of the parts, each within its expenditure. -/
theorem total_le (es : List Expenditure) : total es ≤ (es.map (·.amount)).sum := by
  induction es with
  | nil => exact Nat.le_refl _
  | cons e es ih => simp only [total, List.map_cons, List.sum_cons] at *; exact Nat.add_le_add (prescribed_le e) ih

/-- `explain` concludes whether any of the expenditure is prescribed. -/
theorem explain_sound (e : Expenditure) : (explain e).conclusion = (prescribed e != 0) := rfl

end Canteen.ITA.ResearchExclusions
