import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Employer reimbursement of a housing loss (6(19) to (23))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-6-19-23.txt`):

**6(19)** An amount paid, because of an office or employment, to or for the taxpayer or a non-arm's length person in
respect of a housing loss other than an eligible housing loss is a benefit under 6(1)(a) when paid. **(20)** For an
eligible housing loss, an amount paid in a year is a benefit only to the extent that (a) half of the excess of the total
so paid in the year and earlier years over $15,000 exceeds (b) the amounts already included for the loss in earlier
years. **(21)** A housing loss on a residence at a time is the excess of the greater of (a) its adjusted cost base to
the taxpayer (or a non-arm's length owner) and (b) its highest fair market value in the six months ending then, over
(c) the lesser of its proceeds and that fair market value, if it is sold before the end of the first year that begins
after then, or (d) otherwise its fair market value then. **(22)** An eligible housing loss is a housing loss in respect
of an eligible relocation of the taxpayer or a non-arm's length person, on one residence designated for the
relocation. **(23)** For greater certainty, an amount paid or assistance given because of an individual's office or
employment for the cost, financing, use or right to use of a residence is a benefit from the office or employment.

Values, the sale and whether the move is an eligible relocation (248(1)) are given.
-/

namespace Canteen.ITA.HousingLoss

open Canteen

structure Residence where
  acb : Cents
  /-- (21)(b): the highest fair market value in the six months ending at the time. -/
  highestRecentValue : Cents
  /-- The fair market value at the time. -/
  value : Cents
  /-- (21)(c): proceeds, if sold before the end of the first taxation year that begins after the time. -/
  soldFor : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- 6(21): the housing loss. -/
def housingLoss (r : Residence) : Cents :=
  let base := max r.acb r.highestRecentValue
  match r.soldFor with
  | some p => base - min p r.value
  | none => base - r.value

structure Reimbursement where
  /-- (22): the loss is in respect of an eligible relocation, on the residence designated for it. -/
  eligible : Bool
  /-- Amounts paid for the loss in earlier taxation years. -/
  paidBefore : Cents := 0
  /-- Amounts paid for the loss in this taxation year. -/
  paidNow : Cents
  /-- (20)(b): amounts included for the loss in earlier taxation years. -/
  includedBefore : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 6(19), (20): the benefit for the year. -/
def benefit (x : Reimbursement) : Cents :=
  if x.eligible then min x.paidNow ((x.paidBefore + x.paidNow - 1500000) / 2 - x.includedBefore)
  else x.paidNow

def explain (x : Reimbursement) : Finding :=
  let c := formatCents
  ⟨benefit x > 0,
    [⟨if x.eligible then
        s!"An eligible housing loss: half of the {c (x.paidBefore + x.paidNow)} paid so far over $15,000, less {c x.includedBefore} already included."
      else "Not an eligible housing loss: every amount paid is a benefit.",
      if x.eligible then "ITA 6(20), (22)" else "ITA 6(19)"⟩,
     ⟨s!"Benefit {c (benefit x)} of the {c x.paidNow} paid this year.", "ITA 6(1)(a)"⟩],
    ["whether the move is an eligible relocation", "the residence's values"]⟩

/-! ## Truths -/

/-- The benefit never exceeds what was paid in the year. -/
theorem benefit_le (x : Reimbursement) : benefit x ≤ x.paidNow := by
  unfold benefit; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- For an eligible loss, the first $15,000 in all is never taxed. -/
theorem first_15000 (x : Reimbursement) (he : x.eligible = true) (h : x.paidBefore + x.paidNow ≤ 1500000) :
    benefit x = 0 := by
  have key : ∀ t : Nat, t ≤ 1500000 → (t - 1500000) / 2 = 0 := by intro t h; omega
  simp [benefit, he, key _ h]

/-- An eligible loss is never taxed more than an ineligible one. -/
theorem eligible_le (x : Reimbursement) : benefit { x with eligible := true } ≤ benefit { x with eligible := false } := by
  simp only [benefit]; exact Nat.min_le_left _ _

/-- A housing loss never exceeds the greater of cost and recent value. -/
theorem loss_le (r : Residence) : housingLoss r ≤ max r.acb r.highestRecentValue := by
  unfold housingLoss; split <;> exact Nat.sub_le _ _

/-- `explain` concludes a benefit exactly when there is one. -/
theorem explain_sound (x : Reimbursement) : (explain x).conclusion = decide (benefit x > 0) := rfl

end Canteen.ITA.HousingLoss
