import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Repayments of pension benefits and pre-1988 past service contributions (60(j.02) to (j.04))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-60-j.02-j.04.txt`):

**60(j.02)** A taxpayer deducts the lesser of (i) contributions in the year for pre-1990 service that a written agreement
made before March 28, 1988 obliged them to make, plus repayments (and interest) under a prescribed statutory provision
of pre-1990 pension amounts included in income, required by a written election made before that date, except as
deductible under 8(1)(m) or (j.03); and (ii) the periodic RPP payments included in income for the year, other than the
part designated for 60(j.2). **(j.03)** A taxpayer deducts the lesser of (i) repayments (and interest) under a prescribed
statutory provision of pre-1990 pension amounts included in income, paid in the year or earlier and not yet deducted,
and (ii) $3,500 less the year's 8(1)(m) deduction. **(j.04)** A taxpayer deducts repayments (and interest) under a
prescribed statutory provision of post-1989 pension amounts included in income and not designated for 60(j.2), except
as deductible under 8(1)(m).

The contributions, repayments and their character are given.
-/

namespace Canteen.ITA.PensionRepayments

open Canteen

structure Year where
  /-- (j.02)(i): contributions and repayments under pre-March 28, 1988 agreements and elections. -/
  grandfathered : Cents := 0
  /-- (j.02)(i): the part deductible under 8(1)(m) or (j.03). -/
  grandfatheredOtherwise : Cents := 0
  /-- (j.02)(ii): periodic RPP payments included in income, not designated for 60(j.2). -/
  pensionIncome : Cents := 0
  /-- (j.03)(i): repayments of pre-1990 pension amounts not yet deducted. -/
  pre1990Repayments : Cents := 0
  /-- (j.03)(ii): the year's 8(1)(m) deduction. -/
  employeeContributions : Cents := 0
  /-- (j.04): repayments of post-1989 pension amounts, with interest. -/
  post1989Repayments : Cents := 0
  /-- (j.04): the part deductible under 8(1)(m). -/
  post1989Otherwise : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 60(j.02). -/
def j02 (y : Year) : Cents := min (y.grandfathered - y.grandfatheredOtherwise) y.pensionIncome

/-- 60(j.03). -/
def j03 (y : Year) : Cents := min y.pre1990Repayments (350000 - y.employeeContributions)

/-- 60(j.04). -/
def j04 (y : Year) : Cents := y.post1989Repayments - y.post1989Otherwise

def total (y : Year) : Cents := j02 y + j03 y + j04 y

def explain (y : Year) : Finding :=
  let c := formatCents
  ⟨total y > 0,
    [⟨s!"Grandfathered past service {c (j02 y)}; pre-1990 repayments {c (j03 y)}; post-1989 repayments {c (j04 y)}.",
      "ITA 60(j.02), (j.03), (j.04)"⟩],
    ["the character of each contribution and repayment"]⟩

/-! ## Truths -/

/-- Grandfathered contributions are deducted only against pension income. -/
theorem j02_le (y : Year) : j02 y ≤ y.pensionIncome := Nat.min_le_right _ _

/-- Pre-1990 repayments share the $3,500 with current contributions. -/
theorem j03_shared (y : Year) : j03 y + y.employeeContributions ≤ max 350000 y.employeeContributions := by
  have key : ∀ r e : Nat, min r (350000 - e) + e ≤ max 350000 e := by intro r e; omega
  exact key _ _

/-- Post-1989 repayments are deducted in full, apart from what 8(1)(m) already allows. -/
theorem j04_full (y : Year) (h : y.post1989Otherwise = 0) : j04 y = y.post1989Repayments := by
  simp [j04, h]

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (total y > 0) := rfl

end Canteen.ITA.PensionRepayments
