import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The 2025 denial for qualified small business corporation share and farm or fishing gains realized before June 25,
# 2024 through a partnership or trust with a straddling year: 110.6(32), (33)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.6-32-33.txt`):

**110.6(32)** (33) applies to an individual for 2025 if (a) the individual has taxable capital gains for the year from
dispositions, before June 25, 2024, of qualified small business corporation shares or qualified farm or fishing
property by a partnership whose fiscal period, or a trust whose year, begins before June 25, 2024 and ends after 2024,
and (b) those gains exceed the 110.6(2)(a) amount computed with $522,145 in place of $625,000 (the *denied excess*).
**(33)** No 110.6(2) to (2.2) deduction for those gains to the extent of the denied excess.

The (A + B + C + D) of 110.6(2)(a) (earlier deductions) is given, and E is taken as 1.
-/

namespace Canteen.ITA.FlowThroughGains2025

open Canteen

structure Facts where
  /-- (a): taxable capital gains for 2025 from the pre-June 25, 2024 dispositions by straddling partnerships and
  trusts. -/
  flowThroughGains : Cents
  /-- (A + B + C + D) of 110.6(2)(a): earlier deductions. -/
  earlierDeductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 110.6(2)(a) at $522,145. -/
def Facts.oldRoom (f : Facts) : Cents := 522145_00 - f.earlierDeductions

/-- (32)(b): the denied excess. -/
def Facts.deniedExcess (f : Facts) : Cents := f.flowThroughGains - f.oldRoom

/-- (33): the deduction allowed, given what 110.6(2) to (2.2) would otherwise allow for those gains. -/
def Facts.allowed (f : Facts) (otherwise : Cents) : Cents := min otherwise (f.flowThroughGains - f.deniedExcess)

theorem allowed_le (f : Facts) (o : Cents) : f.allowed o ≤ o := Nat.min_le_left _ _

theorem allowed_le_old (f : Facts) (o : Cents) : f.allowed o ≤ f.oldRoom := by
  unfold Facts.allowed Facts.deniedExcess
  refine Nat.le_trans (Nat.min_le_right _ _) ?_
  by_cases h : f.flowThroughGains ≤ f.oldRoom
  · rw [Nat.sub_eq_zero_of_le h, Nat.sub_zero]; exact h
  · rw [Nat.sub_sub_self (Nat.le_of_lt (Nat.not_le.mp h))]; exact Nat.le_refl _

def explain (f : Facts) (otherwise : Cents) : Finding :=
  ⟨decide (0 < f.deniedExcess),
    [⟨s!"Denied excess {formatCents f.deniedExcess}; deduction allowed {formatCents (f.allowed otherwise)}.",
      "ITA 110.6(32), (33)"⟩], []⟩

end Canteen.ITA.FlowThroughGains2025
