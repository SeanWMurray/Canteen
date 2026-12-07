import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The capital gains exemption: the overall cap, residence, non-resident periods, reserves and NISA accounts: 110.6(1.1),
# (4), (5), (13), (31)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.6-1.1-4-5-13-31.txt`):

**110.6(1.1)** A NISA account's value is nil for the qualified small business corporation share and family farm or
fishing corporation share tests. **(4)** The year's total deduction is at most the (2)(a) formula amount plus the (2.2)
amount. **(5)** An individual resident at any time in a year, and throughout the year before or after, is resident
throughout it for the deduction. **(13)** Paragraph 3(b) gains for a non-resident period are nil. **(31)** If a year's
income includes a 40(1)(a)(ii) reserve inclusion from an earlier disposition of qualifying property, the year's
deduction is reduced by the excess of the deductions for this and earlier years over what they would have been had no
reserve been claimed and the full deductions been taken each year (so reserves cannot be used to reach a later, higher
limit).

The amounts are given.
-/

namespace Canteen.ITA.ExemptionLimits

open Canteen

/-- (1.1): the value of a corporation's assets for the share tests, the NISA account counting as nil. -/
def assetsForTests (assets nisaAccount : Cents) : Cents := assets - nisaAccount

/-- (4): the year's total deduction, capped at the (2)(a) amount plus the (2.2) amount. -/
def totalDeduction (claimed formulaA amount2_2 : Cents) : Cents := min claimed (formulaA + amount2_2)

/-- (5): resident throughout the year for the deduction. -/
def residentThroughout (residentAtSomeTime throughoutBefore throughoutAfter : Bool) : Bool :=
  residentAtSomeTime && (throughoutBefore || throughoutAfter)

/-- (13): the 3(b) amount counted: nil for a non-resident period. -/
def gainsCounted (gains : Cents) (nonResidentPeriod : Bool) : Cents := if nonResidentPeriod then 0 else gains

/-- (31): the year's deduction after the reserve rule: less (A − B), A being the deductions for this and earlier years
and B what they would have been without reserves and with full claims. -/
def afterReserveRule (deduction totalWithReserves totalWithoutReserves : Cents) (reserveInclusion : Bool) : Cents :=
  if reserveInclusion then deduction - (totalWithReserves - totalWithoutReserves) else deduction

theorem total_le (c a b : Cents) : totalDeduction c a b ≤ c := Nat.min_le_left _ _

theorem reserve_le (d a b : Cents) (r : Bool) : afterReserveRule d a b r ≤ d := by
  unfold afterReserveRule; split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

def explain (d a b : Cents) (r : Bool) : Finding :=
  ⟨true, [⟨s!"The capital gains deduction for the year is {formatCents (afterReserveRule d a b r)}.", "ITA 110.6(31)"⟩], []⟩

end Canteen.ITA.ExemptionLimits
