import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The RESP: payments out, accumulated income payments and excess contributions (146.1, Parts X.4 and X.5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.1-204.9-204.94.txt`):

**146.1(5), (6)** A trust governed by an RESP pays no Part I tax except on income and gains (counted in full) from
property that is not a qualified investment, and no subscriber is taxed on the trust's income.

**146.1(7)** The educational assistance payments paid to or for an individual in the year are income, less the excluded
amounts. **146.1(7.1)** An accumulated income payment received by a taxpayer is income, less the excluded amounts (and
except one transferred to an RDSP under (1.2)); so is any other amount received for a subscriber's interest, other than an
excluded amount. **146.1(7.2)** The excluded amounts are, for (7) and (7.1)(a), amounts on which the subscriber paid
207.05 tax not waived, cancelled, refunded or already used; and, for (7.1)(b), amounts received under the plan, refunds
of payments, and amounts received on a division of property on the breakdown of a marriage or common-law partnership.

**204.94(2)** Tax of (A + B − C) × D on accumulated income payments included in income: A those under a plan of which the
person (or a former spouse or common-law partner) is a subscriber, B the others, C the lesser of (a) A and the person's
146(5) and (5.1) RRSP deductions for the year, and (b) $50,000 less the C amounts of earlier years; D 12% if a similar
Quebec tax is payable, otherwise 20%.

**204.9(1) "RESP lifetime limit"**: $31,500 for 1990 to 1995, $42,000 for 1996 to 2006 and $50,000 after. **"excess
amount"** for a year after 2006, at any time, for a beneficiary: the year's contributions to that time, by all
subscribers, over the lifetime limit less all contributions of earlier years. **"subscriber's share of the excess
amount"**: (A / B) × C, A the subscriber's contributions in the year to that time, B everyone's, C the excess amount.
**204.91(1)** Each month a subscriber pays 1% of the gross cumulative excess at the end of the month (the subscriber's
shares, for all beneficiaries) less the portion withdrawn before then.

The kind of each payment, the 207.05 amounts, the RRSP deductions, the Quebec tax and the withdrawals are given. The
registration conditions (146.1(1.1) to (4.1), (12) to (15)), years before 2007, the replacement-beneficiary and
pre-1990 agreement rules of 204.9(2) to (5), and the waivers are not encoded.
-/

namespace Canteen.ITA.EducationSavings

open Canteen

/-- A payment out of an RESP. -/
inductive Payment where
  /-- An educational assistance payment to or for the student. -/
  | educationalAssistance (amount : Cents)
  /-- An accumulated income payment to a subscriber (or a former spouse of one), or to someone else; `toRdsp` when
  transferred to an RDSP under 146.1(1.2). -/
  | accumulatedIncome (amount : Cents) (toSubscriber : Bool) (toRdsp : Bool := false)
  /-- A refund of payments (contributions) to a subscriber. -/
  | refundOfPayments (amount : Cents)
  /-- Another amount for a subscriber's interest; `excluded` when received under the plan or on a marriage breakdown. -/
  | subscriberInterest (amount : Cents) (excluded : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- A recipient's year. -/
structure Recipient where
  payments : List Payment
  /-- 207.05 tax amounts available as excluded amounts (146.1(7.2)(a)). -/
  excludedAmounts : Cents := 0
  /-- RRSP deductions under 146(5) and (5.1) for the year. -/
  rrspDeduction : Cents := 0
  /-- C amounts of earlier years under 204.94(2). -/
  priorOffsets : Cents := 0
  /-- A tax similar to Part X.5 is payable under Quebec law. -/
  quebec : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Payment.eap : Payment → Cents
  | .educationalAssistance a => a
  | _ => 0

/-- Accumulated income payments to a subscriber (A) or to others (B), other than RDSP transfers. -/
def Payment.aip (toSub : Bool) : Payment → Cents
  | .accumulatedIncome a s r => if s == toSub && !r then a else 0
  | _ => 0

def Payment.otherIncluded : Payment → Cents
  | .subscriberInterest a e => if e then 0 else a
  | _ => 0

def Recipient.eaps (r : Recipient) : Cents := (r.payments.map Payment.eap).sum
def Recipient.aipA (r : Recipient) : Cents := (r.payments.map (Payment.aip true)).sum
def Recipient.aipB (r : Recipient) : Cents := (r.payments.map (Payment.aip false)).sum

/-- 146.1(7) and (7.1): the income inclusion. The excluded amounts reduce educational assistance payments first, then
accumulated income payments. -/
def inclusion (r : Recipient) : Cents :=
  let eapIn := r.eaps - r.excludedAmounts
  let left := r.excludedAmounts - r.eaps
  eapIn + ((r.aipA + r.aipB) - left) + (r.payments.map Payment.otherIncluded).sum

/-- The accumulated income payments included in income: A and B net of excluded amounts left after (7). -/
def includedAips (r : Recipient) : Cents × Cents :=
  let left := r.excludedAmounts - r.eaps
  let a := r.aipA - left
  (a, r.aipB - (left - r.aipA))

/-- C of 204.94(2): the RRSP offset, up to $50,000 over the person's lifetime. -/
def offset (r : Recipient) : Cents := min (min (includedAips r).1 r.rrspDeduction) (5000000 - r.priorOffsets)

/-- D of 204.94(2), in percent. -/
def rate (r : Recipient) : Nat := if r.quebec then 12 else 20

/-- 204.94(2): the Part X.5 tax. -/
def partX5 (r : Recipient) : Cents :=
  let p := includedAips r
  (p.1 + p.2 - offset r) * rate r / 100

/-! ## Part X.4: excess contributions -/

/-- 204.9(1) "RESP lifetime limit". -/
def lifetimeLimit (year : Nat) : Cents :=
  if year < 1990 then 0 else if year ≤ 1995 then 3150000 else if year ≤ 2006 then 4200000 else 5000000

/-- 204.9(1) "excess amount" (after 2006): the year's contributions so far over the limit less earlier contributions. -/
def excessAmount (year : Nat) (earlier thisYear : Cents) : Cents := thisYear - (lifetimeLimit year - earlier)

/-- 204.9(1) "subscriber's share of the excess amount": (A / B) × C. -/
def share (mine everyone excess : Cents) : Cents := mine * excess / everyone

/-- 204.91(1): a month's tax, on the gross cumulative excess at its end less what has been withdrawn. -/
def monthTax (grossCumulativeExcess withdrawn : Cents) : Cents := (grossCumulativeExcess - withdrawn) / 100

/-! ## The trust (146.1(5)) -/

/-- An RESP trust's year: only income and gains from property that is not a qualified investment are taxable. -/
structure TrustYear where
  nonQualifiedIncome : Int := 0
  /-- Gains less losses on non-qualified property, counted in full. -/
  nonQualifiedGains : Int := 0
  otherIncome : Int := 0
  deriving Repr, DecidableEq, Inhabited

def TrustYear.taxable (t : TrustYear) : Int := t.nonQualifiedIncome + t.nonQualifiedGains

def explain (r : Recipient) : Finding :=
  let c := formatCents
  ⟨partX5 r = 0,
    [⟨s!"Included in income: {c (inclusion r)}.", "ITA 146.1(7), (7.1), (7.2)"⟩,
      ⟨s!"RRSP offset {c (offset r)}; Part X.5 tax at {rate r}%: {c (partX5 r)}.", "ITA 204.94(2)"⟩],
    ["the kind of each payment", "the 207.05 amounts", "the RRSP deductions", "the Quebec tax"]⟩

/-! ## Truths -/

/-- A refund of contributions is never income. -/
theorem refund_not_income (a : Cents) : inclusion { payments := [.refundOfPayments a] } = 0 := by
  simp [inclusion, Recipient.eaps, Recipient.aipA, Recipient.aipB, Payment.eap, Payment.aip, Payment.otherIncluded]

/-- Educational assistance payments carry no Part X.5 tax. -/
theorem eap_no_partX5 (a : Cents) : partX5 { payments := [.educationalAssistance a] } = 0 := by
  simp [partX5, includedAips, offset, Recipient.aipA, Recipient.aipB, Recipient.eaps, Payment.aip, Payment.eap]

/-- An accumulated income payment sent to an RDSP is neither income nor taxed. -/
theorem rdsp_transfer (a : Cents) (s : Bool) :
    inclusion { payments := [.accumulatedIncome a s true] } = 0 ∧
      partX5 { payments := [.accumulatedIncome a s true] } = 0 := by
  cases s <;> simp [inclusion, partX5, includedAips, offset, Recipient.aipA, Recipient.aipB, Recipient.eaps,
    Payment.aip, Payment.eap, Payment.otherIncluded]

/-- The RRSP offset never exceeds what remains of $50,000. -/
theorem offset_le (r : Recipient) : offset r ≤ 5000000 - r.priorOffsets := Nat.min_le_right _ _

/-- The offset never exceeds the RRSP deduction. -/
theorem offset_le_rrsp (r : Recipient) : offset r ≤ r.rrspDeduction :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)

/-- From 2007 the lifetime limit is $50,000. -/
theorem limit_after_2006 (y : Nat) (h : 2006 < y) : lifetimeLimit y = 5000000 := by
  unfold lifetimeLimit
  simp [show ¬ y < 1990 by omega, show ¬ y ≤ 1995 by omega, show ¬ y ≤ 2006 by omega]

/-- Contributions within the lifetime limit give no excess. -/
theorem within_limit (y : Nat) (earlier now : Cents) (h : earlier + now ≤ lifetimeLimit y) :
    excessAmount y earlier now = 0 :=
  Nat.sub_eq_zero_of_le (Nat.le_sub_of_add_le (Nat.add_comm earlier now ▸ h))

/-- A subscriber's share never exceeds the excess. -/
theorem share_le (mine everyone excess : Cents) (h : mine ≤ everyone) : share mine everyone excess ≤ excess :=
  Nat.div_le_of_le_mul (Nat.mul_le_mul_right excess h)

/-- Withdrawing the whole excess stops the monthly tax. -/
theorem withdrawn_no_tax (g w : Cents) (h : g ≤ w) : monthTax g w = 0 := by
  simp [monthTax, Nat.sub_eq_zero_of_le h]

/-- An RESP trust holding only qualified investments has nothing taxable. -/
theorem trust_exempt (o : Int) : ({ otherIncome := o } : TrustYear).taxable = 0 := by simp [TrustYear.taxable]

/-- `explain` concludes there is no Part X.5 tax exactly when there is none. -/
theorem explain_sound (r : Recipient) : (explain r).conclusion = decide (partX5 r = 0) := rfl

end Canteen.ITA.EducationSavings
