import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 88(1.11) and (1.12): interest capacity and adjusted taxable income carried up on a winding-up

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-1.11-1.12.txt`):

**88(1.11)** After a subsidiary is wound up under 88(1.1), for the parent's cumulative unused excess capacity for its
years beginning after the winding-up began, the subsidiary's absorbed, excess and transferred capacity for a year are
the parent's for the parent's year in which the subsidiary's year ended. **88(1.12)** Where 88(1.1)(c), (d) or (d.1)
makes part of the subsidiary's non-capital loss the parent's, and the parent deducts it, the subsidiary's W and X
amounts for its loss year (relating to the loss's source) are the parent's for the parent loss year in computing the
18.2(1) adjusted taxable income addition (h): I × J ÷ K, with J the lesser of the loss and W − X − Y.

Cumulative unused excess capacity counts a year's excess capacity less what was transferred or absorbed, for the year
and the three before it. Years are numbered; amounts are given and rounded down.
-/

namespace Canteen.ITA.WindUpInterestCapacity

open Canteen

/-- A year's capacity amounts, by the parent's year in which it falls. -/
structure Capacity where
  /-- The parent's year (for the subsidiary's, the parent year in which the subsidiary's year ended). -/
  parentYear : Nat
  excess : Cents
  absorbed : Cents := 0
  transferred : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Capacity.unused (c : Capacity) : Cents := c.excess - (c.absorbed + c.transferred)

/-- (1.11): the subsidiary's amounts join the parent's, by the parent year in which each subsidiary year ended. -/
def combined (parent subsidiary : List Capacity) : List Capacity := parent ++ subsidiary

/-- "cumulative unused excess capacity" for parent year `y`: the unused capacity of `y` and the three years before. -/
def cumulative (caps : List Capacity) (y : Nat) : Cents :=
  ((caps.filter fun c => decide (y ≤ c.parentYear + 3) && decide (c.parentYear ≤ y)).map (·.unused)).sum

/-- 18.2(1) adjusted taxable income (h): I × J ÷ K, J being the lesser of the loss and W − X − Y. -/
def additionH (deducted loss w x y : Cents) : Cents := if loss = 0 then 0 else deducted * min loss (w - x - y) / loss

/-- (1.12): the parent's (h) addition for a deduction of the subsidiary's loss uses the subsidiary's W and X for its loss
year (and the loss as it was the subsidiary's). -/
def parentAdditionH (deducted subLoss subW subX subY : Cents) : Cents := additionH deducted subLoss subW subX subY

theorem cumulative_mono (p s : List Capacity) (y : Nat) : cumulative p y ≤ cumulative (combined p s) y := by
  simp [cumulative, combined, List.filter_append]

theorem additionH_le (d l w x y : Cents) : additionH d l w x y ≤ d := by
  unfold additionH; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right d (Nat.min_le_left _ _))

def explain (parent subsidiary : List Capacity) (y : Nat) : Finding :=
  ⟨decide (0 < cumulative (combined parent subsidiary) y),
    [⟨s!"Cumulative unused excess capacity with the subsidiary's: {formatCents (cumulative (combined parent subsidiary) y)}.",
      "ITA 88(1.11); 18.2(1)"⟩], []⟩

end Canteen.ITA.WindUpInterestCapacity
