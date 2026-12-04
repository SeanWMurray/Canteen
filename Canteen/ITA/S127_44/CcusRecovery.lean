import Canteen.Core.Date
import Canteen.Core.Answer
import Canteen.ITA.S127_44.CarbonCapture

/-!
# Part XII.7 recovery and reporting: 211.92(1), (5) to (16), 211.93

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-211.92-211.93.txt`):

**211.92(1)** The *actual eligible use percentage* for a period is the captured carbon supported for storage or use in
eligible use over all captured carbon supported. The *first project period* runs from the first day of commercial
operations to December 31 of the year of its fourth anniversary (fifth, if operations began after September); the
*second*, *third* and *fourth* are each the next five calendar years.

**(5)** The refurbishment credit is recovered as in (4): A − B − C, where the projected percentage exceeds the actual by
more than five points. **(6), (7)** On request, where the Minister is satisfied extraordinary circumstances outside
the taxpayer's control reduced the actual percentage, nothing is recovered if they affected all or substantially all
of the period, and otherwise the affected time is disregarded; **(8)** the same for time the project is inoperative.

**(9)** Disposing of or exporting property whose expenditure earned the development credit: before the total project
review period, the expenditure ceases to qualify; during it, A × B × C ÷ D − E is added to tax: the expenditure, the
specified percentage, the proceeds (arm's length) or fair market value, capped at the capital cost D, less (4) recovery
already paid for the property. **(10)** The same for refurbishment property. **(11)** A joint election on selling all
or substantially all of a project to another taxable Canadian corporation transfers the history and liabilities to
the purchaser instead. **(12)** A partnership is treated as a corporation that deducted its members' allocated credits;
**(13)** each member adds its share, **(14)** or a corporate member elects to take all of it; **(15)** members are
jointly liable for the rest, **(16)** a former member only up to the credits it received.

**211.93(1), (4)** A knowledge sharing taxpayer that fails to file a knowledge sharing report pays $2,000,000; **(5)** a
corporation (not exempt) that fails to publish its climate risk disclosure report pays the lesser of 4% of its CCUS
credits and $1,000,000. **(7)** Until the annual carbon reports are filed, the actual eligible use percentage is nil.

Quantities of carbon, segments of a period with their affected status, and amounts are given; the Minister's
satisfaction and "all or substantially all" are facts or judgment calls.
-/

namespace Canteen.ITA.CcusRecovery

open Canteen Canteen.ITA

/-- A part of a project period: carbon supported for eligible use and in all, and whether it is disregarded under
(7)(b) or (8)(b). -/
structure Segment where
  eligible : Nat
  total : Nat
  disregarded : Bool := false
  deriving Repr

/-- (1), (7)(b), (8)(b): the actual eligible use percentage, in basis points. -/
def actualBp (ss : List Segment) : Nat :=
  let kept := ss.filter (!·.disregarded)
  let t := (kept.map (·.total)).sum
  if t = 0 then 0 else (kept.map (·.eligible)).sum * 10000 / t

structure Period where
  segments : List Segment
  projectedBp : Nat
  /-- (7)(a), (8)(a): extraordinary circumstances (accepted by the Minister) or inoperation for all or substantially
  all of the period. -/
  wholePeriod : Answer := .fact false
  /-- 211.93(7): the carbon reports have been filed with each return. -/
  reportsFiled : Bool := true
  deriving Repr

def Period.actual (p : Period) : Nat := if p.reportsFiled then actualBp p.segments else 0

/-- (4), (5), (7), (8): the recovery for the period on these expenditures. -/
def Period.recovery (p : Period) (xs : List CarbonCapture.Expenditure) (earlier : Cents := 0) : Cents :=
  if p.wholePeriod.value then 0 else CarbonCapture.recovery p.projectedBp p.actual xs earlier

/-- (1): the last day of the first project period. -/
def firstPeriodEnd (start : Date) : Date := ⟨start.year + (if start.month < 10 then 4 else 5), 12, 31⟩

/-- The last days of the four project periods. -/
def periodEnds (start : Date) : List Date :=
  let e := firstPeriodEnd start
  [e, ⟨e.year + 5, 12, 31⟩, ⟨e.year + 10, 12, 31⟩, ⟨e.year + 15, 12, 31⟩]

/-- (9), (10): a disposition or export of project property. -/
structure Disposal where
  expenditure : Cents
  /-- B, in hundredths of a percent. -/
  rateBp : Nat
  proceeds : Cents
  value : Cents
  armsLength : Bool
  capitalCost : Cents
  /-- E: recovery already paid under (4) or (5) for the property. -/
  earlier : Cents := 0
  /-- (11): a joint election on selling the project. -/
  elected : Bool := false
  deriving Repr

def Disposal.c (d : Disposal) : Cents := min (if d.armsLength then d.proceeds else d.value) d.capitalCost

/-- A × B × C ÷ D − E. -/
def Disposal.tax (d : Disposal) : Cents :=
  if d.elected || d.capitalCost = 0 then 0 else d.expenditure * d.rateBp * d.c / (10000 * d.capitalCost) - d.earlier

/-- (13), (14), (16): a member's part of a partnership's tax. -/
def memberTax (partnershipTax share totalShares : Cents) (electsAll : Bool) (former : Bool) (creditsReceived : Cents) :
    Cents :=
  let s := if electsAll then partnershipTax else if totalShares = 0 then 0 else partnershipTax * share / totalShares
  if former then min s creditsReceived else s

/-- 211.93(4): the knowledge sharing penalty. -/
def knowledgePenalty (failed : Bool) : Cents := if failed then 200000000 else 0

/-- 211.93(5): the climate disclosure penalty. -/
def disclosurePenalty (failed exempt : Bool) (credits : Cents) : Cents :=
  if failed && !exempt then min (credits * 4 / 100) 100000000 else 0

/-! ## Results -/

private theorem sum_le : ∀ l : List Segment, (∀ s ∈ l, s.eligible ≤ s.total) →
    (l.map (·.eligible)).sum ≤ (l.map (·.total)).sum
  | [], _ => Nat.le_refl _
  | x :: xs, hl => by
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (hl x (List.mem_cons_self ..)) (sum_le xs fun s hs => hl s (List.mem_cons_of_mem _ hs))

theorem actualBp_le (ss : List Segment) (h : ∀ s ∈ ss, s.eligible ≤ s.total) : actualBp ss ≤ 10000 := by
  unfold actualBp
  simp only
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    have := Nat.mul_le_mul_right 10000
      (sum_le (ss.filter (!·.disregarded)) fun s hs => h s (List.mem_filter.mp hs).1)
    exact this

/-- No reports: actual use is nil, so a projection above 5% is recovered in full. -/
theorem no_reports (p : Period) (h : p.reportsFiled = false) : p.actual = 0 := by simp [Period.actual, h]

theorem whole_period (p : Period) (xs : List CarbonCapture.Expenditure) (e : Cents) (h : p.wholePeriod.value = true) :
    p.recovery xs e = 0 := by simp [Period.recovery, h]

theorem elected_none (d : Disposal) (h : d.elected = true) : d.tax = 0 := by simp [Disposal.tax, h]

theorem c_le (d : Disposal) : d.c ≤ d.capitalCost := Nat.min_le_right _ _

theorem disclosure_le (f e : Bool) (c : Cents) : disclosurePenalty f e c ≤ 100000000 := by
  unfold disclosurePenalty; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem former_capped (t s n : Cents) (a : Bool) (r : Cents) : memberTax t s n a true r ≤ r := by
  simp [memberTax, Nat.min_le_right]

def explain (p : Period) (xs : List CarbonCapture.Expenditure) : Finding :=
  ⟨p.recovery xs > 0,
    [⟨s!"Actual eligible use {p.actual / 100}% against {p.projectedBp / 100}% projected.", "ITA 211.92(1), (4)"⟩,
     ⟨s!"Recovery: {formatCents (p.recovery xs)}.", "ITA 211.92(4), (7), (8)"⟩], p.wholePeriod.judgments⟩

end Canteen.ITA.CcusRecovery
