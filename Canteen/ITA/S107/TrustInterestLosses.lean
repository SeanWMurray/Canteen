import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Capital interests in trusts: adjusted cost base and cost, losses reduced by designated dividends, and losses that
# accrued in a trust: 107(1), (1.1), (6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-107-1-1.1-6.txt`):

**107(1)(a)** On disposing of a capital interest in a personal or prescribed trust (unless part was acquired for
consideration and the trust is non-resident), the interest's adjusted cost base for the gain is the greater of its
adjusted cost base and its cost amount less 53(2)(g.1) deductions. **(c)** A taxpayer other than a mutual fund trust
has its loss reduced by the dividends the trust received on shares and designated to it, net of amounts already used
to reduce an earlier loss on the trust: for a corporation, 104(19) taxable dividends deductible under 112, 115(1) or
138(6) and 104(20) designations; for a trust, 104(19) and (20) designations; for an individual, 104(20) designations.
**(d)** The same for a partner's share of a partnership's loss. **(e)** An interest that is not capital property has
a cost amount reduced by amounts payable to the taxpayer that would be described in 53(2)(h)(i.1).

**107(1.1)** The cost of a capital interest in a personal or prescribed trust is (a) the 110.6(19)(a) cost if the
taxpayer elected and the trust did not; (b) otherwise nil, unless part of the interest was acquired from the
beneficiary of it, or old 48, 111(4)(e) or 128.1(1)(c) or (4)(c) gives a cost.

**107(6)** A person's or partnership's loss on property is reduced by the part that reasonably accrued while it (or
property it was substituted for) was held by a trust that either was non-resident and did not hold it as taxable
Canadian property, or in which neither the vendor nor anyone affiliated with it (ignoring "controlled" in 251.1(3))
had a capital interest.

Designations, deductibility, the accrued part and the facts are given.
-/

namespace Canteen.ITA.TrustInterestLosses

open Canteen

/-! ## Adjusted cost base for a gain, 107(1)(a) -/

def acbForGain (acb costAmount g1Deductions : Cents) (personalOrPrescribed boughtAndNonResident : Bool) : Cents :=
  if personalOrPrescribed && !boughtAndNonResident then max acb (costAmount - g1Deductions) else acb

/-! ## Losses reduced by designated dividends, 107(1)(c), (d) -/

inductive Holder where
  | corporation
  | trust
  | individual
  | mutualFundTrust
  deriving Repr, DecidableEq, Inhabited

/-- The dividends designated to the holder before the disposition. -/
structure Designations where
  /-- 104(19) taxable dividends, and how much of them was deductible under 112, 115(1) or 138(6). -/
  taxable19 : Cents := 0
  deductible19 : Cents := 0
  /-- 104(20) designations. -/
  designated20 : Cents := 0
  /-- Amounts that already reduced an earlier loss on the trust ((c)(ii), (d)(ii)). -/
  alreadyUsed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (c)(i), (d)(i): the amounts that count for the holder. -/
def Designations.counted (d : Designations) : Holder → Cents
  | .corporation => min d.deductible19 d.taxable19 + d.designated20
  | .trust => d.taxable19 + d.designated20
  | .individual => d.designated20
  | .mutualFundTrust => 0

/-- (c), (d): the loss after the reduction. -/
def reducedLoss (loss : Cents) (h : Holder) (d : Designations) : Cents := loss - (d.counted h - d.alreadyUsed)

/-- What this loss uses up, for the next disposition. -/
def usedNow (loss : Cents) (h : Holder) (d : Designations) : Cents := loss - reducedLoss loss h d

/-! ## Interests not held as capital property, 107(1)(e) -/

def inventoryCostAmount (costAmount payable : Cents) : Cents := costAmount - payable

/-! ## Cost, 107(1.1) -/

inductive CostRoute where
  /-- (a): the taxpayer elected under 110.6(19) and the trust did not, with the 110.6(19)(a) cost. -/
  | elected (cost : Cents)
  /-- (b)(i), (ii): bought from the beneficiary, or a cost under old 48, 111(4)(e) or 128.1, with that cost. -/
  | bought (cost : Cents)
  | none
  deriving Repr, DecidableEq, Inhabited

def interestCost : CostRoute → Cents
  | .elected c | .bought c => c
  | .none => 0

/-! ## Losses that accrued in a trust, 107(6) -/

structure TrustPeriod where
  /-- The part of the loss that reasonably accrued while the trust held the property. -/
  accrued : Cents
  nonResident : Bool := false
  taxableCanadianProperty : Bool := false
  /-- Whether the vendor or an affiliate had a capital interest in the trust. -/
  groupInterest : Bool := true
  deriving Repr, DecidableEq, Inhabited

def TrustPeriod.taints (p : TrustPeriod) : Bool := (p.nonResident && !p.taxableCanadianProperty) || !p.groupInterest

/-- (6): the vendor's loss after the reduction. -/
def vendorLoss (loss : Cents) (periods : List TrustPeriod) : Cents :=
  loss - (periods.filter TrustPeriod.taints).foldl (fun a p => a + p.accrued) 0

theorem reduced_le (l : Cents) (h : Holder) (d : Designations) : reducedLoss l h d ≤ l := Nat.sub_le _ _

theorem mft_untouched (l : Cents) (d : Designations) : reducedLoss l .mutualFundTrust d = l := by
  simp [reducedLoss, Designations.counted]

theorem vendor_le (l : Cents) (ps : List TrustPeriod) : vendorLoss l ps ≤ l := Nat.sub_le _ _

theorem acb_ge (a c g : Cents) (p b : Bool) : a ≤ acbForGain a c g p b := by
  unfold acbForGain; split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

def explain (loss : Cents) (h : Holder) (d : Designations) : Finding :=
  ⟨decide (reducedLoss loss h d < loss),
    [⟨s!"Loss of {formatCents loss} reduced to {formatCents (reducedLoss loss h d)}.", "ITA 107(1)(c), (d)"⟩], []⟩

end Canteen.ITA.TrustInterestLosses
