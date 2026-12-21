import Canteen.ITA.S122_5.GstSpecial

/-!
# The GST/HST credit's one-time payments of 2020 and 2022-23 (122.5(3.001) to (3.003), (4.1) to (4.3))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.5-3.001-3.003-4.1-4.3.txt`):

**122.5(3.001)** An eligible individual who files a return for the 2018 taxation year is deemed to have paid in May 2020
(**(4.1)**, or an earlier month the Minister designates) A − B − C: A the total of $580 for the individual, $580 for a
qualified relation or for a dependant for whom the eligible dependant amount is claimed, $306 for each other qualified
dependant, $306 for a single parent, and for one with neither the lesser of $306 and 2% of income over $9,412; B 5% of
adjusted income over $37,789; C the regular payments under (3) for July 2019, October 2019, January 2020 and April 2020.
**(3.002)**, **(3.003)** One who files a return for the 2021 taxation year is deemed to have paid in October 2022
(**(4.2)**) and again in January 2023 (**(4.3)**) 0.25 × (A − B) − C: A as above with $918 and $483, and 6% of income
over $9,919; B 15% of adjusted income over $39,826; C the regular payment under (3) for that month.

The regular payments under (3) for the months concerned are given: they were computed with amounts for 2019 and 2022
that `GstCredit`, which starts later, does not hold.
-/

namespace Canteen.ITA.GstOneTime

open Canteen Canteen.ITA.GstCredit Canteen.ITA.GstSpecial

/-- 122.5(3.001): the 2020 amounts. -/
def amounts2020 : Amounts := ⟨58000, 30600, 941200, 3778900, 2, 5⟩

/-- 122.5(3.002), (3.003): the 2022-23 amounts. -/
def amounts2022 : Amounts := ⟨91800, 48300, 991900, 3982600, 6, 15⟩

/-- (3.001): the May 2020 payment, on the 2018 return, given the four regular payments from July 2019 to April 2020. -/
def may2020 (f : Facts) (regular : Cents) : Cents :=
  if f.taxationYear = 2018 then annualWith amounts2020 f - regular else 0

/-- (3.002), (3.003): the October 2022 or January 2023 payment, on the 2021 return, given that month's regular
    payment. -/
def payment2022 (f : Facts) (regular : Cents) : Cents :=
  if f.taxationYear = 2021 then annualWith amounts2022 f / 4 - regular else 0

/-- The two 2022-23 payments together. -/
def total2022 (f : Facts) (octRegular janRegular : Cents) : Cents := payment2022 f octRegular + payment2022 f janRegular

def explain (f : Facts) (regular2020 octRegular janRegular : Cents) : Finding :=
  let c := formatCents
  ⟨may2020 f regular2020 + total2022 f octRegular janRegular > 0,
    [⟨s!"May 2020 payment: {c (may2020 f regular2020)}.", "ITA 122.5(3.001), (4.1)"⟩,
     ⟨s!"October 2022 payment: {c (payment2022 f octRegular)}.", "ITA 122.5(3.002), (4.2)"⟩,
     ⟨s!"January 2023 payment: {c (payment2022 f janRegular)}.", "ITA 122.5(3.003), (4.3)"⟩],
    ["eligibility, relations and dependants", "income and adjusted income", "the regular payments for those months"]⟩

/-! ## Truths -/

/-- The 2020 payment is on the 2018 return only. -/
theorem may2020_only (f : Facts) (r : Cents) (h : f.taxationYear ≠ 2018) : may2020 f r = 0 := by
  simp [may2020, h]

/-- The 2022-23 payments are on the 2021 return only. -/
theorem payment2022_only (f : Facts) (r : Cents) (h : f.taxationYear ≠ 2021) : payment2022 f r = 0 := by
  simp [payment2022, h]

/-- A 2022-23 payment never exceeds a quarter of the special annual amount. -/
theorem payment2022_le (f : Facts) (r : Cents) : payment2022 f r ≤ annualWith amounts2022 f / 4 := by
  unfold payment2022
  split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- `explain` concludes a payment is due exactly when one is. -/
theorem explain_sound (f : Facts) (a b c : Cents) :
    (explain f a b c).conclusion = decide (may2020 f a + total2022 f b c > 0) := rfl

end Canteen.ITA.GstOneTime
