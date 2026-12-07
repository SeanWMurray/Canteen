import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Segregated funds of life insurers: the deemed trust, policyholders' interests, transfers, acquisition fees, gains
# and losses, and the trust's cost bases: 138.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-138.1.txt`):

**138.1(1)** For policies whose reserves vary with the value of a segregated fund: (a) a *related segregated fund
trust* exists while the fund determines benefits; (b) the fund's property and income are the trust's, not the insurer's;
(c) the insurer is its trustee, resident for property used in its Canadian life insurance business and non-resident
otherwise; (d) property not funded by policy premiums gives the insurer an interest costing the value when last
allocated; (e) policyholders have an interest costing the premiums used to fund the fund (not acquisition fees), which
are not premiums under the policy; (f) the trust's taxable income is payable to the beneficiaries under the policies;
(g) a transfer into the fund that shifts reserves to the variable part is, for the policyholder, proceeds under 148(9)
and an addition to the interest's cost, and for the insurer a payment under the policy; (h) a transfer out shifting them
back is a premium to the insurer; (i) on a disposition of an interest, the unused acquisition fee, pro rata to the value
disposed, is a capital loss of the trust reducing the policyholder's benefits; (j) variable benefits are the trust's
obligations, and amounts received for them are proceeds of the interest; (k), (l) the trust follows the policy.
**(2.1)** Non-capital losses from years before 2018 are nil. **(3)** The trust's capital gains and losses are the
policyholders' to the extent they affect their benefits. **(4)** On a withdrawal the trustee may elect to dispose of
capital property at its value, its cost or between, allocating the gain or loss to those withdrawing (unallocated gains
by the policy terms, unallocated losses being superficial losses). **(5)** Each property's adjusted cost base is reduced
by its share (by value) of each policyholder's loss (cost over proceeds) on disposing of an interest. **(6)** The
*acquisition fee* is the premium loads, non-benefit transfers out (other than annual fees) and surrender charges.
**(7)** Not for policies under a FHSA, PRPP, RPP, RRIF, RRSP or TFSA.

Amounts and values are given; 138.1(2) and the pre-1978 costs (the 1978 commencement) are not encoded.
-/

namespace Canteen.ITA.SegregatedFunds

open Canteen

/-! ## The trust and interests, 138.1(1)(a) to (e), (7) -/

/-- (7): the rules apply to the holder only outside registered plans. -/
def applies (registeredPlan : Bool) : Bool := !registeredPlan

/-- (1)(c)(ii), (iii): the insurer-trustee's residence for a property. -/
def residentFor (usedInCanadianLifeBusiness : Bool) : Bool := usedInCanadianLifeBusiness

/-- (1)(d)(ii)(B): the insurer's seed interest costs the value of each property when last allocated. -/
def insurerInterestCost (valuesWhenAllocated : List Cents) : Cents := valuesWhenAllocated.sum

/-- (6): the acquisition fee: premium loads, non-benefit transfers out (not annual fees) and surrender charges, less
the pre-1978 part. -/
def acquisitionFee (loads transfersOut surrenderCharges pre1978 : Cents) : Cents :=
  loads + transfersOut + surrenderCharges - pre1978

/-- (1)(e)(ii)(B): the policyholder's interest costs the premiums that fund the segregated fund. -/
def policyholderCost (premiums loadsInPremiums : Cents) : Cents := premiums - loadsInPremiums

/-! ## Transfers and benefits, 138.1(1)(g), (h), (j) -/

structure TransferIn where
  /-- 148(9) H: proceeds the policyholder became entitled to; the addition to the interest's cost; the insurer's payment. -/
  proceeds148 : Cents
  costAddition : Cents
  insurerPayment : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (1)(g): a transfer into the fund that raises the variable reserve by the amount. -/
def transferIn (increase : Cents) : TransferIn := ⟨increase, increase, increase⟩

/-- (1)(h): a transfer out raising the fixed reserve: a premium received by the insurer. -/
def transferOutPremium (increase : Cents) : Cents := increase

/-! ## Acquisition fees, gains and losses, 138.1(1)(i), (3), (4) -/

/-- (1)(i): the trust's capital loss on a disposition of part of an interest: the unused fee pro rata. -/
def feeLoss (fee earlierLosses disposedValue interestValue : Cents) : Cents :=
  if interestValue = 0 then 0 else (fee - earlierLosses) * disposedValue / interestValue

/-- Successive dispositions: the (1)(i) losses. -/
def feeLosses (fee : Cents) : List (Cents × Cents) → Cents → List Cents
  | [], _ => []
  | (d, v) :: rest, used => let l := feeLoss fee used d v; l :: feeLosses fee rest (used + l)

/-- (3): the trust's gains or losses flow to the policyholders by the effect on their benefits. -/
def flowThrough (shares : List Nat) (amount : Cents) : List Cents :=
  let total := shares.sum
  shares.map fun s => if total = 0 then 0 else amount * s / total

/-- (4): the trustee's designated proceeds, if between the value and the cost. -/
def electedProceeds (value cost designated : Cents) : Option Cents :=
  if min value cost ≤ designated && designated ≤ max value cost then some designated else none

/-- (4)(g): an unallocated capital loss: a superficial loss of the policyholders. -/
def unallocatedLossSuperficial (loss allocated : Cents) : Cents := loss - allocated

/-- (2.1): a non-capital loss available for a year beginning after 2017. -/
def lossAvailable (arisingYearBegins : Nat) (loss : Cents) : Cents := if arisingYearBegins < 2018 then 0 else loss

/-! ## The trust's cost bases, 138.1(5) -/

/-- (5): a property's adjusted cost base after policyholders' losses on disposing of interests (cost, proceeds). -/
def baseAfter (acb value totalValue : Cents) (dispositions : List (Cents × Cents)) : Cents :=
  if totalValue = 0 then acb else acb - (dispositions.map fun (c, p) => (c - p) * value / totalValue).sum

theorem registered_excluded : applies true = false := rfl

private theorem nat_frac (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left a h)

theorem feeLoss_le (f e d v : Cents) (h : d ≤ v) : feeLoss f e d v ≤ f - e := by
  unfold feeLoss; split
  · exact Nat.zero_le _
  · exact nat_frac _ _ _ h

theorem baseAfter_le (a v t : Cents) (ds : List (Cents × Cents)) : baseAfter a v t ds ≤ a := by
  unfold baseAfter; split
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

theorem gain_no_loss (a v t : Cents) (c : Cents) : baseAfter a v t [(c, c)] = a := by
  simp [baseAfter]

def explain (fee : Cents) (disposedValue interestValue : Cents) : Finding :=
  ⟨decide (0 < feeLoss fee 0 disposedValue interestValue),
    [⟨s!"The trust has a capital loss of {formatCents (feeLoss fee 0 disposedValue interestValue)} for the acquisition fee, reducing the policyholder's benefits.",
      "ITA 138.1(1)(i), (6)"⟩], []⟩

end Canteen.ITA.SegregatedFunds
