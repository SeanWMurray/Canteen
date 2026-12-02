import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 143.3 and 143.4: expenditures paid with options or shares, and contingent amounts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-143.3-143.4.txt`):

**143.3(2)** An expenditure does not include any part included because the taxpayer granted or issued an option (after
November 16, 2005). **(3)** A corporation's expenditure that includes an amount because it issued a share is reduced
by (a) the excess of the share's value over the consideration (the value of property or services received, or the cost
under 85, 85.1 or 138), or (b) if the share was issued on the exercise of an option, the excess of its value over the
exercise price. **(4)** Likewise for a non-corporate taxpayer issuing an interest in itself. **(5)** Not for agents'
commissions on issuing options, nor for the rollovers' costs (70(6), 73, 85, 85.1, 97(2), 107.4, 132.2, 138), nor where
69 gives a lower amount.

**143.4(1)** A *contingent amount* is an amount the taxpayer (or a non-arm's length person) has a right to reduce (one
reasonably expected to become exercisable). **(2)** An expenditure is the lesser of its amount otherwise and that amount
less the excess of the contingent amounts in the year over what was paid for the right to reduce (and limited-recourse
amounts already reducing it under 143.2(6)). **(3)** When a contingent amount is later paid for the purpose of earning
income, it is incurred then, with the expenditure's character. **(4), (5)** A right to reduce arising in a later year
gives an inclusion under 12(1)(x): the maximum reduction less what was paid for the right. **(6)** A right deferred to
avoid (2) is treated as had in the year of the expenditure.

The amounts are given; whether a right to reduce is reasonably expected to become exercisable, and (6)'s purpose, are
the caller's.
-/

namespace Canteen.ITA.ExpenditureLimits

/-! ## 143.3 -/

/-- An expenditure paid in part by issuing an option or a share. -/
structure Issued where
  /-- The expenditure otherwise. -/
  expenditure : Cents
  /-- (2): the part included because of an option granted. -/
  optionPart : Cents := 0
  /-- (3), (4): a share (or interest) issued: its value, and the consideration (property or services received, or the
  85, 85.1, 138 cost); or, if on an option's exercise, the exercise price. -/
  shareValue : Cents := 0
  consideration : Cents := 0
  onExercise : Bool := false
  exercisePrice : Cents := 0
  /-- (5)(a), (c), (d): an agent's commission, a rollover cost, or 69 giving less. -/
  excluded : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (3)(a), (b): the excess of the share's value over what was received for it. -/
def Issued.shareExcess (i : Issued) : Cents :=
  if i.onExercise then i.shareValue - i.exercisePrice else i.shareValue - i.consideration

/-- 143.3(2), (3): the expenditure. -/
def Issued.amount (i : Issued) : Cents :=
  if i.excluded then i.expenditure else (i.expenditure - i.optionPart) - i.shareExcess

/-! ## 143.4 -/

structure Contingent where
  expenditure : Cents
  /-- (2)(b)(i): contingent amounts in the year. -/
  contingent : Cents := 0
  /-- (2)(b)(ii): amounts paid for the right to reduce, and limited-recourse amounts already reducing it. -/
  paidForRight : Cents := 0
  limitedRecourse : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 143.4(2): the expenditure. -/
def Contingent.amount (c : Contingent) : Cents :=
  min c.expenditure (c.expenditure - (c.contingent - (c.paidForRight + c.limitedRecourse)))

/-- 143.4(3): the part of a contingent amount paid later for the purpose of earning income, incurred then. -/
def laterPayment (paid incomePurposeBp : Nat) : Cents := paid * min incomePurposeBp 10000 / 10000

/-- 143.4(4), (5): a later right to reduce: the inclusion under 12(1)(x). -/
def subsequent (maximumReduction paidForRight : Cents) : Cents := maximumReduction - paidForRight

def explain (c : Contingent) : Finding :=
  ⟨c.amount < c.expenditure, [⟨s!"Of {formatCents c.expenditure}, {formatCents c.contingent} may be reduced: the expenditure is " ++
    s!"{formatCents c.amount}.", "ITA 143.4(2)"⟩], []⟩

/-! ## Truths -/

/-- 143.3: never more than the expenditure otherwise. -/
theorem issued_le (i : Issued) : i.amount ≤ i.expenditure := by
  unfold Issued.amount; split
  · exact Nat.le_refl _
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- 143.3(3)(a): a share issued for services worth its value costs nothing extra: the expenditure stands. -/
theorem fair_share (i : Issued) (h : i.shareValue = i.consideration) (hx : i.onExercise = false) (ho : i.optionPart = 0) :
    i.amount = i.expenditure := by
  simp [Issued.amount, Issued.shareExcess, h, hx, ho]

/-- 143.4(2): never more than the expenditure otherwise. -/
theorem contingent_le (c : Contingent) : c.amount ≤ c.expenditure := Nat.min_le_left _ _

/-- 143.4(2): a right to reduce paid for in full does not reduce the expenditure. -/
theorem paid_for (c : Contingent) (h : c.contingent ≤ c.paidForRight) : c.amount = c.expenditure := by
  have : c.contingent - (c.paidForRight + c.limitedRecourse) = 0 :=
    Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_add_right _ _))
  simp [Contingent.amount, this]

end Canteen.ITA.ExpenditureLimits
