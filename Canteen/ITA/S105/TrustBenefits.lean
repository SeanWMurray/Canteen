import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Benefits from a trust and income interests (105, 106)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-105-106.txt`):

**105(1)** The value of benefits a taxpayer receives in the year from or under a trust is income, except to the extent it
is otherwise included in income, or reduces (or would reduce) the adjusted cost base of the taxpayer's interest under
53(2)(h). **105(2)** A reasonable part of what a trust pays out of its income for the upkeep, maintenance or taxes of
property kept for the use of a life tenant or beneficiary is that person's income for the year.

**106(1)** A taxpayer who includes an amount under 106(2) or 104(13) for an income interest (and did not deduct it under
112(1) or 138(6)) may deduct the lesser of that amount and the cost of the interest not yet deducted. **106(1.1)** The cost
of an income interest is nil unless it was bought from the beneficiary who held it (or set on immigration or emigration
under 128.1). **106(2)** On disposing of an income interest, the proceeds, less what was already included under 104(13)
for a right to enforce payment, are income (except on a distribution under (3)); there is no capital gain or loss, and
property received costs its fair market value. **106(3)** Property distributed to satisfy an income interest is disposed
of by the trust at fair market value.

The values, whether they are otherwise included or reduce cost base, how the interest was acquired, and the amounts
already included are given.
-/

namespace Canteen.ITA.TrustBenefits

open Canteen

/-- A benefit from a trust. -/
structure Benefit where
  value : Cents
  /-- The part otherwise included in income (as 104(13) income, employment income, and so on). -/
  otherwiseIncluded : Cents := 0
  /-- The part that reduces (or would reduce) the cost base of the interest under 53(2)(h). -/
  reducesCostBase : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 105(1): the income inclusion. -/
def inclusion (b : Benefit) : Cents := b.value - b.otherwiseIncluded - b.reducesCostBase

/-- 105(2): the reasonable part of upkeep, maintenance or taxes paid out of income for property kept for a life tenant. -/
def upkeep (paidOutOfIncome reasonablePart : Cents) : Cents := min paidOutOfIncome reasonablePart

/-- How an income interest was acquired. -/
inductive Acquisition where
  /-- Created for the beneficiary (by will or settlement): cost nil. -/
  | original
  /-- Bought from the beneficiary who held it, for the price paid. -/
  | purchased (price : Cents)
  /-- Cost set under 128.1 on immigration or emigration. -/
  | migration (cost : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- 106(1.1): the cost of the income interest. -/
def Acquisition.cost : Acquisition → Cents
  | .original => 0
  | .purchased p => p
  | .migration c => c

/-- 106(1): the deduction against income from the interest, from its cost not yet deducted. -/
def deduction (a : Acquisition) (included earlierDeductions : Cents) : Cents := min included (a.cost - earlierDeductions)

/-- 106(1) year by year: the deductions for a run of inclusions. -/
def deductions (a : Acquisition) : Cents → List Cents → List Cents
  | _, [] => []
  | d, i :: is => let x := deduction a i d; x :: deductions a (d + x) is

/-- 106(2)(a): income on disposing of an income interest (not on a 106(3) distribution). -/
def onDisposition (proceeds alreadyIncluded : Cents) (distribution : Bool := false) : Cents :=
  if distribution then 0 else proceeds - alreadyIncluded

def explain (b : Benefit) : Finding :=
  let c := formatCents
  ⟨inclusion b = 0,
    [⟨s!"Benefit of {c b.value}; {c (inclusion b)} is income under 105(1).", "ITA 105(1)"⟩],
    ["the value of the benefit", "what is otherwise included", "the cost base reduction"]⟩

/-! ## Truths -/

/-- A benefit already taxed as trust income is not taxed again. -/
theorem no_double_count (v : Cents) : inclusion { value := v, otherwiseIncluded := v } = 0 := by simp [inclusion]

/-- The inclusion never exceeds the value. -/
theorem inclusion_le (b : Benefit) : inclusion b ≤ b.value := by
  unfold inclusion; exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- An income interest created for the beneficiary has no cost, so nothing to deduct. -/
theorem original_no_deduction (i d : Cents) : deduction .original i d = 0 := by simp [deduction, Acquisition.cost]

/-- The deductions over the years never exceed the price paid. -/
theorem deduction_le_cost (a : Acquisition) (i d : Cents) : deduction a i d ≤ a.cost - d := Nat.min_le_right _ _

/-- A distribution in satisfaction of the interest is not a 106(2) disposition. -/
theorem distribution_not_income (p a : Cents) : onDisposition p a true = 0 := rfl

/-- `explain` concludes nothing is income exactly when nothing is. -/
theorem explain_sound (b : Benefit) : (explain b).conclusion = decide (inclusion b = 0) := rfl

end Canteen.ITA.TrustBenefits
