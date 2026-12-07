import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Winding-up: a parent formed after the subsidiary's loss year, resource pools, cash-method farm inventory, non-arm's
# length history, and amended foreign affiliate designations: 88(1.3), (1.5) to (1.9)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-1.3-1.5-1.9.txt`):

**88(1.3)** For 88(1)(e.3), (e.6), (e.7), (1.1), (1.2), 110.1, 111(1), (3) and Part IV, a parent formed after the end
of a subsidiary's expenditure, gift, foreign tax or loss year is deemed to have existed from immediately before the end
of the subsidiary's first such year, with fiscal periods ending on the day of the year its first one ended, and
controlled by those who controlled it when formed. **(1.5)** For the resource rules (59(3.3), 66 to 66.7, ITAR 29), the
parent is the same corporation as, and a continuation of, the subsidiary. **(1.6)** A cash-method farming subsidiary's
purchased inventory distributed to the parent has a cost amount of A × B ÷ C + D (A: the 28(1)(c) inventory inclusion
had its year ended then; B ÷ C: the share of purchased inventory distributed; D: an amount designated, no more than the
excess of the value over the first part); the subsidiary disposes of it in the course of its business, and a cash-method
parent is deemed to have paid that cost for it. **(1.7)** For the bump, a parent that did not deal at arm's length with
another person at any time before the winding-up (other than a corporation it acquired control of from an arm's length
person) is deemed never to have dealt with it at arm's length. **(1.8), (1.9)** A designation under 88(1)(d) on a
foreign affiliate share may be amended within 10 years after the filing-due date if reasonable efforts were made to
determine its tax-free surplus balance and the Minister considers it just and equitable; the amendment then replaces
the original from the start.

Dates, amounts and the facts are given.
-/

namespace Canteen.ITA.WindingUpRules

open Canteen Canteen.ITA.Reassessment

/-! ## A parent formed later, 88(1.3) -/

/-- (a): the start of the parent's deemed existence: immediately before the end of the subsidiary's first loss (or
expenditure, gift or foreign tax) year if the parent was formed after it. -/
def deemedStart (subsidiaryFirstYearEnd parentFormed : Date) : Date :=
  if subsidiaryFirstYearEnd.before parentFormed then subsidiaryFirstYearEnd.subDays 1 else parentFormed

/-- (b): the parent's deemed year-ends from that start to its formation, on the day of the year its first fiscal period
ended. -/
def deemedYearEnds (start formed firstYearEnd : Date) : List Date :=
  (List.range' start.year (formed.year + 1 - start.year)).filterMap fun y =>
    let d : Date := ⟨y, firstYearEnd.month, firstYearEnd.day⟩
    if !d.before start && d.before formed then some d else none

/-! ## Resource pools, 88(1.5) -/

/-- The parent continues the subsidiary for its resource pools. -/
def inheritedPools (subsidiaryPools : List Cents) : List Cents := subsidiaryPools

/-! ## Cash-method farm inventory, 88(1.6) -/

/-- (a): A × B ÷ C + D, with D capped at the value less A × B ÷ C. -/
def inventoryCost (inclusion distributedValue allPurchasedValue fmv designated : Cents) : Cents :=
  let base := if allPurchasedValue = 0 then 0 else inclusion * distributedValue / allPurchasedValue
  base + min designated (fmv - base)

/-! ## Non-arm's length history, 88(1.7) -/

/-- Whether the parent and another person are treated as dealing at arm's length for the bump. -/
def armsLengthForBump (everNonArmsLengthBefore acquiredFromArmsLength : Bool) (otherwise : Bool) : Bool :=
  if everNonArmsLengthBefore && !acquiredFromArmsLength then false else otherwise

/-! ## Amended designations, 88(1.8), (1.9) -/

def amendmentAllowed (filingDue amended : Date) (reasonableEfforts justAndEquitable : Bool) : Bool :=
  !(addYears filingDue 10).before amended && reasonableEfforts && justAndEquitable

/-- (1.9): the designation in effect: the amended one, from the original day, if allowed. -/
def designation (original amendedAmount : Cents) (allowed : Bool) : Cents := if allowed then amendedAmount else original

theorem cost_le_value (i d a f x : Cents) (h : i * d / a ≤ f) (ha : a ≠ 0) : inventoryCost i d a f x ≤ f := by
  unfold inventoryCost
  simp only [ha, ite_false]
  have : min x (f - i * d / a) ≤ f - i * d / a := Nat.min_le_right _ _
  have h2 : i * d / a + (f - i * d / a) = f := Nat.add_sub_cancel' h
  calc i * d / a + min x (f - i * d / a) ≤ i * d / a + (f - i * d / a) := Nat.add_le_add_left this _
    _ = f := h2

theorem no_history (a o : Bool) : armsLengthForBump false a o = o := by simp [armsLengthForBump]

def explain (fd am : Date) (re je : Bool) : Finding :=
  ⟨amendmentAllowed fd am re je,
    [⟨if amendmentAllowed fd am re je then "The foreign affiliate designation may be amended."
        else "The designation may not be amended.", "ITA 88(1.8), (1.9)"⟩], []⟩

end Canteen.ITA.WindingUpRules
