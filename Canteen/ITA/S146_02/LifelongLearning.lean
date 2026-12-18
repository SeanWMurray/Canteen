import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 146.02: the Lifelong Learning Plan

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.02-1-3-7.txt`):

**146.02(1) "eligible amount"**: an amount withdrawn from an RRSP on a prescribed request, naming the individual or a
spouse or common-law partner as the designated person (the same one throughout the participation period), who is a
full-time student in (or entitled to enrol in) a qualifying educational program, if (c) the year's eligible amounts are
no more than $10,000 and (d) the participation period's are no more than $20,000, among other conditions. **"repayment
period"**: it begins in the third calendar year of the participation period if the designated person was not a
qualifying student for at least three months in each of the second and third years; otherwise the fourth, if not in the
third and fourth; otherwise the fifth, if not in the fourth and fifth; and otherwise the sixth. **"LLP balance"**:
eligible amounts received, less repayments designated and amounts included in income.

**146.02(3)** An individual may designate, for a year, RRSP contributions of the year or the first 60 days after, up to
the LLP balance, as repayments. **146.02(4)** For each year of the repayment period the individual includes [(A − B − C)
/ (10 − D)] − E: A the eligible amounts, B the repayments designated for earlier years, C the earlier inclusions, D the
lesser of nine and the years since repayment began, E the year's designated repayment. **146.02(5)** On ceasing to be
resident, the eligible amounts less repayments made within 60 days after (and before filing) and earlier inclusions are
included. **146.02(6)** On death, the LLP balance less the year's designation is included, **(7)** unless the resident
surviving spouse or common-law partner jointly elects to take it over as an eligible amount.

The designated person's student status by year, the withdrawals and the designated repayments are given.
-/

namespace Canteen.ITA.LifelongLearning

open Canteen

/-- (c), (d): a withdrawal within $10,000 for the year and $20,000 for the participation period. -/
def withinLimits (yearSoFar periodSoFar amount : Cents) : Bool :=
  yearSoFar + amount ≤ 1000000 && periodSoFar + amount ≤ 2000000

/-- "repayment period": the calendar year of the participation period (3 to 6) in which repayment begins, from whether
the designated person was a qualifying student for at least three months in each of years 2 to 5. -/
def repaymentStart (student : Nat → Bool) : Nat :=
  if !student 2 && !student 3 then 3
  else if !student 3 && !student 4 then 4
  else if !student 4 && !student 5 then 5
  else 6

/-- 146.02(4) for one year: the inclusion from the balance (A − B − C), the years since repayment began (D) and the
designated repayment (E). -/
def required (balance : Cents) (yearsSince : Nat) : Cents := balance / (10 - min 9 yearsSince)

def inclusion (balance : Cents) (yearsSince : Nat) (designated : Cents) : Cents := required balance yearsSince - designated

/-- The inclusions year by year from the start of the repayment period, for the designated repayments. -/
def schedule : Cents → Nat → List Cents → List Cents
  | _, _, [] => []
  | balance, k, d :: ds =>
    let i := inclusion balance k d
    i :: schedule (balance - min balance d - i) (k + 1) ds

/-- 146.02(5): on emigration. -/
def onEmigration (balance repaidWithin60Days : Cents) : Cents := balance - repaidWithin60Days

/-- 146.02(6), (7): on death, unless the surviving spouse elects to take it over. -/
def onDeath (balance designated : Cents) (spouseElects : Bool) : Cents :=
  if spouseElects then 0 else balance - designated

def explain (balance : Cents) (yearsSince : Nat) (designated : Cents) : Finding :=
  let c := formatCents
  ⟨inclusion balance yearsSince designated = 0,
    [⟨s!"LLP balance {c balance}; required repayment {c (required balance yearsSince)}; designated {c designated}; " ++
        s!"included {c (inclusion balance yearsSince designated)}.", "ITA 146.02(3), (4)"⟩],
    ["the eligible amounts", "the designated repayments", "student status"]⟩

/-! ## Truths -/

/-- Repaying what is required: nothing included. -/
theorem repaid (b : Cents) (k : Nat) (d : Cents) (h : required b k ≤ d) : inclusion b k d = 0 := Nat.sub_eq_zero_of_le h

/-- In the tenth year of repayment (and after) the whole balance is required. -/
theorem last_year (b : Cents) (k : Nat) (h : 9 ≤ k) : required b k = b := by
  simp [required, Nat.min_eq_left h]

/-- In the first year a tenth is required. -/
theorem first_year (b : Cents) : required b 0 = b / 10 := rfl

/-- Repayment never begins later than the sixth year, nor earlier than the third. -/
theorem start_bounds (s : Nat → Bool) : 3 ≤ repaymentStart s ∧ repaymentStart s ≤ 6 := by
  unfold repaymentStart; split <;> (try split) <;> (try split) <;> omega

/-- A student in every year starts repaying in the sixth year. -/
theorem always_student : repaymentStart (fun _ => true) = 6 := rfl

/-- A spouse who takes over the balance leaves nothing in the deceased's income. -/
theorem spouse_takes_over (b d : Cents) : onDeath b d true = 0 := rfl

/-- `explain` concludes nothing is included exactly when nothing is. -/
theorem explain_sound (b : Cents) (k : Nat) (d : Cents) :
    (explain b k d).conclusion = decide (inclusion b k d = 0) := rfl

end Canteen.ITA.LifelongLearning
