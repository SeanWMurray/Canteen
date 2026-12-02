import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.45 and subsections 127.46(2), (6), (7): the clean technology investment tax credit and labour requirements

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.45-127.46.txt`):

**127.45(1), (2)** A qualifying taxpayer (a taxable Canadian corporation or a REIT) filing the prescribed form is deemed to
have paid the specified percentage of the capital cost of clean technology property acquired (available for use, (4))
in the year: 30% from March 28, 2023 to 2033, 15% in 2034, then nil. **(5)** The capital cost excludes amounts already
claimed under this or another clean economy credit, section 21 interest and preliminary work, ignores 13(7.1), (7.4),
and is reduced by government and non-government assistance. **(6)** The credit is treated as deducted from tax (so it
reduces the capital cost, 13(7.1)). **(10)** Not for tax shelter investments. **(11), (12)** If within 10 years the
property is converted to another use, exported or disposed of, the lesser of the credit and the credit × B/C is added to
tax (B the proceeds, or the value if not at arm's length or converted or exported; C the capital cost); **(13)** not on a
transfer to a related taxable Canadian corporation for which it would be clean technology property.

**127.46(2)** The rate is the reduced rate (10 points less) unless the claimant elects to meet the prevailing wage and
apprenticeship requirements; then **(6)** $20 a day for each covered worker not paid the prevailing wage, and **(7)** $50
for each apprentice hour short of 10%, are added to tax.

The capital cost, assistance, dates (by year) and labour facts are given. Percentages are rounded down to the cent.
-/

namespace Canteen.ITA.CleanTechnology

/-- 127.45(1) "specified percentage", in percent, by the calendar year the property is acquired (`afterMarch2023`: 2023
property acquired from March 28). -/
def rate (year : Nat) (afterMarch2023 : Bool := true) : Nat :=
  if year < 2023 then 0 else if year == 2023 && !afterMarch2023 then 0 else if year ≤ 2033 then 30 else if year == 2034 then 15 else 0

structure Property where
  year : Nat
  afterMarch2023 : Bool := true
  capitalCost : Cents
  /-- (5)(a), (b.1): amounts excluded, and assistance. -/
  excluded : Cents := 0
  assistance : Cents := 0
  /-- 127.46(2): the labour requirements elected. -/
  labourElected : Bool := true
  /-- (10): a tax shelter investment. -/
  taxShelter : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (5): the capital cost that earns the credit. -/
def Property.base (p : Property) : Cents := p.capitalCost - (p.excluded + p.assistance)

/-- 127.46(2): the rate after the labour election (10 points less without it). -/
def Property.appliedRate (p : Property) : Nat :=
  let r := rate p.year p.afterMarch2023
  if p.labourElected then r else r - 10

/-- 127.45(2): the credit. -/
def Property.credit (p : Property) : Cents := if p.taxShelter then 0 else p.appliedRate * p.base / 100

/-- 127.45(12): the recapture on a disposition (or conversion or export) for `b` (the proceeds, or the value). -/
def recapture (credit b capitalCost : Cents) (relatedTransfer : Bool := false) : Cents :=
  if relatedTransfer || capitalCost = 0 then 0 else min credit (credit * b / capitalCost)

/-- 127.46(6), (7): the additions to tax where the requirements, elected, are not met. -/
def labourPenalty (unpaidWorkerDays shortApprenticeHours : Nat) : Cents := 2000 * unpaidWorkerDays + 5000 * shortApprenticeHours

def explain (p : Property) : Finding :=
  let c := formatCents
  ⟨p.credit > 0, [⟨s!"{p.appliedRate}% of {c p.base}: {c p.credit}.", "ITA 127.45(1), (2), (5); 127.46(2)"⟩], []⟩

/-! ## Truths -/

theorem rate_le (y : Nat) (b : Bool) : rate y b ≤ 30 := by
  unfold rate
  by_cases h1 : y < 2023
  · simp [h1]
  · by_cases h2 : (y == 2023 && !b) = true
    · simp [h1, h2]
    · by_cases h3 : y ≤ 2033
      · simp [h1, h2, h3]
      · by_cases h4 : (y == 2034) = true <;> simp [h1, h2, h3, h4]

/-- At most 30% of the capital cost. -/
theorem credit_le (p : Property) : p.credit ≤ 30 * p.capitalCost / 100 := by
  unfold Property.credit; split
  · exact Nat.zero_le _
  · have hr : p.appliedRate ≤ 30 := by
      unfold Property.appliedRate; simp only; split
      · exact rate_le _ _
      · exact Nat.le_trans (Nat.sub_le _ _) (rate_le _ _)
    exact Nat.div_le_div_right (Nat.mul_le_mul hr (Nat.sub_le _ _))

/-- 127.46(2): without the labour election, 20%. -/
theorem reduced (p : Property) (h : p.labourElected = false) (hy : 2024 ≤ p.year) (hy2 : p.year ≤ 2033) : p.appliedRate = 20 := by
  have h1 : ¬ p.year < 2023 := by omega
  have h2 : (p.year == 2023) = false := by simp; omega
  simp [Property.appliedRate, rate, h, h1, h2, hy2]

/-- (12): never more recaptured than the credit. -/
theorem recapture_le (c b k : Cents) (r : Bool) : recapture c b k r ≤ c := by
  unfold recapture; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

end Canteen.ITA.CleanTechnology
