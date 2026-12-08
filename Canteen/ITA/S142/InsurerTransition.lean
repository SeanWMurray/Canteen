import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Insurers' 2023 transition of specified debt obligations to mark-to-market: the transition amount, its five-year
# reversal, successors, ceasing to be an insurer, and the transition-year disposition: 142.5(8.1), (8.2), 142.51

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-142.5-8.1-8.2-142.51.txt`):

**142.51(1)** The *transition year* is the first taxation year beginning after 2022, the *base year* the one before.
*Transition property* is a specified debt obligation held at the end of the base year that was not mark-to-market
property then (but would have been had it been carried at fair market value) and is in the transition year. The
*transition amount* is A − B: their fair market value less their cost amount at the end of the base year.

**(2), (3)** An insurer includes a negative transition amount, or deducts a positive one, in its transition year;
**(4), (5)** and reverses it over 1,825 days from the start of that year, A × B/1825 each year (B the year's days
before day 1,825). **(6), (7)** A parent on an 88(1) winding-up, or an amalgamated corporation, continues the
reversal; **(8), (9)** so does a related transferee of an insurance business under 138(11.5), (11.94) or 85(1). **(11),
(12)** An insurer that ceases to be one (or ceases to exist) reverses the rest at once; **(13), (13.1)** as if it ceased
when transition property stops being mark-to-market property.

**142.5(8.1), (8.2)** For a specified debt obligation deemed disposed of at the end of the transition year that was not
mark-to-market property in the base year: 20(21) does not apply, and (absent 12.4) the excess of its 20(1)(l) base-year
reserve and 20(1)(p) write-offs over its 12(1)(d) and (i) inclusions is income.

Values, days and amounts are given; the transition amount is signed.
-/

namespace Canteen.ITA.InsurerTransition

open Canteen

/-! ## The transition amount, 142.51(1) to (3) -/

structure Holding where
  value : Cents
  costAmount : Cents
  /-- A specified debt obligation not marked to market in the base year, but marked to market in the transition year. -/
  transition : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (1): A − B over the transition property. -/
def transitionAmount (hs : List Holding) : Int :=
  (hs.filter (·.transition)).foldl (fun a h => a + ((h.value : Int) - h.costAmount)) 0

/-- (2), (3): the transition year's inclusion (positive) or deduction (negative): the transition amount negated. -/
def transitionYearAdjustment (hs : List Holding) : Int := - transitionAmount hs

/-! ## The five-year reversal, 142.51(4), (5), (11) -/

/-- (4), (5): the year's reversal, A × B/1825, signed opposite to the transition-year adjustment. `daysBefore` is the
number of the year's days before day 1,825. -/
def reversal (adjustment : Int) (daysBefore : Nat) : Int := - (adjustment * (min daysBefore 1825 : Nat) / 1825)

/-- (11): on ceasing to be an insurer, the rest of the reversal at once. -/
def remaining (adjustment : Int) (reversedSoFar : Int) : Int := - adjustment - reversedSoFar

/-! ## Successors, 142.51(6) to (9), (13), (13.1) -/

inductive Successor where
  | windingUp
  | amalgamation
  /-- A related transferee under 138(11.5), (11.94), or 85(1) of all or substantially all of the business. -/
  | businessTransfer (qualifies : Bool)
  | none
  deriving Repr, DecidableEq, Inhabited

/-- Whether the successor (an insurer afterwards) continues the reversal. -/
def Successor.continues (s : Successor) (insurerAfter : Bool) : Bool :=
  insurerAfter && match s with
    | .windingUp | .amalgamation => true
    | .businessTransfer q => q
    | .none => false

/-- (13), (13.1): transition property ceasing to be mark-to-market property ends the reversal as if the insurer ceased. -/
def acceleratedByStatusChange (holdsTransition wasMtm isMtm : Bool) : Bool := holdsTransition && wasMtm && !isMtm

/-! ## The transition-year disposition, 142.5(8.1), (8.2) -/

/-- (8.2)(b): the income from the reserves and write-offs not recovered. -/
def reserveRecapture (reserves12_4Applies : Bool) (deducted20l20p included12d12i : Cents) : Cents :=
  if reserves12_4Applies then 0 else deducted20l20p - included12d12i

theorem full_reversal (a : Int) : reversal a 1825 = -a := by
  simp [reversal, Int.mul_ediv_cancel]

theorem no_days (a : Int) : reversal a 0 = 0 := by simp [reversal]

theorem none_stops (b : Bool) : Successor.none.continues b = false := by cases b <;> rfl

def explain (hs : List Holding) : Finding :=
  ⟨decide (transitionYearAdjustment hs ≠ 0),
    [⟨s!"Transition-year adjustment to income: {transitionYearAdjustment hs} cents.", "ITA 142.51(2), (3)"⟩], []⟩

end Canteen.ITA.InsurerTransition
