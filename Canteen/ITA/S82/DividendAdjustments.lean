import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Dividend gross-up adjustments for securities lending and non-resident trust beneficiaries, and excessive designation
# elections for exempt shareholders: 82(1)(a)(ii), (a.1)(ii), (e), 185.1(3), (4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-82-1-185.1-3-4.txt`):

**82(1)(a)** The taxable dividends (other than eligible dividends and (c) to (e) amounts) an individual includes are
reduced by (ii) the compensation payments it made in the year (or is deemed by 260(12)(b) to have made) that 260(5.1)
deems the recipient to receive as such dividends; **(a.1)(ii)** likewise for eligible dividends. Only the net amounts
are grossed up under (b). **(e)** A trust includes, without gross-up, the part of a taxable dividend from a taxable
Canadian corporation reasonably included in the income of a beneficiary non-resident at the end of the year.

**185.1(3)** A 185.1(2) election (to treat an excessive eligible dividend designation as a separate ordinary dividend)
is valid only with the concurrence of the corporation and of all known shareholders who received the dividend, and
either within 30 months after the dividend was paid or with all of them concurring (all their years then reassessable).
**(4)** Where every such shareholder's taxable income is wholly exempt from Part I tax, (3) does not apply, and the
election is valid only within 30 months after the dividend was paid.

Amounts, months and concurrences are given.
-/

namespace Canteen.ITA.DividendAdjustments

open Canteen

/-! ## Securities lending compensation, 82(1)(a)(ii), (a.1)(ii) -/

/-- (a), (a.1): an individual's dividends net of compensation payments it made that are deemed dividends to the
lender; a non-individual nets nothing. -/
def netDividends (individual : Bool) (received compensationPaid : Cents) : Cents :=
  if individual then received - compensationPaid else received

/-! ## Non-resident trust beneficiaries, 82(1)(e) -/

/-- (e): the trust's dividends split into those grossed up and those included without gross-up. -/
def trustSplit (dividends toNonResidentBeneficiaries : Cents) : Cents × Cents :=
  (dividends - toNonResidentBeneficiaries, min dividends toNonResidentBeneficiaries)

/-! ## Elections for excessive designations, 185.1(3), (4) -/

structure Election where
  monthsAfterPayment : Nat
  /-- The corporation and all known shareholders who received the dividend concur. -/
  allConcur : Bool
  /-- (4): every such shareholder's taxable income is wholly exempt from Part I tax. -/
  allExempt : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 185.1(3), (4). -/
def Election.valid (e : Election) : Bool :=
  if e.allExempt then decide (e.monthsAfterPayment ≤ 30)
  else e.allConcur

/-- 185.1(3)(b)(ii): outside 30 months, the shareholders' years are reassessable to take the election into account. -/
def Election.reassessShareholders (e : Election) : Bool := e.valid && !e.allExempt && 30 < e.monthsAfterPayment

theorem net_le (i : Bool) (r c : Cents) : netDividends i r c ≤ r := by
  unfold netDividends; split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem split_sum (d n : Cents) : (trustSplit d n).1 + (trustSplit d n).2 = d := by
  unfold trustSplit
  by_cases h : d ≤ n
  · simp [Nat.min_eq_left h, Nat.sub_eq_zero_of_le h]
  · have h' : n ≤ d := Nat.le_of_lt (Nat.not_le.mp h)
    simp [Nat.min_eq_right h', Nat.sub_add_cancel h']

theorem exempt_late (e : Election) (h : e.allExempt = true) (hm : 30 < e.monthsAfterPayment) : e.valid = false := by
  simp [Election.valid, h, Nat.not_le.mpr hm]

def explain (e : Election) : Finding :=
  ⟨e.valid, [⟨if e.valid then "The 185.1(2) election is valid." else "The 185.1(2) election is not valid.",
    "ITA 185.1(3), (4)"⟩], []⟩

end Canteen.ITA.DividendAdjustments
