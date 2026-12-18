import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S146_3.RRIFPayments

/-!
# The RRSP on death, and withdrawing undeducted premiums (146(8.2), (8.8) to (8.92))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146-8.2-8.8-8.92.txt`):

**146(8.8)** On the annuitant's death, the annuitant is deemed to receive the fair market value of the plan's property,
less, for a matured plan, the part that becomes receivable by the surviving spouse or common-law partner. **(8.9)** From
that amount may be deducted up to A × [1 − (B + C − D) / (B + C)]: A the refunds of premiums (to a spouse, or a
financially dependent child or grandchild) and related tax-paid amounts, B the plan's value when the last refund is paid
(or the end of the year after death, if later), C the amounts paid out after death, and D the lesser of the value at
death and B + C. **(8.91)** After maturity, amounts the legal representative receives for the spouse may by joint election
be the spouse's. **(8.92)** If the annuitant dies before maturity, once all is paid out the annuitant may deduct A − B: A
the deemed amount, the post-death amounts included under (8) and the tax-paid amounts, B everything paid out after death.

**146(8.2)** A taxpayer who receives back premiums never deducted (not transferred in from an RPP, DPSP, PRPP or specified
pension plan), in the year paid, the year of the notice of assessment for that year, or the next year, and includes the
payment in income, may deduct it, unless the taxpayer did not reasonably expect the premiums to be deductible in that year
or the one before and paid them intending to withdraw them this way.

The (8.9) and (8.92) formulas are the same as 146.3(6.2) and (6.3) and are computed by `RRIFPayments`. The values, the
refunds of premiums, maturity, the spouse's portion and the (8.2) conditions are given.
-/

namespace Canteen.ITA.RRSPDeath

open Canteen

/-- The plan on the annuitant's death. -/
structure Death where
  fmvAtDeath : Cents
  /-- The plan had matured (an annuity was being paid). -/
  matured : Bool := false
  /-- After maturity: the part receivable by the surviving spouse or common-law partner. -/
  spousePortion : Cents := 0
  /-- A of (8.9): refunds of premiums and related tax-paid amounts. -/
  refunds : Cents := 0
  /-- B of (8.9). -/
  valueLater : Cents := 0
  /-- C of (8.9). -/
  paidOut : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 146(8.8): the amount deemed received immediately before death. -/
def deemed (d : Death) : Cents := d.fmvAtDeath - (if d.matured then d.spousePortion else 0)

/-- 146(8.9): the refund of premiums deduction, as for a RRIF under 146.3(6.2). -/
def refundDeduction (d : Death) : Cents :=
  RRIFPayments.designatedDeduction
    { fmvAtDeath := d.fmvAtDeath, designated := d.refunds, valueLater := d.valueLater, paidOut := d.paidOut }

/-- What stays in the final return. -/
def finalReturn (d : Death) : Cents := deemed d - refundDeduction d

/-- 146(8.92): the post-death loss deduction, only for an unmatured plan. -/
def postDeathLoss (d : Death) (includedAfter taxPaid paidAfter : Cents) : Cents :=
  if d.matured then 0 else RRIFPayments.postDeathLoss (deemed d) includedAfter taxPaid paidAfter

/-! ## Undeducted premiums -/

/-- A withdrawal of premiums never deducted, with the 146(8.2) conditions. -/
structure Withdrawal where
  amount : Cents
  /-- The undeducted premiums (other than transfers from an RPP, DPSP, PRPP or specified pension plan) it represents. -/
  undeducted : Cents
  /-- Received in the year paid, the year the notice of assessment for it was sent, or the next year. -/
  inTime : Bool := true
  /-- Included in income under 146(8). -/
  included : Bool := true
  /-- (e) and (f): no reasonable expectation of deducting them, and paid intending to withdraw them. -/
  abusive : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 146(8.2): the offsetting deduction. -/
def undeductedDeduction (w : Withdrawal) : Cents :=
  if w.inTime && w.included && !w.abusive then min w.amount w.undeducted else 0

def explain (d : Death) : Finding :=
  let c := formatCents
  ⟨finalReturn d = 0,
    [⟨s!"Deemed received on death: {c (deemed d)}.", "ITA 146(8.8)"⟩,
      ⟨s!"Refunds of premiums deducted: {c (refundDeduction d)}; left in the final return: {c (finalReturn d)}.",
        "ITA 146(8.9)"⟩],
    ["the plan's values", "the refunds of premiums", "maturity and the spouse's portion"]⟩

/-! ## Truths -/

/-- A plan refunded in full to the spouse, with no growth after death, leaves nothing in the final return. -/
theorem full_refund (v : Cents) (h : 0 < v) :
    finalReturn { fmvAtDeath := v, refunds := v, paidOut := v } = 0 := by
  simp only [finalReturn, deemed, refundDeduction]
  rw [RRIFPayments.no_growth _ (by simpa using h) (by simp)]
  simp

/-- The refund deduction never exceeds the refunds. -/
theorem refund_le (d : Death) : refundDeduction d ≤ d.refunds := RRIFPayments.designated_le _

/-- A matured plan passing wholly to the spouse is not deemed received. -/
theorem matured_to_spouse (v : Cents) : deemed { fmvAtDeath := v, matured := true, spousePortion := v } = 0 := by
  simp [deemed]

/-- A matured plan gets no (8.92) deduction. -/
theorem matured_no_loss (d : Death) (a b c : Cents) (h : d.matured = true) : postDeathLoss d a b c = 0 := by
  simp [postDeathLoss, h]

/-- The (8.2) deduction never exceeds the withdrawal or the undeducted premiums. -/
theorem undeducted_le (w : Withdrawal) : undeductedDeduction w ≤ w.amount ∧ undeductedDeduction w ≤ w.undeducted := by
  unfold undeductedDeduction; split
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- Over-contributing on purpose to withdraw tax-free gets no deduction. -/
theorem abusive_none (w : Withdrawal) (h : w.abusive = true) : undeductedDeduction w = 0 := by
  simp [undeductedDeduction, h]

/-- `explain` concludes nothing is left in the final return exactly when nothing is. -/
theorem explain_sound (d : Death) : (explain d).conclusion = decide (finalReturn d = 0) := rfl

end Canteen.ITA.RRSPDeath
