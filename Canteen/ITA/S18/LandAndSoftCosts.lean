import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 18(2) to (3.3): carrying costs of vacant land and soft costs of construction; 10(1.1), 53(1)(h)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-2-3.3-10-1.1-53-1-h.txt`):

**18(2)** Interest on debt relating to the acquisition of land, and provincial and municipal property taxes on land,
are deductible only to the extent of (e) the land's gross revenue for the year less the other amounts deducted in
computing income from it, plus (f) for a corporation whose principal business is leasing, renting, selling or developing
its real property for arm's length persons, its base level deduction; unless the land was (c) used in a business other
than one holding land for resale or development, or (d) held primarily to earn income from it. **(3)** That interest
includes interest on untraceable borrowings reasonably used for land, and on borrowings used to help a non-arm's length
person, a corporation of which the taxpayer is a specified shareholder or a 10% partnership acquire land (other than a
loan at a reasonable rate). "Land" excludes buildings, the land under them and the yard, parking and similar land
needed for their use, except land used for paid parking.

**18(2.2) to (2.5)** The base level deduction is prescribed-rate interest on $1 million for the year; nil for an
associated corporation, unless the group allocates up to $1 million among themselves (or the Minister does); prorated by
days over 365 for a year under 51 weeks.

**10(1.1), 53(1)(h)** What 18(2) denies is added to the land's cost: its inventory cost, or its adjusted cost base.

**18(3.1)** Outlays and expenses (other than capital cost allowance, landscaping, disability renovations and 20(29)
amounts) reasonably attributable to the period of construction, renovation or alteration of a building, and to owning
the land under it and its necessary yard and parking during that period, are not deductible but are added to the
building's cost. **(3.2)** These include interest on untraceable borrowings and on borrowings used to help related
persons build. **(3.3)** The period ends on the earlier of actual completion and the day all or substantially all of
the building is used for its purpose.
-/

namespace Canteen.ITA.LandAndSoftCosts

/-! ## Land: 18(2), (3) -/

/-- 18(3) "land": a building and the land under and around it needed for its use are not land, except paid parking. -/
inductive Site where
  | vacant
  | building
  | subjacent
  | yard
  deriving Repr, DecidableEq

def Site.isLand (s : Site) (paidParking : Bool) : Bool := paidParking || s == .vacant

structure Land where
  /-- 18(2)(a), with 18(3)(a), (b): interest on debt relating to the acquisition of the land. -/
  interest : Cents
  /-- (b): provincial and municipal property taxes. -/
  propertyTax : Cents
  /-- (c): used in a business other than one holding land for resale or development. -/
  usedInBusiness : Bool := false
  /-- (d): held primarily to earn income from the land. -/
  heldForIncome : Bool := false
  /-- (e): gross revenue from the land, and the other amounts deducted in computing income from it. -/
  grossRevenue : Cents := 0
  otherDeductions : Cents := 0
  /-- Inventory of a business (10(1.1)) or capital property (53(1)(h)). -/
  inventory : Bool := false
  deriving Repr

def Land.carrying (l : Land) : Cents := l.interest + l.propertyTax

def Land.netRevenue (l : Land) : Cents := l.grossRevenue - l.otherDeductions

/-- 18(2): the deductible carrying costs, given the base level deduction available to this land. -/
def Land.deduction (l : Land) (base : Cents) : Cents :=
  if l.usedInBusiness || l.heldForIncome then l.carrying else min l.carrying (l.netRevenue + base)

/-- 10(1.1), 53(1)(h): what is denied, added to the land's cost. -/
def Land.capitalized (l : Land) (base : Cents) : Cents := l.carrying - l.deduction base

/-- 18(2.2) to (2.5): the base level deduction. `allocated` is the group's allocation to the corporation when it is
associated (18(2.3), (2.4)); `rateBp` the prescribed rate in basis points; a year under 51 weeks is prorated. -/
def baseLevel (realEstateBusiness associated : Bool) (allocated : Cents) (rateBp days : Nat) : Cents :=
  if !realEstateBusiness then 0 else
    let principal := if associated then min allocated 100000000 else 100000000
    let full := principal * rateBp / 10000
    if days < 357 then full * days / 365 else full

/-- 18(2.3): the group's allocation may not exceed $1 million. -/
def allocationValid (allocations : List Cents) : Bool := decide (allocations.sum ≤ 100000000)

/-! ## Soft costs: 18(3.1) to (3.3) -/

structure Construction where
  actualCompletion : Nat
  /-- The day all or substantially all of the building is first used for its purpose. -/
  substantiallyUsed : Nat
  deriving Repr

/-- 18(3.3). -/
def Construction.completion (c : Construction) : Nat := min c.actualCompletion c.substantiallyUsed

structure Outlay where
  amount : Cents
  /-- The day the outlay or expense is attributable to. -/
  day : Nat
  /-- Relates to the construction, or to owning the land under the building or its necessary yard and parking
  (18(3.1)(a)(i), (ii)), including 18(3.2) interest. -/
  related : Bool := true
  /-- Capital cost allowance, landscaping (20(1)(aa)), disability renovations (20(1)(qq)) or a 20(29) amount. -/
  excepted : Bool := false
  deriving Repr

/-- 18(3.1)(b): the part added to the building's cost. -/
def Outlay.capitalized (o : Outlay) (c : Construction) : Cents :=
  if o.related && !o.excepted && decide (o.day < c.completion) then o.amount else 0

def addedToBuilding (os : List Outlay) (c : Construction) : Cents := (os.map (·.capitalized c)).sum

def deductibleOutlays (os : List Outlay) (c : Construction) : Cents := (os.map (fun o => o.amount - o.capitalized c)).sum

/-! ## Results -/

private theorem split (a b : Nat) (h : b ≤ a) : b + (a - b) = a := by omega

theorem deduction_le (l : Land) (b : Cents) : l.deduction b ≤ l.carrying := by
  unfold Land.deduction
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

/-- Nothing is lost: what is denied goes to the land's cost. -/
theorem conserved (l : Land) (b : Cents) : l.deduction b + l.capitalized b = l.carrying :=
  split _ _ (deduction_le l b)

/-- Land used in a business, or held for income, is outside 18(2). -/
theorem exempt (l : Land) (b : Cents) (h : l.usedInBusiness = true ∨ l.heldForIncome = true) :
    l.capitalized b = 0 := by
  rcases h with h | h <;> simp [Land.capitalized, Land.deduction, h]

/-- Otherwise, the deduction is limited to the land's net revenue and the base level deduction. -/
theorem limited (l : Land) (b : Cents) (h1 : l.usedInBusiness = false) (h2 : l.heldForIncome = false) :
    l.deduction b ≤ l.netRevenue + b := by
  simp only [Land.deduction, h1, h2, Bool.or_self, Bool.false_eq_true, ite_false]
  exact Nat.min_le_right _ _

theorem base_nil (assoc : Bool) (a r d : Nat) : baseLevel false assoc a r d = 0 := by simp [baseLevel]

/-- An associated corporation without an allocation has none. -/
theorem associated_nil (r d : Nat) : baseLevel true true 0 r d = 0 := by simp [baseLevel]

private theorem prorate (f d : Nat) (h : d < 357) : f * d / 365 ≤ f :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm 365]; exact Nat.mul_le_mul_left f (by omega))

/-- The base level deduction never exceeds interest on $1 million for a full year. -/
theorem base_le (assoc : Bool) (a r d : Nat) : baseLevel true assoc a r d ≤ 100000000 * r / 10000 := by
  have hp : (if assoc = true then min a 100000000 else 100000000) ≤ 100000000 := by
    split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _
  have hf : (if assoc = true then min a 100000000 else 100000000) * r / 10000 ≤ 100000000 * r / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ hp)
  simp only [baseLevel, Bool.not_true, Bool.false_eq_true, ite_false]
  split
  · exact Nat.le_trans (prorate _ _ (by assumption)) hf
  · exact hf

theorem completion_le (c : Construction) :
    c.completion ≤ c.actualCompletion ∧ c.completion ≤ c.substantiallyUsed :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- After completion, nothing more is added to the building. -/
theorem after_completion (o : Outlay) (c : Construction) (h : c.completion ≤ o.day) : o.capitalized c = 0 := by
  have : decide (o.day < c.completion) = false := decide_eq_false (Nat.not_lt.mpr h)
  simp [Outlay.capitalized, this]

private theorem cap_le (o : Outlay) (c : Construction) : o.capitalized c ≤ o.amount := by
  unfold Outlay.capitalized
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- Each outlay is either deducted or added to the building's cost. -/
theorem soft_conserved (os : List Outlay) (c : Construction) :
    addedToBuilding os c + deductibleOutlays os c = (os.map (·.amount)).sum := by
  induction os with
  | nil => rfl
  | cons o os ih =>
    simp only [addedToBuilding, deductibleOutlays, List.map_cons, List.sum_cons] at ih ⊢
    rw [Nat.add_add_add_comm, split _ _ (cap_le o c), ih]

def explain (l : Land) (b : Cents) : Finding :=
  ⟨l.capitalized b > 0, [⟨s!"Carrying costs of {formatCents l.carrying}: {formatCents (l.deduction b)} deductible, {formatCents (l.capitalized b)} added to the land's cost.",
    "ITA 18(2); 10(1.1); 53(1)(h)"⟩], []⟩

end Canteen.ITA.LandAndSoftCosts
