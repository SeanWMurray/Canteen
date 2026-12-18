import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The overseas employment tax credit (122.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.3.txt`):

**122.3(1)** A resident individual who, for a qualifying period of more than six consecutive months, was employed by a
specified employer (outside a prescribed development assistance program) and performed all or substantially all of
the duties outside Canada on a contract for resource exploration or exploitation, construction, installation,
agricultural or engineering activity or a prescribed activity (or to obtain one) deducts from tax the proportion of the
tax otherwise payable that the lesser of (c) the specified amount × the qualifying days in the year while resident / 365
and (d) the specified percentage of the employment income attributable to those days, is of (e) income (or, if
non-resident at any time, the 114(a) amount) less the 110.6, 111(1)(b), 110(1)(d.2), (d.3), (f) and (g) deductions.
**(1.01)**, **(1.02)** For 2013 to 2015 the specified amount and percentage blend $80,000 and 80% for income from
contracts committed to in writing before March 29, 2012 (A) with $60,000 and 60% (2013), $40,000 and 40% (2014) or
$20,000 and 20% (2015) for the rest (B); from 2016 both are nil. **(1.1)** Income from an incorporated employee's
small service business, or from services provided to a non-arm's-length entity less than 10% owned by residents of
Canada, is excluded. **(2)** A *specified employer* is a person resident in Canada, a partnership more than 10% owned by
residents or corporations they control, or a foreign affiliate of a resident; *tax otherwise payable* is before
sections 120, 120.2, 120.4(2), 121, 126, 127 and 127.4.

Earlier years' amounts are not in the consolidated text and are not encoded. Qualification, the exclusions of (1.1),
incomes and tax are given.
-/

namespace Canteen.ITA.OverseasEmployment

open Canteen

structure Facts where
  year : Nat
  /-- Qualifies under 122.3(1)(a), (b) and is not excluded by (1.1). -/
  qualifies : Bool := true
  /-- Qualifying days in the year while resident. -/
  days : Nat
  /-- The employment income for those days: from grandfathered contracts (A) and the rest (B). -/
  grandfathered : Cents := 0
  other : Cents := 0
  /-- (e): income (or the 114(a) amount) less the listed deductions. -/
  netIncome : Cents
  /-- Tax otherwise payable. -/
  tax : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The phase-out dollar amount and percentage (basis points) for the non-grandfathered income. -/
def phase (year : Nat) : Cents × Nat :=
  if year = 2013 then (6000000, 6000) else if year = 2014 then (4000000, 4000) else if year = 2015 then (2000000, 2000)
  else (0, 0)

def employment (f : Facts) : Cents := f.grandfathered + f.other

/-- 122.3(1.01): the specified amount. -/
def specifiedAmount (f : Facts) : Cents :=
  if 2013 ≤ f.year && f.year ≤ 2015 && employment f > 0 then
    (8000000 * f.grandfathered + (phase f.year).1 * f.other) / employment f
  else 0

/-- 122.3(1.02): the specified percentage, in basis points. -/
def specifiedBp (f : Facts) : Nat :=
  if 2013 ≤ f.year && f.year ≤ 2015 && employment f > 0 then
    (8000 * f.grandfathered + (phase f.year).2 * f.other) / employment f
  else 0

/-- The lesser of (c) and (d). -/
def eligible (f : Facts) : Cents := min (specifiedAmount f * f.days / 365) (specifiedBp f * employment f / 10000)

/-- 122.3(1): the credit. -/
def credit (f : Facts) : Cents :=
  if f.qualifies && f.netIncome > 0 then f.tax * min (eligible f) f.netIncome / f.netIncome else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨credit f > 0,
    [⟨s!"Specified amount {c (specifiedAmount f)}; eligible income {c (eligible f)} of {c f.netIncome}.", "ITA 122.3(1), (1.01), (1.02)"⟩,
      ⟨s!"Credit {c (credit f)}.", "ITA 122.3(1)"⟩],
    ["qualification and the exclusions", "the qualifying days", "employment income and tax"]⟩

/-! ## Truths -/

/-- From 2016 there is no credit. -/
theorem after_2015 (f : Facts) (h : 2016 ≤ f.year) : credit f = 0 := by
  have hs : specifiedAmount f = 0 := by simp [specifiedAmount]; omega
  have hb : specifiedBp f = 0 := by simp [specifiedBp]; omega
  simp [credit, eligible, hs, hb]

/-- The credit never exceeds the tax. -/
theorem credit_le (f : Facts) : credit f ≤ f.tax := by
  unfold credit; split
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.min_le_right _ _))
  · exact Nat.zero_le _

/-- `explain` concludes a credit exactly when there is one. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = decide (credit f > 0) := rfl

end Canteen.ITA.OverseasEmployment
