import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The business limit of associated corporations: the Minister's allocation, and two years ending in one calendar
# year: 125(4), (5)(a)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125-4-5.txt`):

**125(4)** If any associated CCPC fails to file the 125(3) allocation agreement within 30 days after the Minister's
written notice that one is required, the Minister allocates amounts to one or more of them, totalling the least of the
business limits they would each have if none were associated (ignoring 125(5) and (5.1)).

**125(5)(a)** Where a CCPC has more than one taxation year ending in a calendar year and is associated in two or more of
them with another CCPC having a year ending in that calendar year, its business limit for each later such year in
which it is associated is the lesser of its 125(3) or (4) limit for the first such year and that for the later year
(subject to (5)(b), the short-year proration).

The agreement, the notice and the allocations are given.
-/

namespace Canteen.ITA.BusinessLimitAllocation

open Canteen

/-- 125(4): the total the Minister allocates, the least of the stand-alone business limits. -/
def allocationTotal : List Cents → Cents
  | [] => 0
  | l :: ls => ls.foldl min l

/-- 125(4): whether the Minister must allocate. -/
def ministerAllocates (agreementFiled : Bool) (daysSinceNotice : Nat) : Bool := !agreementFiled && 30 < daysSinceNotice

/-- 125(4): an allocation is valid if it sums to the total. -/
def validAllocation (standAlone allocated : List Cents) : Bool := allocated.sum == allocationTotal standAlone

/-- 125(5)(a): a later year's limit, given the first such year's. -/
def laterYearLimit (firstYearLimit thisYearLimit : Cents) (associatedBoth : Bool) : Cents :=
  if associatedBoth then min firstYearLimit thisYearLimit else thisYearLimit

theorem total_le_head (l : Cents) (ls : List Cents) : allocationTotal (l :: ls) ≤ l := by
  unfold allocationTotal
  induction ls generalizing l with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.le_trans (ih (min l x)) (Nat.min_le_left _ _)

theorem later_le (f t : Cents) (a : Bool) : laterYearLimit f t a ≤ t := by
  unfold laterYearLimit
  split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

def explain (standAlone : List Cents) : Finding :=
  ⟨true, [⟨s!"The Minister allocates {formatCents (allocationTotal standAlone)} among the associated corporations.",
    "ITA 125(4)"⟩], []⟩

end Canteen.ITA.BusinessLimitAllocation
