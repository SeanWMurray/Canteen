import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Instalments reduced by refunds and credits, interest on instalments and tax, carrybacks, penalties, and corporate
# interest offset: 157(2) to (4), 161(4), (4.01), (6) to (11), 161.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-157-2-4-161-4-11-161.1.txt`):

**157(2)** SIFT trusts pay instalments like corporations. **(3), (3.1)** A corporation's monthly instalment is reduced
by 1/12 (quarterly, by 1/4) of its dividend refund (a mutual fund corporation's capital gains and dividend refunds, an
NRO's allowable refund) and of its refundable credits (film, SR&ED, clean technology, hydrogen and the like) for the
year. **(4)** The instalment bases are prescribed. **161(4), (4.01)** An individual's instalments for interest are the
least of those by current-year tax net of withholding, the prior year's base, and the Minister's notices (with the
quarterly second-year-base method). **(6)** Interest stops on tax postponed for blocked foreign income. **(6.1)** No
interest on tax increased by a foreign tax adjustment until 90 days after notification (or, for 126(4.2), before the
disposition). **(6.2)** Tax from a failed flow-through renunciation is deemed paid on the balance-due day and refunded
April 30. **(7)** Interest is computed on tax before carrybacks (losses, credits, gifts and the like of later years),
their effect being a payment 30 days after the latest of the end of the later year, its return's filing and the
amending request. **(8)** 116 payments are instalments on the first instalment day. **(10)** 127.2 and 127.3 credits
are paid at year-end. **(11)** Penalty interest runs from the return's due date (162, 163, 235), the balance-due day
(163.1), the day of liability (disclosure penalties), or the original assessment.

**161.1** A corporation may apply to reallocate an accumulated overpayment (with refund interest) against an
accumulated underpayment (with arrears interest) for periods after 1999, up to the lesser of them, effective no
earlier than when both began accruing (and January 1, 2000), within 90 days of the latest relevant notice, decision or
judgment; the amount is refunded and paid on that date, any part already refunded (with its interest) being repayable
with interest.

Amounts, days (as day numbers) and the facts are given.
-/

namespace Canteen.ITA.InstalmentInterest

open Canteen

/-! ## Corporate instalments, 157(3), (3.1) -/

/-- (3): a monthly instalment net of 1/12 of the refund and refundable credits for the year. -/
def monthly (instalment refund credits : Cents) : Cents := instalment - refund / 12 - credits / 12

/-- (3.1): a quarterly instalment (small CCPC) net of 1/4 of them. -/
def quarterly (instalment refund credits : Cents) : Cents := instalment - refund / 4 - credits / 4

/-! ## Individuals' instalments for interest, 161(4), (4.01) -/

/-- The least of the methods. -/
def leastMethod : List Cents → Cents
  | [] => 0
  | x :: xs => xs.foldl min x

/-! ## Interest relief, 161(6), (6.1), (7) -/

/-- (6): the days of interest on postponed tax for blocked foreign income: none during the postponement. -/
def interestDays (fromDay toDay postponedFrom postponedTo : Nat) : Nat :=
  (toDay - fromDay) - (min toDay postponedTo - max fromDay postponedFrom)

/-- (6.1): the first day interest runs on tax increased by a foreign tax adjustment: 90 days after notification. -/
def foreignAdjustmentStart (balanceDue notified : Nat) : Nat := max balanceDue (notified + 90)

/-- (7)(a): the tax on which interest is computed: before carrybacks from later years. -/
def taxForInterest (taxAfterCarrybacks carrybackReduction : Cents) : Cents := taxAfterCarrybacks + carrybackReduction

/-- (7)(b): the day the carryback's reduction is deemed paid: 30 days after the latest of the day after the later year,
its return's filing, the amended return or form, and the written request. -/
def carrybackPaidOn (afterLaterYear laterReturnFiled amendmentFiled requestMade : Nat) : Nat :=
  max (max afterLaterYear laterReturnFiled) (max amendmentFiled requestMade) + 30

/-! ## Penalty interest, 161(11) -/

inductive PenaltyKind where
  /-- 162, 163, 235: from the due date of the return. -/
  | returnPenalty
  /-- 163.1: from the balance-due day. -/
  | instalmentPenalty
  /-- 237.1(7.4), 237.3(8), 237.4(12), 237.5(5): from liability. -/
  | disclosurePenalty
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (11): the day penalty interest starts. -/
def penaltyInterestFrom (k : PenaltyKind) (returnDue balanceDue liable originalAssessment : Nat) : Nat :=
  match k with
  | .returnPenalty => returnDue
  | .instalmentPenalty => balanceDue
  | .disclosurePenalty => liable
  | .other => originalAssessment

/-! ## Corporate interest offset, 161.1 -/

structure Reallocation where
  overpayment : Cents
  underpayment : Cents
  requested : Cents
  /-- (3)(b): the effective date and the dates refund and arrears interest begin. -/
  effective : Nat
  refundInterestFrom : Nat
  arrearsInterestFrom : Nat
  /-- January 1, 2000, as a day number. -/
  jan2000 : Nat := 0
  /-- (3)(c): the application day and the latest notice, decision or judgment. -/
  applied : Nat
  latestNotice : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (3): the application is valid. -/
def Reallocation.valid (r : Reallocation) : Bool :=
  decide (r.requested ≤ min r.overpayment r.underpayment) &&
    decide (max (max r.refundInterestFrom r.arrearsInterestFrom) r.jan2000 ≤ r.effective) &&
    decide (r.applied ≤ r.latestNotice + 90)

/-- (4): the remaining overpayment and underpayment after a valid reallocation. -/
def Reallocation.after (r : Reallocation) : Cents × Cents :=
  if r.valid then (r.overpayment - r.requested, r.underpayment - r.requested) else (r.overpayment, r.underpayment)

/-- (5): a part already refunded, with its refund interest, is payable again from the day refunded. -/
def repayable (refundedPortion interestOnIt : Cents) : Cents := refundedPortion + interestOnIt

theorem monthly_le (i r c : Cents) : monthly i r c ≤ i := by
  unfold monthly; exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

theorem least_le_head (x : Cents) (xs : List Cents) : leastMethod (x :: xs) ≤ x := by
  unfold leastMethod
  induction xs generalizing x with
  | nil => exact Nat.le_refl _
  | cons y ys ih =>
    simp only [List.foldl_cons]
    exact Nat.le_trans (ih (min x y)) (Nat.min_le_left _ _)

theorem carryback_after (a b c d : Nat) : a + 30 ≤ carrybackPaidOn a b c d := by
  unfold carrybackPaidOn
  exact Nat.add_le_add_right (Nat.le_trans (Nat.le_max_left a b) (Nat.le_max_left _ _)) 30

def explain (r : Reallocation) : Finding :=
  ⟨r.valid,
    [⟨if r.valid then s!"{formatCents r.requested} of the overpayment is reallocated against the underpayment."
      else "The reallocation application is not valid.", "ITA 161.1(3), (4)"⟩], []⟩

end Canteen.ITA.InstalmentInterest
