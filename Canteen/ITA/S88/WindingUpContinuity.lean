import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 88(1)(e.1) to (f): what a parent inherits on the winding-up of a subsidiary

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-1-e.1-f.txt`):

**88(1)(e.1)** The subsidiary may claim, for its last year, the reserves it could have claimed had its assets not
gone to the parent, and nothing is included for them later. **(e.2)** Many of 87(2)'s continuity rules apply, the
parent in place of the new corporation (capital dividend account, refundable dividend tax on hand, reserves, the SR&ED
pool and the like). **(e.3)** The subsidiary's investment tax credits are the parent's, for its year in which the
subsidiary's year ended; after an acquisition of control of the subsidiary, those credits may be used only against tax on
income from the business that earned them (127(9.1)). **(e.6)** The subsidiary's unused charitable gifts are the parent's,
in the same years. **(e.7)** Its unused foreign tax credits are the parent's, for the parent's year in which they arose.
**(e.9)** For the qualifying corporation (127.1(2)) and balance-due day tests of associated corporations, the parent's
taxable income, business limit and qualifying income limit for the preceding year include the subsidiary's; and where
the two are associated, the subsidiary's are nil after the winding-up. **(f)** A depreciable property whose capital cost
to the subsidiary exceeds its 88(1)(a) proceeds keeps that capital cost for the parent, the excess deemed capital cost
allowance already claimed (so recapture is preserved).

The amounts are given.
-/

namespace Canteen.ITA.WindingUpContinuity

/-- 88(1)(f): a depreciable property's capital cost to the parent, and the capital cost allowance deemed claimed. -/
structure Depreciable where
  /-- The subsidiary's capital cost, and its proceeds under 88(1)(a) (its undepreciated cost share). -/
  subsidiaryCapitalCost : Cents
  proceeds : Cents
  deriving Repr, DecidableEq, Inhabited

def Depreciable.parentCapitalCost (d : Depreciable) : Cents :=
  if d.proceeds < d.subsidiaryCapitalCost then d.subsidiaryCapitalCost else d.proceeds

def Depreciable.deemedAllowance (d : Depreciable) : Cents := d.subsidiaryCapitalCost - d.proceeds

/-- What the parent's undepreciated capital cost takes up: the capital cost less the deemed allowance. -/
def Depreciable.parentUcc (d : Depreciable) : Cents := d.parentCapitalCost - d.deemedAllowance

/-- 88(1)(e.3), (e.6), (e.7): the subsidiary's unused amounts carried to the parent, by year. -/
structure Carryovers where
  investmentTaxCredits : List (Nat × Cents) := []
  gifts : List (Nat × Cents) := []
  foreignTaxCredits : List (Nat × Cents) := []
  deriving Repr, DecidableEq, Inhabited

/-- The parent's carryovers: its own plus the subsidiary's, each in the year the subsidiary's arose. -/
def merge (parent sub : List (Nat × Cents)) : List (Nat × Cents) := parent ++ sub

/-- 88(1)(e.3)(ii)(C), 127(9.1): after an acquisition of control, the subsidiary's credits are usable against the tax on
the business's income: the credits, up to the tax so attributable. -/
def usableCredits (credits taxOnSameBusiness : Cents) (controlAcquired : Bool) : Cents :=
  if controlAcquired then min credits taxOnSameBusiness else credits

/-- 88(1)(e.9): the parent's preceding-year amounts for association tests, with the subsidiary's added. -/
def combined (parent subsidiary : Cents) : Cents := parent + subsidiary

/-- 88(1)(e.9)(iii): the subsidiary's own amounts after the winding-up, if associated with the parent: nil. -/
def subsidiaryAfter (amount : Cents) (associated : Bool) : Cents := if associated then 0 else amount

def explain (d : Depreciable) : Finding :=
  let c := formatCents
  ⟨d.deemedAllowance > 0, [⟨s!"The parent's capital cost is {c d.parentCapitalCost}, {c d.deemedAllowance} deemed already claimed: " ++
    s!"recapture is preserved.", "ITA 88(1)(f)"⟩], []⟩

/-! ## Truths -/

/-- 88(1)(f): the parent's undepreciated capital cost is the subsidiary's proceeds. -/
theorem ucc_is_proceeds (d : Depreciable) : d.parentUcc = d.proceeds := by
  unfold Depreciable.parentUcc Depreciable.parentCapitalCost Depreciable.deemedAllowance
  split
  · rename_i h; exact Nat.sub_sub_self (Nat.le_of_lt h)
  · rename_i h
    rw [Nat.sub_eq_zero_of_le (Nat.not_lt.mp h), Nat.sub_zero]

/-- 88(1)(f): the parent's capital cost is never below the subsidiary's. -/
theorem keeps_cost (d : Depreciable) : d.subsidiaryCapitalCost ≤ d.parentCapitalCost := by
  unfold Depreciable.parentCapitalCost; split
  · exact Nat.le_refl _
  · exact Nat.not_lt.mp (by assumption)

/-- 127(9.1): after an acquisition of control, never more credit than tax on the same business. -/
theorem credits_le (c t : Cents) : usableCredits c t true ≤ t := Nat.min_le_right _ _

end Canteen.ITA.WindingUpContinuity
