import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The Canada training credit (122.91, 118.5(1.2))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-122.91-1-2-4-118.5-1.2.txt`):

**122.91(1)** An individual resident in Canada throughout the year who files a return may claim a refundable credit of up
to the lesser of (a) the training amount limit and (b) half of the year's eligible tuition and examination fees (118.5(1)(a)
and (d), at 100%). **(2)** The training amount limit, for a year after 2019 in which the individual is 26 to 65 at the end of
the year, is the lesser of (i) A + B − C, A last year's limit, B $250 if last year the individual filed, was resident
throughout, had at least $10,000 of working income and employment insurance maternity and parental benefits, and income no
more than the top of the third tax bracket, and C last year's claim; and (ii) $5,000 less all earlier claims. Otherwise it
is nil. **(4)** In the year of death the individual is deemed resident to the end of the year and of the age then reached.

**118.5(1.2)** The tuition tax credit is reduced by the appropriate percentage (15%) of the training credit claimed.

The years are given in order with the previous year's earnings, income and bracket threshold; years before 2020 add
nothing.
-/

namespace Canteen.ITA.TrainingCredit

open Canteen

/-- One taxation year. -/
structure Year where
  year : Nat
  /-- Age at the end of the year. -/
  age : Nat
  residentThroughout : Bool := true
  /-- For B: last year, a return filed and resident throughout. -/
  priorFiledAndResident : Bool := true
  /-- For B: last year's working income plus EI maternity and parental benefits. -/
  priorEarnings : Cents := 0
  /-- For B: last year's income, and the top of last year's third bracket (117(2)(c), indexed). -/
  priorIncome : Cents := 0
  priorThirdBracket : Cents := 0
  /-- Eligible tuition and examination fees (118.5(1)(a), (d)). -/
  tuition : Cents := 0
  /-- The amount claimed, if less than the most allowed. -/
  claim : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- What carries from year to year. -/
structure State where
  /-- Last year's training amount limit (A). -/
  limit : Cents := 0
  /-- Last year's claim (C). -/
  lastClaim : Cents := 0
  /-- All claims so far (D). -/
  claimed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- B: $250 if last year qualified. -/
def accrual (y : Year) : Cents :=
  if y.priorFiledAndResident && decide (1000000 ≤ y.priorEarnings) && decide (y.priorIncome ≤ y.priorThirdBracket)
  then 25000 else 0

def Year.inAge (y : Year) : Bool := 2019 < y.year && 26 ≤ y.age && y.age ≤ 65

/-- 122.91(2): the training amount limit for the year. -/
def limit (s : State) (y : Year) : Cents :=
  if y.inAge then min (s.limit + accrual y - s.lastClaim) (500000 - s.claimed) else 0

/-- 122.91(1): the credit, at most the limit and half the tuition. -/
def credit (s : State) (y : Year) : Cents :=
  if y.residentThroughout then
    let most := min (limit s y) (y.tuition / 2)
    min (y.claim.getD most) most
  else 0

def step (s : State) (y : Year) : State :=
  { limit := limit s y, lastClaim := credit s y, claimed := s.claimed + credit s y }

/-- The credits year by year. -/
def credits : State → List Year → List Cents
  | _, [] => []
  | s, y :: ys => credit s y :: credits (step s y) ys

/-- 118.5(1.2): the tuition credit after the reduction, at 15%. -/
def tuitionCredit (tuition trainingCredit : Cents) : Cents := tuition * 15 / 100 - trainingCredit * 15 / 100

def explain (s : State) (y : Year) : Finding :=
  let c := formatCents
  ⟨credit s y > 0,
    [⟨s!"Training amount limit {c (limit s y)}; credit {c (credit s y)}.", "ITA 122.91(1), (2)"⟩,
      ⟨s!"Tuition credit reduced by {c (credit s y * 15 / 100)}.", "ITA 118.5(1.2)"⟩],
    ["age and residence", "last year's earnings and income", "the tuition fees"]⟩

/-! ## Truths -/

/-- The credit never exceeds half the tuition. -/
theorem credit_le_half (s : State) (y : Year) : credit s y ≤ y.tuition / 2 := by
  unfold credit; split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
  · exact Nat.zero_le _

/-- The credit never exceeds what is left of the $5,000 lifetime limit. -/
theorem credit_le_lifetime (s : State) (y : Year) : credit s y ≤ 500000 - s.claimed := by
  unfold credit; split
  · refine Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_left _ _) ?_)
    unfold limit; split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- So claims never pass $5,000 in total. -/
theorem lifetime (s : State) (y : Year) (h : s.claimed ≤ 500000) : (step s y).claimed ≤ 500000 := by
  have key : ∀ a b c : Nat, a ≤ c → b ≤ c - a → a + b ≤ c := by intro a b c; omega
  exact key _ _ _ h (credit_le_lifetime s y)

/-- At 66 or older there is no limit. -/
theorem too_old (s : State) (y : Year) (h : 66 ≤ y.age) : limit s y = 0 := by
  have : y.inAge = false := by simp [Year.inAge]; omega
  simp [limit, this]

/-- At most $250 accrues each year. -/
theorem accrual_le (y : Year) : accrual y ≤ 25000 := by
  unfold accrual; split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- `explain` concludes a credit is claimed exactly when one is. -/
theorem explain_sound (s : State) (y : Year) : (explain s y).conclusion = decide (credit s y > 0) := rfl

end Canteen.ITA.TrainingCredit
