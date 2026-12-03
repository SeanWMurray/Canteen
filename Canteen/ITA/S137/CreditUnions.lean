import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 137: credit unions

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-137.txt`):

**137(2)** A credit union deducts its bonus interest payments and allocations in proportion to borrowing (**(6)**:
credited to members at the same rate within a class) made within the year or 12 months after, not deducted for the year
before. **(5)** A member includes an allocation in proportion to borrowing if it borrowed the money to earn business or
property income (it reduces the cost of borrowing). **(4.1), (4.2)** Payments on a member's unlisted shares (other than a
return of paid-up capital) are interest, not dividends, to both.

**137(3)** The additional deduction: A × B × C, A the small business deduction rate, B the lesser of taxable income and
4/3 of the *maximum cumulative reserve* (**(6)**: 5% of its debts to members, deposits included, and members' shares)
less the *preferred-rate amount* (**(4.3)**: the running total of the small business deductions grossed up by the rate),
less the small business deduction's base, and C 100% for days before March 21, 2013, then 80%, 60% (2014), 40% (2015),
20% (2016) and nothing after: phased out. **(4)** It is a section 125 deduction.

**137(5.1), (5.2)** A credit union may allocate to its member credit unions their share of its taxable dividends and the
non-taxable part of its capital gains, which it then loses (its 112 deduction reduced, the gains included) and they
receive as such. **(7)** A credit union is not a private corporation, except for the corporate rate and small business
deduction (123.1, 123.4, 125), investment tax credits (127, 127.1), reassessment periods (152), instalments (157) and the
small business corporation definition for allowable business investment losses.

Amounts are given. Rates are in basis points; amounts are rounded down to the cent.
-/

namespace Canteen.ITA.CreditUnions

/-- 137(2): the deduction for payments made in the year or the 12 months after, less those deducted for the year
before. -/
def paymentsDeduction (bonusInterest borrowingAllocations deductedLastYear : Cents) : Cents :=
  bonusInterest + borrowingAllocations - deductedLastYear

/-- 137(5): the member's inclusion of an allocation in proportion to borrowing. -/
def memberInclusion (allocation : Cents) (borrowedForIncome : Bool) : Cents := if borrowedForIncome then allocation else 0

/-- 137(4.1): a payment on a member's share is interest (not a dividend, (4.2)): unless it returns paid-up capital or the
share is listed, or the holder is not a member (or a member of a member credit union, for shares issued after March 28,
2012). -/
def interest (returnOfCapital listed member : Bool) : Bool := !returnOfCapital && !listed && member

/-- 137(6) "maximum cumulative reserve": 5% of its debts to members (deposits included) and members' shares. -/
def maximumCumulativeReserve (debtsToMembers memberShares : Cents) : Cents := 5 * (debtsToMembers + memberShares) / 100

/-- 137(4.3)(a): the preferred-rate amount: the previous one plus the small business deduction grossed up by its rate;
(b), (c): on an amalgamation or winding-up, the predecessors' are added. -/
def preferredRateAmount (previous smallBusinessDeduction : Cents) (rateBp : Nat) : Cents :=
  previous + smallBusinessDeduction * 10000 / rateBp

/-- 137(3) C: the phase-out percentage (basis points), by the year's days in each period. -/
def phaseOut (before2013 rest2013 in2014 in2015 in2016 after2016 : Nat) : Nat :=
  (10000 * before2013 + 8000 * rest2013 + 6000 * in2014 + 4000 * in2015 + 2000 * in2016) /
    (before2013 + rest2013 + in2014 + in2015 + in2016 + after2016)

/-- 137(3) B: D − E. -/
def base (taxableIncome reserve previousPra smallBusinessBase : Cents) : Cents :=
  min taxableIncome (4 * reserve / 3 - previousPra) - smallBusinessBase

/-- 137(3): the additional deduction. -/
def additionalDeduction (rateBp : Nat) (taxableIncome reserve previousPra smallBusinessBase : Cents) (cBp : Nat) : Cents :=
  rateBp * base taxableIncome reserve previousPra smallBusinessBase * cBp / 100000000

/-- 137(5.1), (5.2): an allocation to member credit unions of a share (basis points) of the payer's taxable dividends and
non-taxable gains: the payer's 112 deduction falls by the dividends allocated and its income rises by the gains
allocated, which the members receive. -/
def allocate (dividends nonTaxableGains : Cents) (shareBp : Nat) : Cents × Cents :=
  (dividends * shareBp / 10000, nonTaxableGains * shareBp / 10000)

/-- 137(7): the purposes for which a credit union is still a private corporation. -/
inductive Purpose where
  | generalRate
  | smallBusinessDeduction
  | investmentTaxCredit
  | reassessment
  | instalments
  | smallBusinessCorporation
  | other
  deriving Repr, DecidableEq, Inhabited

def privateFor (p : Purpose) : Bool := p != .other

def explain (rateBp : Nat) (ti reserve pra sbb : Cents) (c : Nat) : Finding :=
  let a := additionalDeduction rateBp ti reserve pra sbb c
  ⟨a > 0, [⟨s!"Credit union additional deduction: {formatCents a}.", "ITA 137(3), (4.3), (6)"⟩], []⟩

/-! ## Truths -/

/-- 137(3)(f): a year after 2016 has no additional deduction. -/
theorem phased_out (r : Nat) (ti res pra sbb : Cents) (d : Nat) :
    additionalDeduction r ti res pra sbb (phaseOut 0 0 0 0 0 d) = 0 := by
  simp [additionalDeduction, phaseOut]

/-- Never more than the full rate on the base. -/
theorem additional_le (r : Nat) (ti res pra sbb : Cents) (c : Nat) (hc : c ≤ 10000) :
    additionalDeduction r ti res pra sbb c ≤ r * base ti res pra sbb / 10000 := by
  unfold additionalDeduction
  have : r * base ti res pra sbb * c ≤ r * base ti res pra sbb * 10000 := Nat.mul_le_mul_left _ hc
  calc r * base ti res pra sbb * c / 100000000 ≤ r * base ti res pra sbb * 10000 / 100000000 := Nat.div_le_div_right this
    _ = r * base ti res pra sbb / 10000 := by
      rw [show (100000000 : Nat) = 10000 * 10000 from rfl, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ (by decide)]

/-- The phase-out percentage never exceeds 100%. -/
theorem phaseOut_le (a b c d e f : Nat) : phaseOut a b c d e f ≤ 10000 := by
  unfold phaseOut
  apply Nat.div_le_of_le_mul
  omega

/-- The preferred-rate amount never falls. -/
theorem pra_grows (p s : Cents) (r : Nat) : p ≤ preferredRateAmount p s r := Nat.le_add_right _ _

/-- A member who borrowed for personal use includes nothing. -/
theorem personal_loan (a : Cents) : memberInclusion a false = 0 := rfl

end Canteen.ITA.CreditUnions
