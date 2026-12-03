import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.49 and subsections 127.47(3), (4.1): the clean technology manufacturing credit, and one credit per property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.49-127.47.txt`):

**127.49(1), (2)** A taxable Canadian corporation filing the prescribed form is deemed to have paid the specified
percentage of the capital cost of CTM property (machinery and equipment used in clean technology manufacturing or
critical mineral processing) acquired in the year: 30% from 2024 to 2031, 20% in 2032, 10% in 2033, 5% in 2034, nil
after. **(9)** An amount unpaid 180 days after the year end counts when paid. **(10)** Not for tax shelter investments.
**(11), (12)** On a disposition, conversion or export within 10 years, the lesser of the credit and the credit × B/C is
added to tax (B the proceeds at arm's length, otherwise the value; C the capital cost).

**Each clean economy credit** (127.44, 127.45, 127.48, 127.49, 127.491) excludes capital cost on which another was claimed,
so a property earns only one (**127.47(4.1)**: a partnership's member gets only one, except CCUS with clean hydrogen).
**127.47(3)** A limited partner's clean economy credits from a partnership are capped at its at-risk amount.

The capital cost (net of assistance), year and amounts are given. Percentages are rounded down to the cent.
-/

namespace Canteen.ITA.CleanManufacturing

/-- 127.49(1) "specified percentage", in percent, by the calendar year acquired. -/
def rate (year : Nat) : Nat :=
  if year < 2024 then 0 else if year ≤ 2031 then 30 else if year == 2032 then 20 else if year == 2033 then 10
  else if year == 2034 then 5 else 0

structure Property where
  year : Nat
  capitalCost : Cents
  taxShelter : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 127.49(2): the credit. -/
def Property.credit (p : Property) : Cents := if p.taxShelter then 0 else rate p.year * p.capitalCost / 100

/-- (12): the recapture. -/
def recapture (credit b capitalCost : Cents) : Cents :=
  if capitalCost = 0 then 0 else min credit (credit * b / capitalCost)

/-- One credit per property: the taxpayer claims the best of those available (and the others' capital cost is then
excluded). -/
def best (available : List Cents) : Cents := available.foldl max 0

/-- 127.47(3): a limited partner's credits from the partnership, capped at its at-risk amount. -/
def limitedPartnerCap (credits atRisk : Cents) : Cents := min credits atRisk

def explain (p : Property) : Finding :=
  ⟨p.credit > 0, [⟨s!"{rate p.year}% of {formatCents p.capitalCost}: {formatCents p.credit}.", "ITA 127.49(1), (2)"⟩], []⟩

/-! ## Truths -/

theorem rate_le (y : Nat) : rate y ≤ 30 := by
  unfold rate
  by_cases h1 : y < 2024
  · simp [h1]
  · by_cases h2 : y ≤ 2031
    · simp [h1, h2]
    · by_cases h3 : (y == 2032) = true
      · simp [h1, h2, h3]
      · by_cases h4 : (y == 2033) = true
        · simp [h1, h2, h3, h4]
        · by_cases h5 : (y == 2034) = true <;> simp [h1, h2, h3, h4, h5]

/-- At most 30% of the capital cost. -/
theorem credit_le (p : Property) : p.credit ≤ 30 * p.capitalCost / 100 := by
  unfold Property.credit; split
  · exact Nat.zero_le _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (rate_le _))

/-- (12): never more recaptured than the credit. -/
theorem recapture_le (c b k : Cents) : recapture c b k ≤ c := by
  unfold recapture; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

theorem best_ge : ∀ (acc : Cents) (xs : List Cents) (x : Cents), x ∈ xs → x ≤ xs.foldl max acc
  | acc, [], _, h => by simp at h
  | acc, y :: ys, x, h => by
    simp only [List.foldl_cons]
    rcases List.mem_cons.mp h with rfl | h'
    · exact Nat.le_trans (Nat.le_max_right acc x) (foldl_ge _ _)
    · exact best_ge _ ys x h'
where
  foldl_ge : ∀ (a : Cents) (zs : List Cents), a ≤ zs.foldl max a
    | _, [] => Nat.le_refl _
    | a, z :: zs => Nat.le_trans (Nat.le_max_left a z) (foldl_ge _ zs)

/-- One credit per property: the best is at least each one available. -/
theorem best_is_best (xs : List Cents) (x : Cents) (h : x ∈ xs) : x ≤ best xs := best_ge 0 xs x h

/-- 127.47(3): never more than the at-risk amount. -/
theorem capped (c a : Cents) : limitedPartnerCap c a ≤ a := Nat.min_le_right _ _

end Canteen.ITA.CleanManufacturing
