import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Foreign exploration and development expenses incurred before 2001: the 66(4) deduction

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66-4.txt`):

**66(4)** A taxpayer resident in Canada throughout the year may deduct the lesser of (a) its foreign exploration and
development expenses incurred before the year's end, while resident and after it last became resident, less (ii) those
deductible in earlier years and (iii) the 80(8) reductions, and (b) the greater of (i) what it claims, up to 10% of
(a), and (ii) its income for the year (before this and 66.21(4)) reasonably attributable to producing petroleum, natural
gas or minerals from wells and mines outside Canada, plus its royalties from them, plus, for each foreign resource
property disposed of, the 59(1) inclusion less the part of its 66.7(2) deduction for that property that did not reduce
the production and royalty amounts.

Foreign exploration and development expenses are those incurred before 2001 (66(15)); later foreign resource expenses
are in `ForeignResource` (66.21). The amounts are given; 10% is rounded down.
-/

namespace Canteen.ITA.ForeignExplorationDeduction

open Canteen

structure Disposition where
  /-- 59(1): the amount included on disposing of the foreign resource property. -/
  included : Cents
  /-- The part of the 66.7(2) deduction for the property that did not reduce the production or royalty amounts. -/
  successorPart : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  residentThroughout : Bool := true
  /-- (a)(i): the expenses incurred before the year's end, while resident and after last becoming resident. -/
  expenses : Cents
  /-- (a)(ii), (iii): those deductible in earlier years, and the 80(8) reductions. -/
  deductedBefore : Cents := 0
  reductions80_8 : Cents := 0
  /-- (b)(i): the amount claimed. -/
  claim : Cents := 0
  /-- (b)(ii)(A), (B): foreign production income and foreign resource royalties. -/
  productionIncome : Cents := 0
  royalties : Cents := 0
  dispositions : List Disposition := []
  deriving Repr, DecidableEq, Inhabited

/-- (a): the undeducted balance. -/
def balance (f : Facts) : Cents := f.expenses - (f.deductedBefore + f.reductions80_8)

/-- (b)(ii): the foreign resource income base. -/
def incomeBase (f : Facts) : Cents :=
  f.productionIncome + f.royalties + (f.dispositions.map fun d => d.included - d.successorPart).sum

/-- (b): the greater of the claim (up to 10% of the balance) and the income base. -/
def limit (f : Facts) : Cents := max (min f.claim (balance f / 10)) (incomeBase f)

def deduction (f : Facts) : Cents := if f.residentThroughout then min (balance f) (limit f) else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [
    ⟨s!"Undeducted foreign exploration and development expenses {c (balance f)}; foreign resource income " ++
      s!"{c (incomeBase f)}: {c (deduction f)} may be deducted.", "ITA 66(4)"⟩], []⟩

/-! ## Truths -/

theorem deduction_le (f : Facts) : deduction f ≤ balance f := by
  unfold deduction; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- With no foreign resource income, at most 10% of the balance. -/
theorem no_income_tenth (f : Facts) (h : incomeBase f = 0) : deduction f ≤ balance f / 10 := by
  unfold deduction limit; rw [h]
  split
  · exact Nat.le_trans (Nat.min_le_right _ _) (by simp [Nat.min_le_right])
  · exact Nat.zero_le _

end Canteen.ITA.ForeignExplorationDeduction
