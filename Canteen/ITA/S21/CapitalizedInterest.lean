import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 21: electing to capitalize the cost of borrowed money

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-21.txt`):

**21(1)** A taxpayer that acquires depreciable property in a year may elect that the interest and financing expenses
(20(1)(c), (d), (e), (e.1)) on borrowed money used to acquire it, for the year and the 3 preceding years, not be deducted
but added to the property's capital cost, in whole or in part. **(2)** Likewise for borrowed money used for exploration,
development or acquiring resource property: the amount is deemed Canadian exploration, development or oil and gas
property expense (or foreign resource expense) of the year. **(3), (4)** In each later year it may elect again, but only
if it elected under (1) or (2) (or 18(3.1) applied) in an earlier year and, in every year in between, elected the whole
amount. **(5)** Reassessments are made to give effect to the elections.

One borrowing at a time: the costs of each year and the amount elected are given. Partial elections end the chain: a
later year can be capitalized only while every year since the first election was capitalized in full.
-/

namespace Canteen.ITA.CapitalizedInterest

inductive Kind where
  /-- 21(1), (3): added to the depreciable property's capital cost. -/
  | depreciable
  /-- 21(2), (4): deemed a resource expense of the year. -/
  | resource
  deriving Repr, DecidableEq, Inhabited

/-- A year's borrowing costs that would be deductible, and the amount the taxpayer elects to capitalize. -/
structure Year where
  cost : Cents
  elected : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Borrowing where
  kind : Kind
  /-- 21(1), (2): the 3 preceding years (oldest first) and the year of acquisition or expenditure. -/
  earlier : List Year := []
  first : Year
  /-- 21(3), (4): the later years, in order. -/
  later : List Year := []
  deriving Repr, DecidableEq, Inhabited

/-- The capitalized amount of a year. -/
def Year.capitalized (y : Year) : Cents := min y.elected y.cost

/-- 21(3), (4): the later years: an election counts while every year before it was capitalized in full. -/
def chain : Bool → List Year → List Cents
  | _, [] => []
  | ok, y :: ys => (if ok then y.capitalized else 0) :: chain (ok && decide (y.cost ≤ y.elected)) ys

/-- 21(1), (2): the earlier years counted (the last 3). -/
def Borrowing.counted (b : Borrowing) : List Year := b.earlier.drop (b.earlier.length - 3)

/-- The amounts capitalized: in the earlier years, the first year, and each later year. -/
def Borrowing.capitalizedEarlier (b : Borrowing) : Cents := (b.counted.map Year.capitalized).sum
def Borrowing.capitalizedLater (b : Borrowing) : List Cents := chain (decide (b.first.cost ≤ b.first.elected)) b.later

/-- The total added to the capital cost (or deemed a resource expense). -/
def Borrowing.capitalized (b : Borrowing) : Cents := b.capitalizedEarlier + b.first.capitalized + b.capitalizedLater.sum

/-- The total of the costs over the years considered. -/
def Borrowing.total (b : Borrowing) : Cents := (b.counted.map (·.cost)).sum + b.first.cost + (b.later.map (·.cost)).sum

/-- What remains deductible under 20(1)(c) to (e.1). -/
def Borrowing.deducted (b : Borrowing) : Cents := b.total - b.capitalized

def explain (b : Borrowing) : Finding :=
  let c := formatCents
  ⟨b.capitalized > 0, [⟨s!"Of {c b.total} of borrowing costs, {c b.capitalized} is capitalized" ++
    (if b.kind == .depreciable then " into the property's capital cost." else " as a resource expense."),
    if b.kind == .depreciable then "ITA 21(1), (3)" else "ITA 21(2), (4)"⟩], []⟩

/-! ## Truths -/

theorem chain_le : ∀ (ok : Bool) (ys : List Year), (chain ok ys).sum ≤ (ys.map (·.cost)).sum
  | _, [] => Nat.le_refl _
  | ok, y :: ys => by
    simp only [chain, List.sum_cons, List.map_cons]
    apply Nat.add_le_add _ (chain_le _ ys)
    split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _

/-- A partial election ends the chain: nothing later is capitalized. -/
theorem broken (ys : List Year) : (chain false ys).sum = 0 := by
  induction ys with
  | nil => rfl
  | cons y ys ih => simp [chain, ih]

/-- Never more capitalized than the costs. -/
theorem capitalized_le (b : Borrowing) : b.capitalized ≤ b.total := by
  unfold Borrowing.capitalized Borrowing.total Borrowing.capitalizedEarlier Borrowing.capitalizedLater
  have h1 : (b.counted.map Year.capitalized).sum ≤ (b.counted.map (·.cost)).sum := by
    induction b.counted with
    | nil => exact Nat.le_refl _
    | cons y ys ih =>
      simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add (Nat.min_le_right _ _) ih
  exact Nat.add_le_add (Nat.add_le_add h1 (Nat.min_le_right _ _)) (chain_le _ _)

/-- Capitalized and deducted add up to the costs. -/
theorem split (b : Borrowing) : b.capitalized + b.deducted = b.total := Nat.add_sub_cancel' (capitalized_le b)

end Canteen.ITA.CapitalizedInterest
