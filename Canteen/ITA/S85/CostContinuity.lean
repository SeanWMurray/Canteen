import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Continuity on rollovers and amalgamations: a transferor's depreciable cost, an employee's tools, an amalgamated
# corporation's loss add-back for the interest limit, and subject corporations as private: 85(5), (5.1), 87(2.12),
# 186(5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-85-5-5.1-87-2.12-186-5.txt`):

**85(5)** If 85(1) or (2) applied to a disposition of depreciable property whose capital cost to the transferor exceeds
its proceeds, then for sections 13 and 20 and the capital cost allowance regulations, the transferee's capital cost is
the transferor's, and the excess is deemed capital cost allowance it already claimed. **(5.1)** Likewise for property an
individual acquired as an employee's tools (8(1)(r) or (s)): the corporation's capital cost is the individual's original
cost ignoring 8(7), and its excess over the proceeds is deemed already claimed.

**87(2.12)** For paragraph (h) of B in "adjusted taxable income" in 18.2(1), on a non-capital loss deducted under
111(1)(a) that is reasonably a loss of a particular predecessor for its year, the new corporation continues that
predecessor, so the add-back I × J ÷ K is computed with that predecessor's loss year: I the loss deducted, J the lesser
of that year's non-capital loss and W − X − Y (its interest and financing expenses and other add-backs, less its
revenues and the like), K that year's non-capital loss.

**186(5)** A subject corporation is deemed a private corporation for 87(2)(aa) and section 129, but its non-eligible
refundable dividend tax on hand at the end of the year is computed without paragraph (a) of that definition (the Part I
refundable portion).

Costs, proceeds, the predecessor's figures and the parts of the dividend tax account are given; the add-back is rounded
down to the cent.
-/

namespace Canteen.ITA.CostContinuity

open Canteen

/-! ## Depreciable property, 85(5), (5.1) -/

structure Transfer where
  /-- The transferor's capital cost, or for an employee's tools (5.1), its original cost ignoring 8(7). -/
  transferorCost : Cents
  /-- The transferor's proceeds of disposition (the elected amount). -/
  proceeds : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (5)(a), (5.1)(a): the transferee's capital cost; without an excess, the proceeds (85(1)(a)). -/
def Transfer.capitalCost (t : Transfer) : Cents :=
  if t.proceeds < t.transferorCost then t.transferorCost else t.proceeds

/-- (5)(b), (5.1)(b): the excess, deemed capital cost allowance already claimed. -/
def Transfer.deemedAllowance (t : Transfer) : Cents := t.transferorCost - t.proceeds

/-- What the transferee can depreciate: its capital cost less what it is deemed to have claimed. -/
def Transfer.undepreciated (t : Transfer) : Cents := t.capitalCost - t.deemedAllowance

/-! ## The loss add-back for the interest limit, 87(2.12) -/

structure LossYear where
  /-- The non-capital loss for the loss year (K, and J(i)). -/
  nonCapitalLoss : Cents
  /-- W − X − Y for the loss year. -/
  interestComponent : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 18.2(1) "adjusted taxable income" B (h): I × J ÷ K. -/
def addBack (deducted : Cents) (y : LossYear) : Cents :=
  if y.nonCapitalLoss = 0 then 0 else deducted * min y.nonCapitalLoss y.interestComponent / y.nonCapitalLoss

/-- 87(2.12): the loss year is the predecessor's, where the loss deducted is reasonably that predecessor's. -/
def amalgamatedAddBack (deducted : Cents) (predecessorYear : LossYear) (ownYear : Option LossYear) (traceable : Bool) :
    Cents :=
  if traceable then addBack deducted predecessorYear else (ownYear.map (addBack deducted)).getD 0

/-! ## Subject corporations, 186(5) -/

inductive Purpose where
  | amalgamation87_2aa
  | dividendRefund129
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 186(5): a subject corporation is a private corporation for these purposes. -/
def deemedPrivate : Purpose → Bool
  | .other => false
  | _ => true

/-- 129(4) "non-eligible refundable dividend tax on hand" for a subject corporation: (a) left out. -/
def subjectNerdtoh (partIRefundable partIV others reductions : Cents) (subject : Bool) : Cents :=
  (if subject then 0 else partIRefundable) + partIV + others - reductions

theorem no_double (t : Transfer) (h : t.proceeds < t.transferorCost) : t.undepreciated = t.proceeds := by
  simp [Transfer.undepreciated, Transfer.capitalCost, Transfer.deemedAllowance, h]
  exact Nat.sub_sub_self (Nat.le_of_lt h)

theorem addBack_le (i : Cents) (y : LossYear) : addBack i y ≤ i := by
  unfold addBack
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul
      (by rw [Nat.mul_comm y.nonCapitalLoss i]; exact Nat.mul_le_mul_left i (Nat.min_le_left _ _))

theorem subject_le (a b o r : Cents) : subjectNerdtoh a b o r true ≤ subjectNerdtoh a b o r false := by
  unfold subjectNerdtoh
  exact Nat.sub_le_sub_right
    (Nat.add_le_add_right (Nat.add_le_add_right (Nat.zero_le a) _) _) _

def explain (t : Transfer) : Finding :=
  let c := formatCents
  ⟨decide (t.proceeds < t.transferorCost),
    [⟨s!"Capital cost {c t.capitalCost}; deemed allowance already claimed {c t.deemedAllowance}.",
      "ITA 85(5)"⟩], []⟩

end Canteen.ITA.CostContinuity
