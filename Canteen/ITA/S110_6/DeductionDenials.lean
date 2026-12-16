import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Subsections 110.6(6) to (9) and (11): when the capital gains deduction is denied

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.6-6-11.txt`):

**110.6(6)** No deduction for a capital gain the individual, knowingly or by gross negligence, failed to report, or
reported in a return filed more than a year late, where the Minister establishes it. **(7)** No deduction for a gain
from a disposition that is part of a series that (a) includes a dividend to which 55(2) would apply but for the
butterfly exception 55(3)(b), or (b) in which a corporation or partnership acquires property for significantly less
than its value (other than on an amalgamation, winding-up, or a trust's distribution to a corporate beneficiary).
**(8), (9)** No deduction where a significant part of the gain can reasonably be attributed to dividends not paid on a
share (other than a prescribed share), or paid at less than 90% of its average annual rate of return (what a prudent
investor buying at issue would expect, at an invariant rate, with its issue price returned). **(11)** No deduction for
gains allocated by a partnership, trust or investment, mortgage investment or mutual fund corporation where one of the
main reasons for the interest or its terms is to allocate a larger share of gains than of income.

Each test is a fact or a judgment call.

Which shares are prescribed, and so outside (8) and (9), is decided in `PrescribedShares` (Regulation 6205).
-/

namespace Canteen.ITA.DeductionDenials

structure Facts where
  /-- (6): the gain was not reported (or the return was over a year late), knowingly or by gross negligence, as the
  Minister establishes. -/
  unreported : Answer := .fact false
  /-- (7)(a): the series includes a dividend 55(2) would catch but for 55(3)(b). -/
  butterflyDividend : Bool := false
  /-- (7)(b): in the series, a corporation or partnership acquired property for significantly less than its value
  (not on an amalgamation, winding-up, or trust distribution). Often a judgment call. -/
  undervalueTransfer : Answer := .fact false
  /-- (8), (9): a significant part of the gain is attributable to dividends not paid, or paid below 90% of the average
  annual rate of return. Often a judgment call. -/
  dividendsWithheld : Answer := .fact false
  /-- (11): a main reason for the interest or its terms is to get a larger share of gains than of income. -/
  disproportionate : Answer := .fact false
  deriving Repr, Inhabited

/-- Which denial applies, if any. -/
def denial (f : Facts) : Option String :=
  if f.unreported.value then some "ITA 110.6(6)"
  else if f.butterflyDividend then some "ITA 110.6(7)(a)"
  else if f.undervalueTransfer.value then some "ITA 110.6(7)(b)"
  else if f.dividendsWithheld.value then some "ITA 110.6(8)"
  else if f.disproportionate.value then some "ITA 110.6(11)"
  else none

/-- The deduction allowed, given what 110.6(2), (2.1) would allow. -/
def allowed (f : Facts) (computed : Nat) : Nat := if (denial f).isSome then 0 else computed

/-- 110.6(9): dividends paid are below 90% of the average annual rate of return (both in basis points of issue price). -/
def belowNinety (paidBp expectedBp : Nat) : Bool := decide (10 * paidBp < 9 * expectedBp)

def judgments (f : Facts) : List String :=
  mergeIds f.unreported.judgments (mergeIds f.undervalueTransfer.judgments (mergeIds f.dividendsWithheld.judgments f.disproportionate.judgments))

def explain (f : Facts) : Finding :=
  ⟨(denial f).isNone, [match denial f with
    | some c => ⟨"The capital gains deduction is denied for this gain.", c⟩
    | none => ⟨"No denial applies.", "ITA 110.6(6)–(11)"⟩], judgments f⟩

/-! ## Truths -/

theorem allowed_le (f : Facts) (c : Nat) : allowed f c ≤ c := by
  unfold allowed; split
  · exact Nat.zero_le _
  · exact Nat.le_refl _

/-- No denial facts: the computed deduction stands. -/
theorem none_applies (f : Facts) (c : Nat) (h : denial f = none) : allowed f c = c := by simp [allowed, h]

end Canteen.ITA.DeductionDenials
