import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 139.1: demutualization of insurance corporations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-139.1.txt`):

**139.1(1)** A "conversion benefit" is one received on the demutualization of an insurer because of an interest in a
policy. A "taxable conversion benefit" is one other than a share of the insurer or of a holding corporation, or an
ownership right in a mutual holding corporation. A "specified insurance benefit" is a taxable conversion benefit that is
an enhancement of policy benefits, a new policy, an undertaking to pay a policy dividend, or a premium reduction.

**139.1(3)(b)** A premium reduction is a benefit equal to the present value, at the demutualization, of the premiums
saved.

**139.1(4)** (a) Gains and losses on the ownership rights are nil; (d) the cost of shares received for them is nil;
(f) a taxable conversion benefit is a dividend paid by the insurer and received by the stakeholder.

**139.1(6)** The insurer's paid-up capital is reduced by any increase that would otherwise be a dividend under 84(1),
and increased by the resulting extra 84(3), (4) and (4.1) dividends.

**139.1(9)** For a specified insurance benefit, the insurer is deemed to receive, and the stakeholder to pay, a premium
equal to its value. **(10)** Another taxable conversion benefit costs its value.

**139.1(16)** A stakeholder (such as an employer holding a group policy) that pays an amount to the individuals covered,
to distribute the conversion benefit: no deduction; the individual receives a dividend from the insurer; for a taxable
conversion benefit the stakeholder is treated as not receiving it to that extent; for shares received tax-free, the
payment is added to their cost (or is a capital loss if they were sold, or is deductible otherwise). **(17)** Shares
transferred to the individuals instead cost them nil.

**139.1(18)** Control of the insurer is not acquired by a holding corporation that is not controlled by anyone and
whose assets are at least 95% cash, deposits, short-term debt and shares of the insurer.
-/

namespace Canteen.ITA.Demutualization

inductive Kind where
  | insurerShare | holdingShare | mutualHoldingRight
  | cash | enhancement | newPolicy | policyDividend | premiumReduction | other
  deriving Repr, DecidableEq

/-- "taxable conversion benefit". -/
def Kind.taxable : Kind → Bool
  | .insurerShare | .holdingShare | .mutualHoldingRight => false
  | _ => true

/-- "specified insurance benefit". -/
def Kind.specified : Kind → Bool
  | .enhancement | .newPolicy | .policyDividend | .premiumReduction => true
  | _ => false

/-- (3)(b): the present value of premium reductions, one a year from the demutualization, at a discount rate in basis
points. -/
def presentValue (rate : Nat) : List Cents → Cents
  | [] => 0
  | x :: xs => x + presentValue rate xs * 10000 / (10000 + rate)

structure Benefit where
  kind : Kind
  value : Cents
  /-- (14): received in respect of a policy held by an RRSP, RRIF, DPSP or pension trust. -/
  planHeld : Bool := false
  /-- (16): payments by the stakeholder distributing it to the individuals covered. -/
  passedOn : Cents := 0
  deriving Repr

/-- (4)(f), (16)(k): the stakeholder's deemed dividend. -/
def Benefit.dividend (b : Benefit) : Cents := if b.kind.taxable && !b.planHeld then b.value - b.passedOn else 0

/-- (16)(i): the individuals' deemed dividends. -/
def Benefit.individualDividends (b : Benefit) : Cents := if b.planHeld then 0 else b.passedOn

/-- (4)(d), (10), (9)(c): the stakeholder's cost of what it received (for a specified insurance benefit, the premium it
is deemed to pay). -/
def Benefit.cost (b : Benefit) : Cents := if b.kind.taxable then b.value else 0

/-- (9)(a): the premium the insurer is deemed to receive. -/
def Benefit.insurerPremium (b : Benefit) : Cents := if b.kind.specified then b.value else 0

/-- (16)(l): on tax-free shares, the payment is added to their cost if still held, a capital loss if sold, else
deductible. Returns (cost added, capital loss, deduction). -/
def sharePayment (payment : Cents) (held sold : Bool) : Cents × Cents × Cents :=
  if held then (payment, 0, 0) else if sold then (0, payment, 0) else (0, 0, payment)

/-- (6): the insurer's paid-up capital. -/
def paidUpCapital (otherwise increase extraDividends : Cents) : Cents := otherwise - increase + extraDividends

structure Holding where
  controlled : Bool
  assets : Cents
  /-- (b)(i) to (iv): money, deposits, debt maturing within 24 months, and shares of the insurer. -/
  liquidAndInsurer : Cents
  deriving Repr

/-- (18): control of the insurer is not acquired. -/
def Holding.noAcquisition (h : Holding) : Bool := !h.controlled && 95 * h.assets < 100 * h.liquidAndInsurer

/-! ## Results -/

/-- Shares and ownership rights: no dividend and nil cost. -/
theorem shares (b : Benefit) (h : b.kind.taxable = false) : b.dividend = 0 ∧ b.cost = 0 := by
  simp [Benefit.dividend, Benefit.cost, h]

/-- (16): the dividend is split between the stakeholder and the individuals, not doubled. -/
theorem split (b : Benefit) (ht : b.kind.taxable = true) (hp : b.planHeld = false) (h : b.passedOn ≤ b.value) :
    b.dividend + b.individualDividends = b.value := by
  simp only [Benefit.dividend, Benefit.individualDividends, ht, hp, Bool.not_false, Bool.and_self, ↓reduceIte,
    Bool.false_eq_true]
  exact Nat.sub_add_cancel h

/-- A specified insurance benefit: the insurer's deemed premium equals the stakeholder's deemed premium. -/
theorem premiums_match (b : Benefit) (h : b.kind.specified = true) : b.insurerPremium = b.cost := by
  cases hk : b.kind <;> simp_all [Benefit.insurerPremium, Benefit.cost, Kind.specified, Kind.taxable]

/-- (3)(b): the present value never exceeds the reductions. -/
theorem presentValue_le (r : Nat) (xs : List Cents) : presentValue r xs ≤ xs.sum := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    simp only [presentValue, List.sum_cons]
    apply Nat.add_le_add_left
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm (10000 + r)]
    exact Nat.mul_le_mul ih (Nat.le_add_right 10000 r)

/-- (6): an increase in paid-up capital on the demutualization, with no extra dividends, leaves it unchanged. -/
theorem no_increase (p i : Cents) : paidUpCapital (p + i) i 0 = p := by
  unfold paidUpCapital
  rw [Nat.add_zero]
  exact Nat.add_sub_cancel _ _

/-- (18): a controlled holding corporation acquires control. -/
theorem controlled_holding (h : Holding) (hc : h.controlled = true) : h.noAcquisition = false := by
  simp [Holding.noAcquisition, hc]

def explain (b : Benefit) : Finding :=
  ⟨b.dividend > 0, [⟨s!"Taxable conversion benefit deemed a dividend: {formatCents b.dividend}.", "ITA 139.1(4)(f)"⟩], []⟩

end Canteen.ITA.Demutualization
