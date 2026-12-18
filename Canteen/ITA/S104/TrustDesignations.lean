import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Keeping income in a trust: 104(13.1) to (13.3), the preferred beneficiary election (104(12), (14), (15)) and
# trusts for minors (104(18))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-104-12-13.1-13.3-14-15-18-108-1.txt`):

**104(13.1)** A trust resident in Canada throughout the year and not exempt may designate, for a beneficiary, up to A /
B × (C − D − E): A the beneficiary's share of the trust's income (computed without the Act), B all beneficiaries'
shares, C the amounts beneficiaries would include under 104(13) or 105(2), D the trust's 104(6) deduction, and E the
amount used as C under (13.2). What is designated is deemed not paid or payable for 104(13) and 105(2): it stays taxable
in the trust. **(13.2)** Likewise for capital gains: up to A / B × C, A the gains designated for the beneficiary under
104(21), B all such gains, C an amount the trust fixes, at most the 104(13) and 105(2) inclusions over the 104(6)
deduction; it reduces the beneficiary's 104(21) taxable capital gains. **(13.3)** Both designations are invalid if the
trust's taxable income (without (13.3)) is above nil: they serve to use the trust's losses and deductions.

**108(1) "preferred beneficiary"**: a beneficiary resident in Canada at the end of the trust's year who (a) is eligible
for the disability tax credit (118.3(1)(a) to (b)), or is 18 or older, dependent on another individual because of
mental or physical infirmity, with income no more than the basic personal amount; and (b) is the settlor, the settlor's
spouse or common-law partner (or former one), or the settlor's child, grandchild or great grandchild, or a spouse of one
of them. **"accumulating income"**: the trust's income computed as if it claimed the most it could under 104(6) (and
without 104(12) and the deemed disposition rules).

**104(14)** A trust and a preferred beneficiary may jointly elect to include part of the accumulating income, up to the
allocable amount, in the beneficiary's income. **104(15)** The allocable amount is (a) for an alter ego, joint spousal or
spousal trust while the life beneficiary is alive, the accumulating income for that beneficiary and nil for anyone else;
(b) otherwise the accumulating income, unless the beneficiary's interest depends solely on the death of a beneficiary with
a capital and no income interest; (c) otherwise nil. **104(12)** The trust deducts the lesser of the amounts elected and
its accumulating income.

**104(18)** Income of a trust resident in Canada throughout the year that is not payable in the year, held for an
individual under 21 at the end of the year, whose right vested by the year's end other than through a discretionary power,
and not subject to any future condition (other than surviving to an age of 40 or less), is deemed payable to the
individual for 104(6) and (13).

Shares, inclusions, deductions, taxable income, residence, disability, dependency, relationship and vesting are given.
-/

namespace Canteen.ITA.TrustDesignations

open Canteen

/-! ## 104(13.1) to (13.3) -/

/-- The trust's year, for designations under (13.1) and (13.2). -/
structure Year where
  /-- Resident in Canada throughout the year and not exempt under 149(1). -/
  eligible : Bool := true
  /-- C of (13.1): what beneficiaries would include under 104(13) or 105(2). -/
  inclusions : Cents
  /-- D: the trust's 104(6) deduction. -/
  deducted : Cents
  /-- E of (13.1): the C of (13.2) the trust fixes. -/
  gainsPool : Cents := 0
  /-- The trust's taxable income, without (13.3). -/
  taxableIncome : Int := 0
  deriving Repr, DecidableEq, Inhabited

/-- 104(13.3): designations are valid only if taxable income is nil (and the trust is eligible). -/
def Year.valid (y : Year) : Bool := y.eligible && decide (y.taxableIncome ≤ 0)

/-- 104(13.1): the cap for a beneficiary with `share` of `allShares`. -/
def cap131 (y : Year) (share allShares : Cents) : Cents :=
  share * (y.inclusions - y.deducted - y.gainsPool) / allShares

/-- 104(13.2): C is at most the inclusions over the deduction. -/
def Year.gainsC (y : Year) : Cents := min y.gainsPool (y.inclusions - y.deducted)

/-- 104(13.2): the cap for a beneficiary with `gains` of the `allGains` designated under 104(21). -/
def cap132 (y : Year) (gains allGains : Cents) : Cents := gains * y.gainsC / allGains

/-- The designation that takes effect: the request, within the cap, if valid. -/
def designation (y : Year) (requested cap : Cents) : Cents := if y.valid then min requested cap else 0

/-- What the beneficiary includes after a (13.1) designation. -/
def beneficiaryInclusion (payable designated : Cents) : Cents := payable - designated

/-! ## The preferred beneficiary election -/

/-- 108(1) "preferred beneficiary": the facts. -/
structure Beneficiary where
  residentAtYearEnd : Bool := true
  /-- 118.3(1)(a) to (b) apply, or an adult dependant by infirmity with income within the basic personal amount. -/
  disabledOrInfirm : Bool
  /-- The settlor, a spouse or former spouse of the settlor, or the settlor's child, grandchild or great grandchild (or
  a spouse of one of them). -/
  family : Bool
  /-- The life beneficiary of an alter ego, joint spousal or spousal trust. -/
  lifeBeneficiary : Bool := false
  /-- The interest depends solely on the death of a beneficiary with a capital but no income interest. -/
  contingentOnCapitalOnlyDeath : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Beneficiary.preferred (b : Beneficiary) : Bool := b.residentAtYearEnd && b.disabledOrInfirm && b.family

