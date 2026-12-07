import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Blended payments, deep-discount obligations of exempt, non-resident and government issuers, and indexed debt: 16

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-16.txt`):

**16(1)** An amount that is partly interest (or other income) and partly capital is split: the interest part is interest
on a debt obligation held by the recipient, and any other income part is included when received or due. **(4), (5)** Not
for annuity payments, nor where (2) or (3) applies. **(3)** An obligation (other than a 12(9) prescribed debt obligation)
issued after June 18, 1971 by a 149 exempt person, a non-resident not carrying on business in Canada or a government, at
a discount, whose yield on the issue price (the highest obtainable, with any right to demand early payment) exceeds 4/3
of its stated interest rate: the discount is income of the first resident, taxable owner holding it as capital property,
for the year acquired. (16(2), for obligations issued 1960 to 1971, is not encoded.)

**(6)** Holding an indexed debt obligation, the prescribed inflation adjustment (Regulation 7001) is interest received
(a positive adjustment) or interest paid on money borrowed to earn income (a negative one); for the debtor, the reverse;
and paying the adjustment is paying interest. **(7)** The holder's (6)(a) does not apply while the obligation is impaired
and a 20(1)(l)(ii) reserve is deductible.

Amounts, the reasonable split, the rates (basis points) and the prescribed adjustments are given.
-/

namespace Canteen.ITA.BlendedPayments

open Canteen

/-! ## Blended payments, 16(1), (4), (5) -/

structure Payment where
  amount : Cents
  /-- The parts reasonably regarded as interest and as other income (the rest is capital). -/
  interestPart : Cents
  otherIncomePart : Cents := 0
  annuity : Bool := false
  /-- 16(2) or (3) applies to the obligation. -/
  discountRule : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (1), (4), (5): the interest, other income and capital, when (1) applies. -/
def Payment.split (p : Payment) : Option (Cents × Cents × Cents) :=
  if p.annuity || p.discountRule then none
  else
    let i := min p.interestPart p.amount
    let o := min p.otherIncomePart (p.amount - i)
    some (i, o, p.amount - i - o)

/-! ## Deep-discount obligations, 16(3) -/

inductive Issuer where
  | exempt | nonResidentNoBusiness | government | other
  deriving Repr, DecidableEq, Inhabited

structure Obligation where
  issuer : Issuer
  prescribed12_9 : Bool := false
  principal : Cents
  issuePrice : Cents
  /-- The yield on the issue price and the stated interest rate, in basis points a year. -/
  yieldBp : Nat
  statedBp : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (3)(a), (b). -/
def Obligation.deepDiscount (o : Obligation) : Bool :=
  o.issuer != .other && !o.prescribed12_9 && decide (o.issuePrice < o.principal) && decide (4 * o.statedBp < 3 * o.yieldBp)

/-- (3)(c) to (e): the first owner who is resident, not a government or exempt, and holds it as capital property,
includes the discount in the year acquired. -/
def discountIncluded (o : Obligation) (firstSuchOwner : Bool) : Cents :=
  if o.deepDiscount && firstSuchOwner then o.principal - o.issuePrice else 0

/-! ## Indexed debt, 16(6), (7) -/

/-- (6): the holder's (or debtor's) deemed interest received and paid, from the prescribed adjustment (positive an
increase, negative a decrease). (7): the holder's while impaired with a 20(1)(l)(ii) reserve, nothing. -/
def indexedInterest (holder impairedWithReserve : Bool) (adjustment : Int) : Cents × Cents :=
  if holder then
    if impairedWithReserve then (0, 0) else (adjustment.toNat, (-adjustment).toNat)
  else ((-adjustment).toNat, adjustment.toNat)

private theorem nat_parts (a b n : Nat) (h1 : a ≤ n) (h2 : b ≤ n - a) : a + b + (n - a - b) = n := by omega

theorem split_total (p : Payment) (i o c : Cents) (h : p.split = some (i, o, c)) : i + o + c = p.amount := by
  unfold Payment.split at h
  split at h
  · exact absurd h (by simp)
  · simp only [Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨hi, ho, hc⟩ := h
    subst hi ho hc
    exact nat_parts _ _ _ (Nat.min_le_right _ _) (Nat.min_le_right _ _)

theorem market_rate_no_discount (o : Obligation) (h : 3 * o.yieldBp ≤ 4 * o.statedBp) : o.deepDiscount = false := by
  simp [Obligation.deepDiscount, Nat.not_lt.mpr h]

theorem impaired_nothing (a : Int) : indexedInterest true true a = (0, 0) := rfl

def explain (o : Obligation) : Finding :=
  ⟨o.deepDiscount,
    [⟨if o.deepDiscount then s!"The discount of {formatCents (o.principal - o.issuePrice)} is income of the first resident, taxable owner."
      else "The obligation is not a 16(3) deep-discount obligation.", "ITA 16(3)"⟩], []⟩

end Canteen.ITA.BlendedPayments
