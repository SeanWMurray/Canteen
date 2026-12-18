import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S146.RRSP

/-!
# RRSP over-contributions: the cumulative excess amount and the Part X.1 tax (204.1, 204.2)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-204.1-204.2-1.1-1.2.txt`):

**204.1(2.1)** At the end of each month an individual has a cumulative excess amount in respect of RRSPs, the
individual pays tax of 1% of it. **(4)** The Minister may waive the tax for reasonable error with steps taken to remove
the excess.

**204.2(1.1)** The cumulative excess amount at any time in a year: undeducted RRSP premiums over A + B + R + C + D + E: A
the unused RRSP deduction room at the end of the preceding year, B the lesser of the RRSP dollar limit and 18% of the
preceding year's earned income, less the preceding year's pension adjustments and prescribed amounts, R the year's
pension adjustment reversal, C $2,000 if the individual turned 18 in a preceding year, D the group plan amount and E
the transitional amount (only for those 18 before 1995). **204.2(1.2)** Undeducted RRSP premiums: H + I − J, H last
year's undeducted premiums less what was deducted for last year (and PRPP employer contributions), I the year's premiums
to own and spousal plans so far (leaving out those deducted for last year, rollovers under 60(j) to (l) and transfers),
and J the RRSP, RRIF, PRPP and specified pension plan receipts included in income so far (and HBP and LLP inclusions),
less 60(l) deductions.

Unlike the deduction limit in `RRSP`, the net past service adjustment does not reduce what may be held. The waiver, the
group plan and transitional amounts (given, default nil) and the pre-1991 excess amount of 204.2(1) are not encoded
beyond that.
-/

namespace Canteen.ITA.RRSPExcess

open Canteen

/-- A premium counted in I, or a receipt counted in J (net of 60(l)). -/
inductive Event where
  | premium (amount : Cents)
  | withdrawal (amount : Cents)
  deriving Repr, DecidableEq, Inhabited

def Event.paidIn : Event → Cents
  | .premium a => a
  | .withdrawal _ => 0

def Event.takenOut : Event → Cents
  | .premium _ => 0
  | .withdrawal a => a

/-- A taxation year. -/
structure Year where
  /-- A, the dollar limit, earned income, pension adjustment and R, as for the deduction limit. -/
  facts : RRSP.Facts
  /-- Turned 18 in a preceding year: C is $2,000. -/
  adultBefore : Bool := true
  /-- D and E. -/
  groupAndTransitional : Cents := 0
  /-- H: last year's undeducted premiums, less what was deducted for last year. -/
  carriedIn : Cents := 0
  /-- In order, each with its month (1 to 12). -/
  events : List (Nat × Event) := []
  deriving Repr, DecidableEq, Inhabited

/-- C: the $2,000 cushion. -/
def Year.cushion (y : Year) : Cents := if y.adultBefore then 200000 else 0

/-- A + B + R + C + D + E. -/
def Year.allowance (y : Year) : Int :=
  y.facts.unusedRoom + RRSP.newRoom y.facts + y.facts.pensionAdjustmentReversal + y.cushion + y.groupAndTransitional

/-- 204.2(1.2): undeducted RRSP premiums at the end of month `m`. -/
def undeducted (y : Year) (m : Nat) : Cents :=
  let upTo := y.events.filter (·.1 ≤ m)
  y.carriedIn + (upTo.map (·.2.paidIn)).sum - (upTo.map (·.2.takenOut)).sum

/-- 204.2(1.1): the cumulative excess amount at the end of month `m`. -/
def cumulativeExcess (y : Year) (m : Nat) : Cents := ((undeducted y m : Int) - y.allowance).toNat

/-- The cumulative excess at the end of each month, January to December. -/
def monthlyExcess (y : Year) : List Cents := (List.range 12).map fun i => cumulativeExcess y (i + 1)

/-- 204.1(2.1): 1% of each month-end cumulative excess. -/
def tax (y : Year) : Cents := ((monthlyExcess y).map (· / 100)).sum

def explain (y : Year) : Finding :=
  ⟨tax y = 0,
    [⟨s!"Cumulative excess at the end of December: {formatCents (cumulativeExcess y 12)}.", "ITA 204.2(1.1), (1.2)"⟩,
      ⟨s!"Part X.1 tax for the year: {formatCents (tax y)}.", "ITA 204.1(2.1)"⟩],
    ["the RRSP deduction limit facts", "which premiums and receipts count", "the group plan and transitional amounts"]⟩

/-! ## Truths -/

/-- Undeducted premiums within A + B + R + C + D + E are no excess. -/
theorem within_allowance (y : Year) (m : Nat) (h : (undeducted y m : Int) ≤ y.allowance) : cumulativeExcess y m = 0 := by
  unfold cumulativeExcess; rw [Int.toNat_eq_zero]; omega

/-- The excess is the undeducted premiums over the allowance, or nil. -/
theorem excess_eq (y : Year) (m : Nat) : (cumulativeExcess y m : Int) = max ((undeducted y m : Int) - y.allowance) 0 :=
  Int.toNat_eq_max _

/-- Someone who was not yet 18 last year has no $2,000 cushion. -/
theorem minor_no_cushion (y : Year) (h : y.adultBefore = false) : y.cushion = 0 := by simp [Year.cushion, h]

/-- The net past service adjustment, which cuts the deduction limit, does not cut the allowance. -/
theorem pspa_ignored (y : Year) (p : Cents) :
    ({ y with facts := { y.facts with netPastServiceAdjustment := p } } : Year).allowance = y.allowance := rfl

/-- `explain` concludes there is no tax exactly when there is none. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (tax y = 0) := rfl

end Canteen.ITA.RRSPExcess
