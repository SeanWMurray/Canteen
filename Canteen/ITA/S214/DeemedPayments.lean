import Canteen.Core.Date
import Canteen.ITA.S212.Withholding

/-!
# Section 214: amounts deemed paid to non-residents under Part XIII

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-214.txt`):

**214(1)** Part XIII tax is on the gross amount. **(2)** The part of a blended payment that 16(1)(b) would include is
deemed paid as what it is. **(3)** What Part I would include is deemed paid for Part XIII: (a) a shareholder benefit
under section 15 or 56(2), as a dividend from a corporation resident in Canada; (e) a mortgage investment corporation
dividend that 130.1(2) deems interest, as interest on a bond; (f) trust income that 104(13) would include, as income
from the trust paid on the earliest of the day paid, 90 days after the trust's year end, and (for an emigration year
end) immediately before the year end; and the registered-plan amounts as payments under those plans. **(3.1)** At the
time of the event giving rise to it.

**(6)** Interest that 20(14) would include in a non-resident transferor's income, on an obligation issued by a resident
of Canada (other than one described in (8)(a) or (b)) transferred to a resident (other than in a (7.1)(b) round trip),
is deemed interest paid by the transferee at the transfer. **(7)** The excess of the price at which a non-resident
transfers such an obligation (not an excluded obligation) to a resident over its issue price is deemed interest paid.
**(7.1)** Where a resident transferred an obligation to a non-resident who transferred it back, and (6) or (7) would
otherwise apply, the excess of the later price over the earlier is deemed interest. **(8)** *Excluded obligation*:
(a) fully exempt interest obligations, (b) prescribed public issue securities, (c) unindexed obligations issued for at
least 97% of principal whose yield is no more than 4/3 of the stipulated interest rate. **(9)** A non-resident transferee
carrying on business in Canada that may deduct the interest or principal is deemed resident for these rules.
**(10)** A non-resident who had acquired the obligation from a resident is liable under 227(6) only for the part of the
tax that the days since it last acquired the obligation from a resident are of the days since issue. **(14)** A
redemption or cancellation is an assignment. **(15)** Fees to a non-resident (a) for guaranteeing a resident's debt,
(b) for agreeing to lend or make money available, and (c) for agreeing to reschedule or restructure a resident's debt,
are deemed interest.

The yield under (8)(c) and the 20(14) amount are given. (3)(b) to (d), (f.1), (i), (k) and (l), (4) and (5) are not
modelled; the resulting payments go to `Withholding` for the Part XIII tax.
-/

namespace Canteen.ITA.DeemedPayments

open Canteen Canteen.ITA

/-- What Part I would include. -/
inductive Inclusion where
  /-- (3)(a): section 15 or 56(2). -/
  | shareholderBenefit
  /-- (3)(e): 130.1(2). -/
  | micDividend
  /-- (15)(a) to (c). -/
  | guaranteeFee
  | standbyFee
  | restructuringFee
  deriving Repr, DecidableEq, Inhabited

/-- The payment it is deemed to be. -/
def deemedKind : Inclusion → Withholding.Kind
  | .shareholderBenefit => .dividend
  | _ => .interest

def deemedPayment (i : Inclusion) (amount : Cents) (nonArmsLength participating : Bool := false)
    (treatyRate : Option Nat := none) : Withholding.Payment :=
  { description := reprStr i, kind := deemedKind i, amount, nonArmsLength, participating, treatyRate }

/-- (3)(f): the day trust income is deemed paid. -/
def trustPaymentDay (paid : Option Date) (yearEnd : Date) (emigration : Bool) : Date :=
  if emigration then yearEnd
  else
    let limit := yearEnd.addDays 90
    match paid with
    | some d => if d.before limit then d else limit
    | none => limit

structure Obligation where
  issuerResident : Bool
  issued : Date
  issuePrice : Cents
  principal : Cents
  indexed : Bool := false
  /-- (8)(a): fully exempt interest (or exempt under 212(1)(b)(iii) or (vii) for 2007). -/
  fullyExempt : Bool := false
  /-- (8)(b): a prescribed public issue security. -/
  publicIssue : Bool := false
  /-- (8)(c): the yield and the stipulated interest, as annual rates on the issue amount, in basis points. -/
  yieldBp : Nat
  couponBp : Nat
  deriving Repr

def Obligation.excluded8c (o : Obligation) : Bool :=
  !o.indexed && 100 * o.issuePrice ≥ 97 * o.principal && 3 * o.yieldBp ≤ 4 * o.couponBp

/-- (8): an excluded obligation. -/
def Obligation.excluded (o : Obligation) : Bool := o.fullyExempt || o.publicIssue || o.excluded8c

/-- A non-resident's assignment, transfer, redemption or cancellation (14) of an obligation. -/
structure Transfer where
  obligation : Obligation
  date : Date
  price : Cents
  /-- The transferee is resident in Canada, or deemed so by (9). -/
  toResident : Bool := true
  /-- The amount 20(14) would include in the transferor's income. -/
  accrued : Cents := 0
  /-- (7.1): the price at which a resident earlier transferred the obligation to this non-resident. -/
  roundTripFrom : Option Cents := none
  /-- (10): when the non-resident last acquired it from a resident of Canada. -/
  acquiredFromResident : Option Date := none
  deriving Repr

/-- (6), read without (6)(c). -/
def Transfer.six (t : Transfer) : Cents :=
  if t.toResident && t.obligation.issuerResident && !t.obligation.fullyExempt && !t.obligation.publicIssue then
    t.accrued else 0

/-- (7), read without (7)(c). -/
def Transfer.seven (t : Transfer) : Cents :=
  if t.toResident && t.obligation.issuerResident && !t.obligation.excluded then t.price - t.obligation.issuePrice else 0

/-- (6), (7) and (7.1): the interest deemed paid on the transfer. -/
def Transfer.deemedInterest (t : Transfer) : Cents :=
  match t.roundTripFrom with
  | some earlier => if t.six > 0 || t.seven > 0 then t.price - earlier else 0
  | none => t.six + t.seven

/-- (10): the part of the tax the transferor is liable for under 227(6). -/
def Transfer.liablePart (t : Transfer) (tax : Cents) : Cents :=
  match t.acquiredFromResident with
  | some d =>
    let total := t.date.toDays - t.obligation.issued.toDays
    if total = 0 then tax else tax * (t.date.toDays - d.toDays) / total
  | none => tax

/-! ## Results -/

theorem benefit_dividend (a : Cents) : (deemedPayment .shareholderBenefit a).kind = .dividend := rfl

theorem fees_interest (i : Inclusion) (h : i ≠ .shareholderBenefit) : deemedKind i = .interest := by
  cases i <;> simp_all [deemedKind]

theorem trust_day_le (paid : Option Date) (yearEnd : Date) (e : Bool) :
    (trustPaymentDay paid yearEnd e).toDays ≤ (yearEnd.addDays 90).toDays ∨ e = true := by
  unfold trustPaymentDay
  cases e
  · simp only [Bool.false_eq_true, ↓reduceIte, or_false]
    cases paid with
    | none => exact Nat.le_refl _
    | some d =>
      simp only
      split
      · rename_i h; simp [Date.before] at h; omega
      · exact Nat.le_refl _
  · exact Or.inr rfl

/-- An excluded obligation bears no (7) discount. -/
theorem excluded_no_discount (t : Transfer) (h : t.obligation.excluded = true) : t.seven = 0 := by
  simp [Transfer.seven, h]

/-- Issued at or above the transfer price: no (7) discount. -/
theorem no_gain (t : Transfer) (h : t.price ≤ t.obligation.issuePrice) : t.seven = 0 := by
  unfold Transfer.seven
  split
  · exact Nat.sub_eq_zero_of_le h
  · rfl

/-- A non-resident to non-resident transfer: nothing deemed. -/
theorem between_nonresidents (t : Transfer) (h : t.toResident = false) : t.deemedInterest = 0 := by
  unfold Transfer.deemedInterest Transfer.six Transfer.seven
  cases t.roundTripFrom <;> simp [h]

theorem liablePart_le (t : Transfer) (tax : Cents) (h : t.obligation.issued.toDays ≤ (t.acquiredFromResident.map (·.toDays)).getD 0) :
    t.liablePart tax ≤ tax := by
  unfold Transfer.liablePart
  cases hd : t.acquiredFromResident with
  | none => exact Nat.le_refl _
  | some d =>
    simp only [hd, Option.map_some, Option.getD_some] at h ⊢
    split
    · exact Nat.le_refl _
    · have : t.date.toDays - d.toDays ≤ t.date.toDays - t.obligation.issued.toDays := by omega
      apply Nat.div_le_of_le_mul
      rw [Nat.mul_comm (t.date.toDays - t.obligation.issued.toDays)]
      exact Nat.mul_le_mul_left tax this

def explain (t : Transfer) : Finding :=
  ⟨t.deemedInterest > 0,
    [⟨s!"Accrued interest deemed paid: {formatCents t.six}.", "ITA 214(6)"⟩,
     ⟨if t.obligation.excluded then "An excluded obligation: no discount deemed interest."
      else s!"Discount deemed interest: {formatCents t.seven}.", "ITA 214(7), (8)"⟩,
     ⟨s!"Interest deemed paid on the transfer: {formatCents t.deemedInterest}.", "ITA 214(6), (7), (7.1)"⟩], []⟩

end Canteen.ITA.DeemedPayments
