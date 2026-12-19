import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part-time employees' travel allowances and emergency volunteers' exemption (81(3.1), (4))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-81-3.1-4.txt`):

**81(3.1)** An individual's income excludes a reasonable allowance or reimbursement from an arm's length employer for
travel to and from part-time employment (not travel in performing the duties) if, throughout the period, (a) (i) the
individual had other employment or carried on a business, or (ii) the employer is a designated educational
institution and the duties were teaching in Canada as a professor or teacher; and (b) the duties were performed at
least 80 km from the individual's ordinary residence and, under (a)(i), from the place of the other employment or
business. **81(4)** An individual paid by a government, municipality or public authority for volunteer duties as an
ambulance technician, firefighter, or search and rescue or emergency volunteer, and (if the Minister asks) certified
as not otherwise employed by it in such duties, excludes the lesser of $1,000 and those amounts, unless claiming the
118.06 or 118.07 credit for the year.

Arm's length dealing, reasonableness, distances and certification are given.
-/

namespace Canteen.ITA.VolunteerAndTravel

open Canteen

inductive Basis where
  /-- (a)(i): other employment or a business throughout the period. -/
  | otherWork (kmFromOtherWork : Nat)
  /-- (a)(ii): teaching for a designated educational institution. -/
  | teaching
  /-- Neither. -/
  | none
  deriving Repr, DecidableEq, Inhabited

structure PartTimeTravel where
  allowance : Cents
  armsLength : Bool := true
  reasonable : Bool := true
  basis : Basis
  /-- (b): kilometres between the duties and the ordinary residence. -/
  kmFromHome : Nat
  deriving Repr, DecidableEq, Inhabited

/-- 81(3.1): the allowance is excluded. -/
def travelExcluded (t : PartTimeTravel) : Bool :=
  t.armsLength && t.reasonable && decide (80 ≤ t.kmFromHome) &&
    match t.basis with
    | .otherWork k => decide (80 ≤ k)
    | .teaching => true
    | .none => false

/-- The allowance included in income. -/
def travelIncluded (t : PartTimeTravel) : Cents := if travelExcluded t then 0 else t.allowance

structure Volunteer where
  /-- (a): amounts from the government, municipality or public authority for volunteer emergency duties. -/
  amounts : Cents
  /-- (b): not otherwise employed by it in such duties (certified if asked). -/
  onlyVolunteer : Bool := true
  /-- Claims the 118.06 or 118.07 credit instead. -/
  claimsCredit : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 81(4): the amount excluded. -/
def volunteerExclusion (v : Volunteer) : Cents :=
  if v.onlyVolunteer && !v.claimsCredit then min 100000 v.amounts else 0

def explain (v : Volunteer) : Finding :=
  let f := formatCents
  ⟨volunteerExclusion v > 0,
    [⟨if v.claimsCredit then "The volunteer claims the 118.06 or 118.07 credit instead."
      else s!"Of {f v.amounts} for volunteer emergency duties, {f (volunteerExclusion v)} is excluded.", "ITA 81(4)"⟩],
    ["the nature of the duties", "the employer's certification"]⟩

/-! ## Truths -/

/-- Never more than $1,000 is excluded. -/
theorem volunteer_le (v : Volunteer) : volunteerExclusion v ≤ 100000 := by
  unfold volunteerExclusion; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Claiming the credit gives up the exclusion. -/
theorem credit_instead (v : Volunteer) (h : v.claimsCredit = true) : volunteerExclusion v = 0 := by
  simp [volunteerExclusion, h]

/-- Part-time work within 80 km of home never qualifies. -/
theorem near_home (t : PartTimeTravel) (h : t.kmFromHome < 80) : travelIncluded t = t.allowance := by
  have : ¬ 80 ≤ t.kmFromHome := Nat.not_le.mpr h
  simp [travelIncluded, travelExcluded, this]

/-- `explain` concludes an exclusion exactly when there is one. -/
theorem explain_sound (v : Volunteer) : (explain v).conclusion = decide (volunteerExclusion v > 0) := rfl

end Canteen.ITA.VolunteerAndTravel
