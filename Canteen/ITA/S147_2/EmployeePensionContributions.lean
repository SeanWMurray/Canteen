import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# An employee's contributions to a registered pension plan (147.2(4), (6), 8(1)(m))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.2-4-6-8-1-m.txt`):

**8(1)(m)** An employee deducts the RPP contributions 147.2(4) makes deductible. **147.2(4)** An individual deducts
(a) contributions (other than prescribed ones) made in the year for service after 1989 or as prescribed eligible
contributions, as the plan is registered, or under 147.1(20); plus (b) for past service before 1990 while not a
contributor, the least of (i) such contributions made in the year or earlier and not yet deducted, (ii) $3,500, and
(iii) $3,500 times the number of those pre-1990 years (Y) less the amounts deducted for them before (Z); plus (c) for
other pre-1990 past service, the lesser of (i) such contributions not yet deducted and (ii) $3,500 less the (a) and (b)
deductions for the year. **147.2(6)** In the year of death and the year before, (b) is read without the $3,500 limit
and (c) without its limit.

The contributions, the pre-1990 years and the earlier deductions are given. Subsection (5), for teachers' years ending
from 1991 to 1994, is spent and left out.
-/

namespace Canteen.ITA.EmployeePensionContributions

open Canteen

structure Contributions where
  /-- (a): contributions for service after 1989, prescribed eligible contributions and 147.1(20) amounts. -/
  current : Cents
  /-- (b)(i): contributions for pre-1990 years while not a contributor, not yet deducted. -/
  pastNonContributor : Cents := 0
  /-- (b)(iii) Y: the number of those pre-1990 years. -/
  years : Nat := 0
  /-- (b)(iii) Z: the amounts deducted for them in earlier years. -/
  deductedBefore : Cents := 0
  /-- (c)(i): other contributions for pre-1990 service, not yet deducted. -/
  pastContributor : Cents := 0
  /-- (6): the individual died in the year or the next year. -/
  death : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 147.2(4)(b), with (6)(a). -/
def partB (c : Contributions) : Cents :=
  if c.death then min c.pastNonContributor (350000 * c.years - c.deductedBefore)
  else min (min c.pastNonContributor 350000) (350000 * c.years - c.deductedBefore)

/-- 147.2(4)(c), with (6)(b). -/
def partC (c : Contributions) : Cents :=
  if c.death then c.pastContributor else min c.pastContributor (350000 - (c.current + partB c))

/-- 147.2(4): the deduction. -/
def deduction (c : Contributions) : Cents := c.current + partB c + partC c

def explain (c : Contributions) : Finding :=
  let f := formatCents
  ⟨deduction c > 0,
    [⟨s!"Current service contributions {f c.current}.", "ITA 147.2(4)(a)"⟩,
     ⟨s!"Pre-1990 service while not a contributor {f (partB c)}; other pre-1990 service {f (partC c)}.",
      if c.death then "ITA 147.2(4)(b), (c), (6)" else "ITA 147.2(4)(b), (c)"⟩,
     ⟨s!"Deducted {f (deduction c)}.", "ITA 8(1)(m)"⟩],
    ["the contributions and the service they are for", "earlier deductions"]⟩

/-! ## Truths -/

/-- Contributions for current service are always fully deductible. -/
theorem current_ge (c : Contributions) : c.current ≤ deduction c :=
  Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)

/-- While living, at most $3,500 a year is deducted for pre-1990 service while not a contributor. -/
theorem part_b_le (c : Contributions) (h : c.death = false) : partB c ≤ 350000 := by
  simp only [partB, h]
  exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)

/-- While living, other pre-1990 service gives nothing once current contributions reach $3,500. -/
theorem part_c_zero (c : Contributions) (h : c.death = false) (hc : 350000 ≤ c.current) : partC c = 0 := by
  have key : ∀ p a b : Nat, 350000 ≤ a → min p (350000 - (a + b)) = 0 := by intro p a b h; omega
  simp only [partC, h]; exact key _ _ _ hc

/-- Death never reduces the deduction. -/
theorem death_ge (c : Contributions) : deduction { c with death := false } ≤ deduction { c with death := true } := by
  simp only [deduction, partB, partC]
  apply Nat.add_le_add
  · apply Nat.add_le_add (Nat.le_refl _)
    exact Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _), Nat.min_le_right _ _⟩
  · exact Nat.min_le_left _ _

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (c : Contributions) : (explain c).conclusion = decide (deduction c > 0) := rfl

end Canteen.ITA.EmployeePensionContributions