/-- The kind of trust, for 104(15). -/
inductive Kind where
  /-- An alter ego, joint spousal or common-law partner, or spousal trust, with the life beneficiary alive at year end. -/
  | lifeInterestAlive
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 108(1) "accumulating income": income with the greatest 104(6) claim. -/
def accumulatingIncome (income maxDeduction104_6 : Cents) : Cents := income - maxDeduction104_6

/-- 104(15): the allocable amount. -/
def allocable (k : Kind) (b : Beneficiary) (accumulating : Cents) : Cents :=
  if !b.preferred then 0
  else match k with
    | .lifeInterestAlive => if b.lifeBeneficiary then accumulating else 0
    | .other => if b.contingentOnCapitalOnlyDeath then 0 else accumulating

/-- 104(14): what the election includes in the beneficiary's income. -/
def elected (k : Kind) (b : Beneficiary) (accumulating designated : Cents) : Cents :=
  min designated (allocable k b accumulating)

/-- 104(12): the trust's deduction for all elections. -/
def deduction104_12 (amounts : List Cents) (accumulating : Cents) : Cents := min amounts.sum accumulating

/-! ## Trusts for minors -/

/-- 104(18): the facts about income kept for an individual. -/
structure Minor where
  residentThroughout : Bool := true
  /-- Under 21 at the end of the year. -/
  under21 : Bool
  /-- Vested by year end, other than through the exercise of (or failure to exercise) a discretionary power. -/
  vestedNonDiscretionary : Bool
  /-- Subject to no future condition other than surviving to an age of 40 or less. -/
  unconditional : Bool
  deriving Repr, DecidableEq, Inhabited

def Minor.applies (m : Minor) : Bool := m.residentThroughout && m.under21 && m.vestedNonDiscretionary && m.unconditional

/-- 104(18): the amount deemed payable (so deductible by the trust and included by the minor). -/
def deemedPayable (m : Minor) (kept : Cents) : Cents := if m.applies then kept else 0

def explain (k : Kind) (b : Beneficiary) (accumulating designated : Cents) : Finding :=
  let c := formatCents
  ⟨b.preferred,
    [⟨if b.preferred then "A preferred beneficiary." else "Not a preferred beneficiary.", "ITA 108(1) \"preferred beneficiary\""⟩,
      ⟨s!"Allocable amount {c (allocable k b accumulating)}; elected {c (elected k b accumulating designated)}.",
        "ITA 104(14), (15)"⟩],
    ["residence", "disability or infirmity", "the relationship to the settlor", "the trust's kind"]⟩

/-! ## Truths -/

/-- A trust with taxable income cannot designate under (13.1) or (13.2). -/
theorem taxable_invalid (y : Year) (r c : Cents) (h : 0 < y.taxableIncome) : designation y r c = 0 := by
  have : decide (y.taxableIncome ≤ 0) = false := by simp; omega
  simp [designation, Year.valid, this]

/-- A designation never exceeds its cap or the request. -/
theorem designation_le (y : Year) (r c : Cents) : designation y r c ≤ c ∧ designation y r c ≤ r := by
  unfold designation; split
  · exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- A sole beneficiary may designate everything the trust did not deduct (less the gains pool). -/
theorem sole_beneficiary (y : Year) (s : Cents) (hs : 0 < s) :
    cap131 y s s = y.inclusions - y.deducted - y.gainsPool := by
  simp [cap131, Nat.mul_div_cancel_left _ hs]

/-- The election never exceeds the allocable amount, nor the trust's 104(12) deduction its accumulating income. -/
theorem elected_le (k : Kind) (b : Beneficiary) (a d : Cents) : elected k b a d ≤ allocable k b a := Nat.min_le_right _ _
theorem deduction_le (l : List Cents) (a : Cents) : deduction104_12 l a ≤ a := Nat.min_le_right _ _

/-- A beneficiary who is not preferred cannot elect. -/
theorem not_preferred (k : Kind) (b : Beneficiary) (a d : Cents) (h : b.preferred = false) : elected k b a d = 0 := by
  simp [elected, allocable, h]

/-- In a spousal or alter ego trust with the life beneficiary alive, only that beneficiary can elect. -/
theorem life_trust_others (b : Beneficiary) (a d : Cents) (h : b.lifeBeneficiary = false) :
    elected .lifeInterestAlive b a d = 0 := by
  unfold elected allocable; cases b.preferred <;> simp [h]

/-- Income held for an adult (21 or older) is not deemed payable. -/
theorem adult_not_deemed (m : Minor) (k : Cents) (h : m.under21 = false) : deemedPayable m k = 0 := by
  simp [deemedPayable, Minor.applies, h]

/-- Discretionary vesting defeats 104(18). -/
theorem discretionary_not_deemed (m : Minor) (k : Cents) (h : m.vestedNonDiscretionary = false) :
    deemedPayable m k = 0 := by
  simp [deemedPayable, Minor.applies, h]

/-- `explain` concludes whether the beneficiary is a preferred beneficiary. -/
theorem explain_sound (k : Kind) (b : Beneficiary) (a d : Cents) : (explain k b a d).conclusion = b.preferred := rfl

end Canteen.ITA.TrustDesignations
