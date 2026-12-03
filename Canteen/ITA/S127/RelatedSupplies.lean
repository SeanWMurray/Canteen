import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 127(11.5) to (11.8): SR&ED services and property bought from non-arm's length suppliers

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-11.5-11.8.txt`):

**127(11.6)** A qualified expenditure for a service or property bought from a non-arm's length supplier is the lesser of
what was paid and the supplier's *adjusted service cost* or *adjusted selling cost* (**(11.7)**): its own cost, less the
excess of what it paid its own non-arm's length suppliers over their adjusted costs, less bonuses and profit-based pay
in it, less assistance for it. **(11.8)** The supplier's cost excludes what would not be a qualified expenditure of the
recipient (or, down a chain, what the recipient would have had to exclude), 69(1)(c) does not apply, and a lease is a
service. **(11.5)** Capital costs are taken without 13(7.1), (7.4) and section 21, after (11.6); shared-use equipment's
expenditure is a quarter of its capital cost at the end of each period.

So markups within a related group are stripped out, through any number of related suppliers.
-/

namespace Canteen.ITA.RelatedSupplies

/-- A service or property supplied by a non-arm's length supplier, with the supplies it bought from its own non-arm's
length suppliers (what it paid for each). -/
inductive Supply where
  | mk (cost : Cents) (bonuses : Cents) (assistance : Cents) (notQualified : Cents) (inputs : List (Cents × Supply))

mutual
/-- 127(11.7): the adjusted service (or selling) cost. -/
def Supply.adjusted : Supply → Cents
  | .mk cost bonuses assistance notQualified inputs =>
    cost - excess inputs - bonuses - assistance - notQualified

/-- (11.7) B and C: what was paid to non-arm's length suppliers in excess of their adjusted costs. -/
def excess : List (Cents × Supply) → Cents
  | [] => 0
  | (paid, s) :: rest => (paid - s.adjusted) + excess rest
end

def Supply.cost : Supply → Cents
  | .mk cost _ _ _ _ => cost

/-- 127(11.6): the recipient's expenditure for a supply it paid `paid` for. -/
def expenditure (paid : Cents) (s : Supply) : Cents := min paid s.adjusted

/-- (11.5)(b): the expenditure for shared-use equipment, at the end of each period: a quarter of its capital cost. -/
def sharedUse (capitalCost : Cents) : Cents := capitalCost / 4

def explain (paid : Cents) (s : Supply) : Finding :=
  ⟨expenditure paid s < paid, [⟨s!"Paid {formatCents paid} to a related supplier; qualified expenditure " ++
    s!"{formatCents (expenditure paid s)}.", "ITA 127(11.6)-(11.8)"⟩], []⟩

/-! ## Truths -/

/-- Never more than the supplier's own cost. -/
theorem adjusted_le (s : Supply) : s.adjusted ≤ s.cost := by
  cases s with
  | mk c b a n i =>
    simp only [Supply.adjusted, Supply.cost]
    exact Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)))

/-- Never more than paid, nor the supplier's cost: a related supplier's markup never earns a credit. -/
theorem expenditure_le (p : Cents) (s : Supply) : expenditure p s ≤ p ∧ expenditure p s ≤ s.cost :=
  ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _) (adjusted_le s)⟩

/-- A supplier with no related inputs, bonuses, assistance or exclusions: its cost is what counts. -/
theorem plain_supplier (c : Cents) : (Supply.mk c 0 0 0 []).adjusted = c := by
  simp [Supply.adjusted, excess]

end Canteen.ITA.RelatedSupplies
