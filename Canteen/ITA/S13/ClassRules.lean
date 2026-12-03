import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 1101(1), (1a), (5b.1), (5p), (5q) and 1102(14), (14.11), (14.12): which class a property joins

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1101-1-1102-14.txt`):

**1101(1)** Properties of the same class acquired to earn income from different businesses, or from a business and from
property, are in separate classes, one for each business; **(1a)** life and other insurance businesses are separate
businesses. **(5b.1)** An eligible non-residential building may, by election, be in a class of its own; **(5p), (5q)**
so may Class 8 computer software, photocopiers and electronic office equipment costing $1,000 or more, acquired in a year
(all of them together).

**1102(14)** Property acquired from a non-arm's length person (otherwise than because of a 251(5)(b) right), or in a
butterfly reorganization (55(3)(b)), stays in the class, or separate class, it was in for the transferor. **(14.11),
(14.12)** But Class 41 oil sands and mining property so acquired stays in Class 41 only up to the transferor's Class 41
undepreciated capital cost (and its reduction on the disposition); the rest goes into Class 41.1 or 41.2.

Each property's class under Schedule II, its source and the transfer facts are given.
-/

namespace Canteen.ITA.ClassRules

/-- The income a property is acquired to earn: a business (identified), or property. -/
inductive Source where
  | business (id : Nat)
  | property
  deriving Repr, DecidableEq, Inhabited

/-- How a property was acquired, for 1102(14). -/
inductive Acquisition where
  | armsLength
  /-- From a non-arm's length person (not only by a 251(5)(b) right), or in a 55(3)(b) reorganization, from the
  transferor's class (and separate class, if any). -/
  | rollover (transferorClass : String) (transferorSeparate : Option Nat)
  deriving Repr, DecidableEq, Inhabited

structure Property where
  /-- The Schedule II class it would otherwise be in. -/
  cls : String
  source : Source
  acquisition : Acquisition := .armsLength
  /-- 1101(5b.1), (5p), (5q): an elected separate class (an identifier for it). -/
  electedSeparate : Option Nat := none
  capitalCost : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The class a property is in: its Schedule II class, its source (1101(1)), and a separate class if elected. -/
structure ClassKey where
  cls : String
  source : Source
  separate : Option Nat
  deriving Repr, DecidableEq, Inhabited

/-- 1101(1), (5b.1), (5p); 1102(14): the property's class. -/
def Property.key (p : Property) : ClassKey :=
  match p.acquisition with
  | .armsLength => ⟨p.cls, p.source, p.electedSeparate⟩
  | .rollover c s => ⟨c, p.source, s⟩

/-- The total capital cost of each class. -/
def pools (ps : List Property) : List (ClassKey × Cents) :=
  let keys := (ps.map (·.key)).eraseDups
  keys.map fun k => (k, ((ps.filter (·.key == k)).map (·.capitalCost)).sum)

/-- 1101(5p): the office equipment that may be elected into a separate class: Class 8, costing $1,000 or more. -/
def officeEquipmentEligible (cls : String) (capitalCost : Cents) (software : Bool) : Bool :=
  cls == "8" && decide (100000 ≤ capitalCost) && software

/-- 1102(14.11), (14.12): Class 41 property acquired on a rollover: the part (by capital cost) that stays in Class 41, and
the rest (Class 41.1 or 41.2). -/
def class41Split (capitalCost transferorUcc uccReduction : Cents) : Cents × Cents :=
  let kept := min capitalCost (min transferorUcc uccReduction)
  (kept, capitalCost - kept)

def explain (p : Property) : Finding :=
  ⟨true, [⟨s!"Class {p.key.cls}" ++ (match p.key.separate with | some _ => " (a separate class)" | none => "") ++ ".",
    "ITR 1101(1); 1102(14)"⟩], []⟩

/-! ## Truths -/

/-- 1101(1): properties used in different businesses are never in the same class. -/
theorem separate_businesses (p q : Property) (h : p.source ≠ q.source) : p.key ≠ q.key := by
  intro hk
  apply h
  have := congrArg ClassKey.source hk
  cases hp : p.acquisition <;> cases hq : q.acquisition <;> simp_all [Property.key]

/-- 1102(14): on a rollover, the transferor's class is kept, whatever Schedule II would say. -/
theorem rollover_keeps (p : Property) (c : String) (s : Option Nat) (h : p.acquisition = .rollover c s) :
    p.key.cls = c ∧ p.key.separate = s := by
  simp [Property.key, h]

/-- 1102(14.11), (14.12): the two parts add up to the capital cost. -/
theorem split_total (c u r : Cents) : (class41Split c u r).1 + (class41Split c u r).2 = c := by
  unfold class41Split; simp only
  exact Nat.add_sub_of_le (Nat.min_le_left _ _)

/-- Never more stays in Class 41 than the transferor's undepreciated capital cost. -/
theorem split_le (c u r : Cents) : (class41Split c u r).1 ≤ u :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

end Canteen.ITA.ClassRules
