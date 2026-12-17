import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 135: patronage dividends

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-135.txt`):

**135(1)** A business (typically a co-operative) deducts the payments it makes, under allocations in proportion to
patronage, within the year or 12 months after, to its customers of the year (or to customers of an earlier year whose
deduction was not then allowed). **(2)** If it has not allocated to all its customers at the same rate (allowing for
different goods), the deduction is limited to its income from business with members plus its allocations to non-member
customers; **(2.1)** a member payment so disallowed may be deducted later, up to the later year's member income in excess
of that year's member deductions. **(3)** It withholds 15% of each payment to a taxable Canadian resident beyond the first
$100 paid to that person in the calendar year. **(5)** The prospect of allocations must have been held out (by its
statute, by-laws or contract throughout the year, or by advertisement before it). **(7)** The recipient includes the
payment (when it receives a share or certificate, not when it is redeemed), unless it relates to consumer goods or
services.

Amounts are given. Withholding is rounded down to the cent.

Whether a cooperative corporation is a private corporation (136) is in `SpecialCorporations`.
-/

namespace Canteen.ITA.PatronageDividends

structure Payment where
  amount : Cents
  toMember : Bool
  /-- Made within the year or the 12 months after it. -/
  inTime : Bool := true
  deriving Repr, DecidableEq, Inhabited

structure Year where
  payments : List Payment
  /-- (1)(b): payments in the period to customers of earlier years whose deduction was not then allowed. -/
  earlierDisallowed : Cents := 0
  /-- (2): allocations at the same rate to all customers of the year. -/
  uniformRate : Bool := true
  /-- (2)(b)(i): income attributable to business done with members. -/
  memberIncome : Cents
  /-- (5): the prospect of allocations was held out. -/
  heldOut : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Year.paid (y : Year) : Cents := ((y.payments.filter (·.inTime)).map (·.amount)).sum + y.earlierDisallowed
def Year.memberPaid (y : Year) : Cents := ((y.payments.filter fun p => p.inTime && p.toMember).map (·.amount)).sum
def Year.nonMemberPaid (y : Year) : Cents := ((y.payments.filter fun p => p.inTime && !p.toMember).map (·.amount)).sum

/-- 135(1), (2): the deduction. -/
def Year.deduction (y : Year) : Cents :=
  if !y.heldOut then 0 else if y.uniformRate then y.paid else min y.paid (y.memberIncome + y.nonMemberPaid)

/-- (2.1): the member payments disallowed by (2), carried forward (nothing if the prospect was not held out, since then
(1) itself does not apply). -/
def Year.undeducted (y : Year) : Cents := if y.heldOut then y.paid - y.deduction else 0

/-- (2.1): the deduction in a later year: the lesser of the undeducted amount left and the later year's member income in
excess of its member deductions under (1). -/
def carryforward (undeductedLeft laterMemberIncome laterMemberDeduction : Cents) : Cents :=
  min undeductedLeft (laterMemberIncome - laterMemberDeduction)

/-- (3): the withholding on a payment, given what was already paid to the person in the calendar year. -/
def withholding (payment paidBefore : Cents) (exempt : Bool := false) : Cents :=
  if exempt then 0 else 15 * min payment (payment + paidBefore - 10000) / 100

/-- (7): the recipient's inclusion. -/
def inclusion (payment : Cents) (consumerGoods : Bool) : Cents := if consumerGoods then 0 else payment

def explain (y : Year) : Finding :=
  let c := formatCents
  ⟨y.deduction > 0, [⟨s!"Patronage payments of {c y.paid}: {c y.deduction} deductible.", "ITA 135(1), (2)"⟩], []⟩

/-! ## Truths -/

/-- Never more than paid. -/
theorem deduction_le (y : Year) : y.deduction ≤ y.paid := by
  unfold Year.deduction; split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_left _ _

/-- (3): never more than 15% of the payment. -/
theorem withholding_le (p b : Cents) (e : Bool) : withholding p b e ≤ 15 * p / 100 := by
  unfold withholding; split
  · exact Nat.zero_le _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_left _ _))

/-- (3): the first $100 paid to a person in a year is not withheld on. -/
theorem first_hundred (p : Cents) (h : p ≤ 10000) : withholding p 0 = 0 := by
  have : p + 0 - 10000 = 0 := Nat.sub_eq_zero_of_le h
  unfold withholding; rw [this]; simp

/-- (2.1): never more than what was left undeducted. -/
theorem carry_le (u i d : Cents) : carryforward u i d ≤ u := Nat.min_le_left _ _

end Canteen.ITA.PatronageDividends
