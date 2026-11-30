import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 20.1: borrowed money after the source of income is lost

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20.1.txt`):

**20.1(1)** Where borrowed money ceases to be used to earn income from a capital property (other than real or
immovable property or depreciable property), and the borrowed money so used immediately before exceeds the
total of (i) on a disposition for at least fair market value, the borrowed money used to acquire the
consideration, (ii) on a disposition for less, the borrowed money that would be used to acquire money equal to
the fair market value less the (iii) amount, (iii) on a disposition for consideration including a reduction of
the borrowed money, the reduction, and (iv) without a disposition, the borrowed money that would be used to
acquire money equal to the fair market value: the excess, while outstanding, is deemed still used to earn income
from the property.

**20.1(2)** Where a taxpayer ceases to carry on a business, and borrowed money therefore ceases to be used in it:
(a) on each later disposition of property last used in the business, the lesser of its value and the borrowed
money outstanding not already deemed used to acquire other property is deemed used to acquire it; (b) otherwise
it is no longer used for the business's property; (c) the rest, while outstanding, is deemed used to earn income
from the business; (d) the business's fiscal periods then follow the taxation years. **(3)** (a) Using the
property in another business or for another purpose is a disposition; (b) property used partly in the business
is disposed of when the business ceases, at the business share of its value. **(4)** An amount payable for
property is borrowed money used to acquire it. **(6)** Refinancing borrowed money (2)(c) deems used keeps it under
(2)(a) to (c), not 20(3).

The amount of borrowed money traced to the consideration in (1)(b)(i) and (ii) is read as the lesser of the
borrowed money (less the (iii) reduction) and the consideration (or value) less the reduction. Dispositions in
(2)(a) are applied in the order given. The interest on the deemed amounts is then deductible under 20(1)(c)
(`InterestDeductibility`), apportioned by the share of the borrowing.
-/

namespace Canteen.ITA.LostSource

/-! ## 20.1(1): capital property -/

structure Property where
  /-- Capital property other than real or immovable property and depreciable property. -/
  eligible : Bool := true
  /-- The borrowed money used for it immediately before it ceased to be so used. -/
  borrowed : Cents
  /-- Its fair market value at that time. -/
  value : Cents
  /-- Disposed of at that time, for this consideration (including any reduction of the borrowed money). -/
  proceeds : Option Cents := none
  /-- (iii): the reduction of the borrowed money in the consideration. -/
  reduction : Cents := 0
  /-- The borrowed money still outstanding. -/
  outstanding : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (b)(i) to (iv): the borrowed money accounted for by the consideration or value. -/
def Property.accountedFor (p : Property) : Cents :=
  match p.proceeds with
  | some x => min (p.borrowed - p.reduction) (max x p.value - p.reduction) + p.reduction
  | none => min p.borrowed p.value

/-- 20.1(1): the borrowed money deemed still used to earn income from the property. -/
def Property.continuing (p : Property) : Cents :=
  if p.eligible then min (p.borrowed - p.accountedFor) p.outstanding else 0

/-! ## 20.1(2): a business that has ceased -/

structure Disposal where
  description : String
  value : Cents
  /-- (3)(b): the business share of its regular use, as a fraction (1/1 if used only in the business). -/
  useNum : Nat := 1
  useDen : Nat := 1
  deriving Repr, DecidableEq, Inhabited

def Disposal.businessValue (d : Disposal) : Cents := if d.useDen = 0 then 0 else d.value * d.useNum / d.useDen

/-- (2)(a): the borrowed money deemed used to acquire each property disposed of, in order. -/
def allocate : Cents → List Disposal → List Cents
  | _, [] => []
  | left, d :: ds => let a := min d.businessValue left; a :: allocate (left - a) ds

/-- (2)(c): the borrowed money still deemed used in the business after the dispositions. -/
def remaining (outstanding : Cents) (ds : List Disposal) : Cents := outstanding - (allocate outstanding ds).sum

/-- The deductible part of a year's interest on the borrowing: by the share deemed used to earn income. -/
def deductibleInterest (interest deemed outstanding : Cents) : Cents :=
  if outstanding = 0 then 0 else interest * min deemed outstanding / outstanding

def explain (p : Property) : Finding :=
  let c := formatCents
  ⟨p.continuing > 0, [
    ⟨s!"Of the {c p.borrowed} borrowed for the property, {c p.accountedFor} is accounted for by " ++
      (if p.proceeds.isSome then "the consideration on its disposition" else "its value") ++
      s!"; {c p.continuing} is deemed still used to earn income from it.", "ITA 20.1(1)"⟩], []⟩

/-! ## Truths -/

/-- Never more than was borrowed. -/
theorem continuing_le (p : Property) : p.continuing ≤ p.borrowed := by
  unfold Property.continuing; split
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)
  · exact Nat.zero_le _

/-- (iv): a property that has fallen in value but is kept: the lost value stays deductible. -/
theorem decline (p : Property) (h : p.proceeds = none) (he : p.eligible = true) (hv : p.value ≤ p.borrowed)
    (ho : p.borrowed ≤ p.outstanding) : p.continuing = p.borrowed - p.value := by
  simp only [Property.continuing, Property.accountedFor, h, he, ite_true, Nat.min_eq_right hv]
  exact Nat.min_eq_left (Nat.le_trans (Nat.sub_le _ _) ho)

/-- Real or depreciable property gets nothing under 20.1(1). -/
theorem ineligible (p : Property) (h : p.eligible = false) : p.continuing = 0 := by simp [Property.continuing, h]

private theorem add_le (a s l : Nat) (h1 : s ≤ l - a) (h2 : a ≤ l) : a + s ≤ l := by omega

private theorem allocate_le : ∀ (left : Cents) (ds : List Disposal), (allocate left ds).sum ≤ left
  | _, [] => Nat.zero_le _
  | left, d :: ds => by
    simp only [allocate, List.sum_cons]
    exact add_le _ _ _ (allocate_le (left - min d.businessValue left) ds) (Nat.min_le_right _ _)

/-- (2)(a): never more allocated than was outstanding. -/
theorem allocated_le (outstanding : Cents) (ds : List Disposal) : (allocate outstanding ds).sum ≤ outstanding := allocate_le _ _

/-- (2)(c): with nothing disposed of yet, all the borrowing is still deemed used in the business. -/
theorem nothing_disposed (outstanding : Cents) : remaining outstanding [] = outstanding := rfl

end Canteen.ITA.LostSource
