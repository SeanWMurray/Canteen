import Canteen.ITA.S38.CapitalGains

/-!
# Subsections 110.6(2.2) and (2.3): the additional capital gains deduction for 2024

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.6-2.2-2.3.txt`):

**110.6(2.2)** An individual (not a trust) resident in Canada throughout the year that includes June 25, 2024 who in
that year, on or after June 25, 2024, disposed of qualified small business corporation shares or qualified farm or
fishing property may deduct up to the least of (a) $116,582, (b) the cumulative gains limit less the year's 110.6(2) and
(2.1) deductions, (c) the annual gains limit less those deductions, and (d) the 3(b) amount from those properties
disposed of on or after June 25, 2024. **(2.3)** Only if the maximum has been claimed under (2) and (2.1).

Amounts are in half-cents, as in `CapitalGainsDeduction`; the limits and the year's other deductions are given (from it).
-/

namespace Canteen.ITA.Additional2024

open CapitalGains (HalfCents formatHalfCents)

structure Facts where
  /-- Resident in Canada throughout the year that includes June 25, 2024, and not a trust. -/
  eligible : Bool := true
  /-- (b): the cumulative gains limit at the end of the year; (c) the annual gains limit. -/
  cumulativeGainsLimit : HalfCents
  annualGainsLimit : HalfCents
  /-- The year's 110.6(2) and (2.1) deductions, and whether each was the maximum ((2.3)). -/
  deducted : HalfCents
  claimedMaximum : Bool := true
  /-- (d): the 3(b) amount from qualified shares and farm or fishing property disposed of on or after June 25, 2024. -/
  qualifyingAfter : HalfCents
  deriving Repr, DecidableEq, Inhabited

/-- (a): $116,582, in half-cents. -/
def cap : HalfCents := 2 * 11658200

/-- 110.6(2.2), (2.3): the most that may be deducted. -/
def limit (f : Facts) : HalfCents :=
  if !f.eligible || !f.claimedMaximum then 0
  else min cap (min (f.cumulativeGainsLimit - f.deducted) (min (f.annualGainsLimit - f.deducted) f.qualifyingAfter))

def explain (f : Facts) : Finding :=
  ⟨limit f > 0, [⟨s!"The additional 2024 deduction: up to {formatHalfCents (limit f)}.", "ITA 110.6(2.2), (2.3)"⟩], []⟩

/-! ## Truths -/

theorem limit_le_cap (f : Facts) : limit f ≤ cap := by
  unfold limit; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- (2.3): nothing unless the regular deduction is claimed in full. -/
theorem needs_maximum (f : Facts) (h : f.claimedMaximum = false) : limit f = 0 := by simp [limit, h]

end Canteen.ITA.Additional2024
