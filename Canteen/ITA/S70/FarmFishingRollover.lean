import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Farm and fishing property passed to a child: 70(9) to (9.21), (10), 73(3) to (4.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-70-9-10-73-3-4.1.txt`):

**70(9), (9.01)** On death, land in Canada or depreciable property in Canada of a prescribed class used principally in
a farming or fishing business in Canada in which the taxpayer, their spouse or common-law partner, child or parent was
actively engaged on a regular and continuous basis, passing to a child resident in Canada and vesting within 36 months
(or longer, on application): instead of 70(5), (a) the deceased disposes of it for its adjusted cost base (land) or the
lesser of its capital cost and its share of the class's undepreciated capital cost (depreciable property), or (b) on
election, for an amount the legal representative designates between that amount and fair market value (clamped to
that range); the child acquires it for the same amount, and 70(5)(c) keeps the capital cost of depreciable property.
**(9.1), (9.11)** The same for a spousal trust's property passing to the settlor's child (not modelled).

**70(9.2), (9.21)** The same for a share of a family farm or fishing corporation or an interest in a family farm or
fishing partnership: (a) a share at its adjusted cost base, a partnership interest (other than a 100(3) interest) not
disposed of, the child taking the deceased's cost and adjustments; (b) on election, a designated amount between
adjusted cost base and fair market value.

**70(10)** A *child* includes a grandchild, a great-grandchild, a child's spouse, and a person wholly dependent on the
taxpayer before 19 in their custody. A *share of the capital stock of a family farm or fishing corporation* and an
*interest in a family farm or fishing partnership* are those all or substantially all of whose property's value is
property used principally in such a business by the corporation, partnership, the individual or their family, shares
or interests in other such corporations or partnerships, or both.

**73(3), (3.1)** During life, the same property transferred to a child resident in Canada is disposed of for the
actual proceeds, but no more than the greater of fair market value and the adjusted cost base (or capital cost
amount), and no less than the lesser of them; 69(1) does not apply; the child takes that cost, keeping the capital
cost of depreciable property. **73(4), (4.1)** The same for family farm or fishing corporation shares and partnership
interests; and a partnership interest given for no consideration may, on election, pass at the parent's cost with no
disposition.

Whether property qualifies (the use and active-engagement tests, and the 70(10) all-or-substantially-all tests) is a
fact or judgment call.
-/

namespace Canteen.ITA.FarmFishingRollover

open Canteen

/-- 70(10): who is a child. -/
inductive Relation where
  | child
  | grandchild
  | greatGrandchild
  | childsSpouse
  | dependent
  | other
  deriving Repr, DecidableEq, Inhabited

def Relation.isChild : Relation → Bool
  | .other => false
  | _ => true

inductive Kind where
  | land (acb : Cents)
  /-- Depreciable property of a prescribed class: its capital cost, the class's undepreciated capital cost, and the
  capital cost of all the class's undisposed property. -/
  | depreciable (capitalCost classUcc classCapitalCost : Cents)
  | farmShare (acb : Cents)
  | farmPartnership (acb : Cents)
  deriving Repr, DecidableEq, Inhabited

structure Transfer where
  kind : Kind
  value : Cents
  relation : Relation
  childResident : Bool := true
  inCanada : Bool := true
  /-- The use and active-engagement tests, or the 70(10) tests for shares and partnership interests. -/
  qualifies : Answer
  /-- 70(9)(c), (9.2)(c): vested indefeasibly within 36 months, or the Minister's longer period. -/
  vestedInTime : Bool := true
  deriving Repr

/-- The lesser of capital cost and the property's share of the class's undepreciated capital cost. -/
def depreciableAmount (cc ucc classCc : Cents) : Cents := min cc (if classCc = 0 then 0 else ucc * cc / classCc)

/-- The amount the rules fall back to: adjusted cost base, or for depreciable property `depreciableAmount`. -/
def Kind.floor : Kind → Cents
  | .land a | .farmShare a | .farmPartnership a => a
  | .depreciable cc u t => depreciableAmount cc u t

/-- `x`, but no more than the greater and no less than the lesser of `a` and `b`. -/
def clamp (x a b : Cents) : Cents := max (min a b) (min x (max a b))

def deathApplies (t : Transfer) : Bool :=
  t.relation.isChild && t.childResident && t.inCanada && t.vestedInTime && t.qualifies.value

/-- 70(5), (9.01), (9.21): the deceased's proceeds; `none` where a partnership interest is not disposed of. -/
def deathProceeds (t : Transfer) (designated : Option Cents) : Option Cents :=
  if !deathApplies t then some t.value
  else match designated, t.kind with
    | none, .farmPartnership _ => none
    | none, k => some k.floor
    | some d, k => some (clamp d t.value k.floor)

def lifetimeApplies (t : Transfer) : Bool := t.relation.isChild && t.childResident && t.inCanada && t.qualifies.value

/-- 73(3.1), (4.1), or else 69(1)(b) for a sale to a related person below value: the parent's proceeds; `none` for an
elected gift of a partnership interest. -/
def lifetimeProceeds (t : Transfer) (actual : Cents) (giftElection : Bool := false) : Option Cents :=
  if !lifetimeApplies t then some (max actual t.value)
  else match t.kind with
    | .farmPartnership _ => if giftElection && actual = 0 then none else some (clamp actual t.value t.kind.floor)
    | k => some (clamp actual t.value k.floor)

/-- The child's cost: the proceeds, or the parent's cost where the partnership interest rolls over. -/
def childCost (t : Transfer) (proceeds : Option Cents) : Cents :=
  match proceeds, t.kind with
  | some p, _ => p
  | none, k => k.floor

/-- 70(5)(c), 73(3.1)(h): the child's capital cost and the capital cost allowance deemed already allowed. -/
def childCapitalCost (t : Transfer) (cost : Cents) : Option (Cents × Cents) :=
  match t.kind with
  | .depreciable cc _ _ => if cost < cc then some (cc, cc - cost) else none
  | _ => none

/-- The parent's capital gain (zero for depreciable property, which recaptures instead). -/
def gain (t : Transfer) (proceeds : Option Cents) : Cents :=
  match proceeds, t.kind with
  | some p, .land a | some p, .farmShare a | some p, .farmPartnership a => p - a
  | _, _ => 0

/-! ## Results -/

theorem clamp_ge (x a b : Cents) : min a b ≤ clamp x a b := Nat.le_max_left _ _

theorem clamp_le (x a b : Cents) : clamp x a b ≤ max a b :=
  Nat.max_le.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) (Nat.le_max_left _ _), Nat.min_le_right _ _⟩

/-- Within the range, the amount stands. -/
theorem clamp_within (x a b : Cents) (h1 : min a b ≤ x) (h2 : x ≤ max a b) : clamp x a b = x := by
  unfold clamp
  rw [Nat.min_eq_left h2, Nat.max_eq_right h1]

theorem depreciableAmount_le (cc u t : Cents) : depreciableAmount cc u t ≤ cc := Nat.min_le_left _ _

/-- No election: land and family farm shares pass at cost, without gain. -/
theorem no_gain (t : Transfer) (a : Cents) (h : deathApplies t = true) (hk : t.kind = .land a ∨ t.kind = .farmShare a) :
    gain t (deathProceeds t none) = 0 := by
  rcases hk with hk | hk <;> simp [deathProceeds, h, hk, Kind.floor, gain]

/-- Not a child (a nephew, say): fair market value. -/
theorem not_child (t : Transfer) (d : Option Cents) (h : t.relation = .other) : deathProceeds t d = some t.value := by
  simp [deathProceeds, deathApplies, h, Relation.isChild]

/-- An elected gift of a family farm partnership interest: no disposition, the child keeping the parent's cost. -/
theorem partnership_gift (t : Transfer) (a : Cents) (h : lifetimeApplies t = true) (hk : t.kind = .farmPartnership a) :
    lifetimeProceeds t 0 true = none ∧ childCost t none = a := by
  simp [lifetimeProceeds, h, hk, childCost, Kind.floor]

def explain (t : Transfer) (designated : Option Cents) : Finding :=
  let p := deathProceeds t designated
  ⟨deathApplies t,
    [⟨if deathApplies t then "Farm or fishing property passing to a child: the rollover applies."
      else "Not a qualifying transfer to a child: fair market value.", "ITA 70(9), (9.2), (10)"⟩,
     ⟨match p with
      | some x => s!"Deemed proceeds {formatCents x}; the child's cost {formatCents (childCost t p)}."
      | none => s!"No disposition; the child takes the cost of {formatCents (childCost t p)}.", "ITA 70(9.01), (9.21)"⟩],
    t.qualifies.judgments⟩

end Canteen.ITA.FarmFishingRollover
