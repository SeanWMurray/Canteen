import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The trust deduction of a trust deemed resident in Canada (104(7.01))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-104-7.01.txt`):

**104(7.01)** For a trust deemed resident in Canada by 94(3), the 104(6) deduction is limited to the amount otherwise
deductible less (b)(i) its section 210 designated income payable in the year to non-resident beneficiaries, and (ii) for
each other amount paid or credited to the trust that would have attracted Part XIII tax but for 94(3)(a)(viii), 212(2)(b)
and sections 216 and 217, and that becomes payable to a non-resident beneficiary, that amount times 0.35 where the
beneficiary is shown to be resident in a treaty country limiting Canada's tax on it, and 0.6 otherwise.

The amounts and the treaty status are given.
-/

namespace Canteen.ITA.DeemedResidentTrusts

open Canteen

structure Flow where
  /-- A: the amount paid or credited to the trust and payable to a non-resident beneficiary. -/
  amount : Cents
  /-- B: the beneficiary is shown to live in a treaty country limiting Canada's tax. -/
  treaty : Bool
  deriving Repr, DecidableEq, Inhabited

/-- A × B. -/
def grossUp (f : Flow) : Cents := if f.treaty then f.amount * 35 / 100 else f.amount * 60 / 100

/-- (b): the reduction. -/
def reduction (designatedToNonResidents : Cents) (fs : List Flow) : Cents :=
  designatedToNonResidents + (fs.map grossUp).sum

/-- 104(7.01): the maximum 104(6) deduction. -/
def maxDeduction (otherwise designatedToNonResidents : Cents) (fs : List Flow) : Cents :=
  otherwise - reduction designatedToNonResidents fs

def explain (otherwise d : Cents) (fs : List Flow) : Finding :=
  let c := formatCents
  ⟨maxDeduction otherwise d fs < otherwise,
    [⟨s!"Otherwise deductible {c otherwise}; reduced by {c (reduction d fs)} for income flowing to non-residents.",
      "ITA 104(7.01)(a), (b)"⟩,
     ⟨s!"Maximum deduction {c (maxDeduction otherwise d fs)}.", "ITA 104(7.01)"⟩],
    ["the trust is deemed resident by 94(3)", "the amounts and the beneficiaries' treaty status"]⟩

/-! ## Truths -/

/-- The deduction is never more than it would otherwise be. -/
theorem le_otherwise (o d : Cents) (fs : List Flow) : maxDeduction o d fs ≤ o := Nat.sub_le _ _

/-- A treaty beneficiary's flow reduces the deduction less than a non-treaty one's. -/
theorem treaty_le (a : Cents) : grossUp ⟨a, true⟩ ≤ grossUp ⟨a, false⟩ := by
  simp only [grossUp]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))

/-- With no non-resident beneficiaries, nothing changes. -/
theorem no_non_residents (o : Cents) : maxDeduction o 0 [] = o := by simp [maxDeduction, reduction]

/-- `explain` concludes a reduction exactly when the limit bites. -/
theorem explain_sound (o d : Cents) (fs : List Flow) :
    (explain o d fs).conclusion = decide (maxDeduction o d fs < o) := rfl

end Canteen.ITA.DeemedResidentTrusts
