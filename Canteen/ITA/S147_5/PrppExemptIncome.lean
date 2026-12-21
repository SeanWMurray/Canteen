import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Pooled registered pension plans: contributions from income exempt under the Indian Act (147.5(1), (31) to (34))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.5-exempt-income.txt`):

**147.5(1)** *Exempt earned income* is what would be earned income (146(1)) but for 81(1)(a) as it applies with
respect to the *Indian Act*, reported in prescribed form by the filing-due date (or up to three years later if the
Minister accepts). *Exempt-income contribution amount* is the non-deductible contributions under (32) plus the amount
designated under (34). *Unused non-deductible PRPP room* is unused RRSP deduction room computed under (33) less unused
RRSP deduction room. **(31)** PRPP contributions may be made as if earned income included exempt earned income.
**(32)** A member's contribution out of exempt earned income is not deductible. **(32.1)** A contribution returned
because of a reasonable error or to avoid revocation is deemed not made, to the extent not deducted. **(33)** For Part
X.1 (the over-contribution tax), earned income after 2012 includes exempt earned income, the exempt-income contribution
amount is deemed deducted under 146(5), and unused RRSP deduction room is computed without the post-2012 deemed RRSP
premium reduction. **(34)** A taxpayer may designate as an exempt-income contribution amount up to the lesser of (a) the
unused non-deductible PRPP room at the end of the preceding year and (b) the year's PRPP contributions not already
non-deductible under (32).

Earned income, exempt earned income, unused RRSP room (both ways), contributions and their sources are given.
-/

namespace Canteen.ITA.PrppExemptIncome

open Canteen

structure Facts where
  earnedIncome : Cents
  /-- Income exempt under 81(1)(a) and the Indian Act that would otherwise be earned income. -/
  exemptIncome : Cents
  /-- Whether the exempt income was reported in prescribed form in time. -/
  reported : Bool
  /-- The year's PRPP contributions as a member. -/
  contributions : Cents
  /-- The part of them paid out of exempt earned income. -/
  fromExempt : Cents
  /-- Contributions returned because of a reasonable error or to avoid revocation, and not deducted. -/
  returned : Cents
  /-- Unused RRSP deduction room at the end of the preceding year, computed under (33). -/
  roomUnder33 : Cents
  /-- Unused RRSP deduction room at the end of the preceding year, computed normally. -/
  room : Cents
  /-- The amount the taxpayer chooses to designate. -/
  designationSought : Cents
  deriving Repr, DecidableEq

/-- Exempt earned income: only if reported. -/
def exemptEarnedIncome (f : Facts) : Cents := if f.reported then f.exemptIncome else 0

/-- (31), (33)(a): earned income for PRPP contribution and Part X.1 purposes. -/
def earnedForPrpp (f : Facts) : Cents := f.earnedIncome + exemptEarnedIncome f

/-- (32.1): contributions after removing the returned ones. -/
def netContributions (f : Facts) : Cents := f.contributions - f.returned

/-- (32): the non-deductible part. -/
def nonDeductible (f : Facts) : Cents := min f.fromExempt (netContributions f)

/-- Unused non-deductible PRPP room at the end of the preceding year (A - B). -/
def unusedNonDeductibleRoom (f : Facts) : Cents := f.roomUnder33 - f.room

/-- (34): the most that may be designated. -/
def designationCap (f : Facts) : Cents := min (unusedNonDeductibleRoom f) (netContributions f - nonDeductible f)

def designated (f : Facts) : Cents := min f.designationSought (designationCap f)

/-- The exempt-income contribution amount, deemed deducted under 146(5) for Part X.1 by (33)(b). -/
def exemptIncomeContributionAmount (f : Facts) : Cents := nonDeductible f + designated f

/-- The contributions that may still be deducted as RRSP premiums under 147.5(11), before the RRSP limit. -/
def deductibleContributions (f : Facts) : Cents := netContributions f - exemptIncomeContributionAmount f

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨exemptIncomeContributionAmount f > 0,
    [⟨s!"Exempt earned income is {c (exemptEarnedIncome f)}; earned income for PRPP purposes is " ++
        s!"{c (earnedForPrpp f)}.",
      "ITA 147.5(1), (31), (33)(a)"⟩,
     ⟨s!"Contributions net of returned amounts are {c (netContributions f)}.", "ITA 147.5(32.1)"⟩,
     ⟨s!"Contributions out of exempt earned income, {c (nonDeductible f)}, are not deductible.", "ITA 147.5(32)"⟩,
     ⟨s!"The designation is {c (designated f)}, capped at {c (designationCap f)}.", "ITA 147.5(34)"⟩,
     ⟨s!"The exempt-income contribution amount is {c (exemptIncomeContributionAmount f)}.",
      "ITA 147.5(1), (33)(b)"⟩],
    ["earned and exempt income", "unused RRSP deduction room both ways", "contributions and their sources"]⟩

/-! ## Truths -/

/-- The designation never exceeds the unused non-deductible PRPP room. -/
theorem designation_le_room (f : Facts) : designated f ≤ unusedNonDeductibleRoom f :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- The exempt-income contribution amount never exceeds the net contributions. -/
theorem amount_le_contributions (f : Facts) : exemptIncomeContributionAmount f ≤ netContributions f := by
  have key : ∀ n x s r : Nat, min x n + min s (min r (n - min x n)) ≤ n := by
    intro n x s r
    have h1 : min x n ≤ n := Nat.min_le_right _ _
    have h2 : min s (min r (n - min x n)) ≤ n - min x n :=
      Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
    omega
  exact key _ _ _ _

/-- Unreported exempt income adds nothing to earned income. -/
theorem unreported (f : Facts) (h : f.reported = false) : earnedForPrpp f = f.earnedIncome := by
  simp [earnedForPrpp, exemptEarnedIncome, h]

/-- `explain` concludes there is an exempt-income contribution amount exactly when there is one. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = decide (exemptIncomeContributionAmount f > 0) := rfl

end Canteen.ITA.PrppExemptIncome
