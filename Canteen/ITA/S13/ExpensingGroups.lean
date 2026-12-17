import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S13.ImmediateExpensing

/-!
# Immediate expensing for associated groups: Regulations 1104(3.4) to (3.6)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-1104-3.4-3.6.txt`):

**1104(3.4)** If associated eligible persons or partnerships fail to file the (3.3) agreement within 30 days after the
Minister gives written notice that one is required for an assessment, the Minister allocates an immediate expensing
limit to one or more of them for the year. **(3.5)** Despite (3.2) to (3.4), (a) an eligible person with more than one
taxation year ending in the same calendar year, associated in two or more of them with another eligible person with a
year ending in that calendar year, has for each later such year the lesser of its limit for the first such year and its
limit for that year; and (b) for a taxation year of less than 51 weeks the limit is prorated by the days in the year over
365. **(3.6)** For association under section 256, (a) a partnership is deemed a corporation with 100 shares of a single
class, its fiscal period its taxation year, each member holding its specified proportion for the last fiscal period
times 100 shares (or, without one, its share of the fair market value of all the interests); and (b) an individual
carrying on a business or acquiring immediate expensing property is deemed, for it, a corporation controlled by the
individual, with the individual's taxation year.

Association itself, the notice and the Minister's allocation are given; proportions are in basis points.
-/

namespace Canteen.ITA.ExpensingGroups

open Canteen

/-- How the year's limit is fixed before (3.5). -/
inductive Basis where
  /-- Not associated with another eligible person or partnership: (3.2). -/
  | unassociated
  /-- (3.3): the percentage assigned to it and the total assigned. -/
  | agreement (assigned total : Nat)
  /-- (3.4): no agreement within 30 days of notice; the Minister's allocation. -/
  | minister (allocated : Cents)
  /-- Associated, no agreement, and no allocation (yet): nil under (3.2). -/
  | associatedNoAgreement
  deriving Repr, DecidableEq, Inhabited

def Basis.limit : Basis → Cents
  | .unassociated => ImmediateExpensing.limit false
  | .agreement a t => ImmediateExpensing.limit true a t
  | .minister x => x
  | .associatedNoAgreement => 0

structure Year where
  basis : Basis
  /-- (3.5)(a): the limit for the first year ending in the same calendar year in which it was associated with the same
  other person, if this is a later such year. -/
  firstYearLimit : Option Cents := none
  /-- Days in the taxation year. -/
  days : Nat := 365
  deriving Repr, DecidableEq, Inhabited

/-- (3.5)(a), then (b) (51 weeks is 357 days). -/
def Year.limit (y : Year) : Cents :=
  let l := match y.firstYearLimit with
    | some f => min f y.basis.limit
    | none => y.basis.limit
  if y.days < 357 then l * y.days / 365 else l

/-- The 1100(0.1) facts with this limit. -/
def withLimit (f : ImmediateExpensing.Facts) (y : Year) : ImmediateExpensing.Facts := { f with limit := y.limit }

/-- (3.6)(a): a partnership member's deemed shares out of 100, from its specified proportion (or failing one, its share
of the interests' fair market value), in basis points. -/
def deemedShares (specifiedBp : Option Nat) (fmvBp : Nat) : Nat :=
  (specifiedBp.getD fmvBp) * 100 / 10000

def explain (y : Year) : Finding :=
  ⟨decide (0 < y.limit),
    [⟨s!"Immediate expensing limit: {formatCents y.limit}.", "ITR 1104(3.2)-(3.5)"⟩],
    ["association", "the notice", "the Minister's allocation"]⟩

/-! ## Truths -/

/-- An unassociated person with a full year has the full $1,500,000. -/
theorem unassociated_full : ({ basis := .unassociated } : Year).limit = 150000000 := rfl

/-- A short year never raises the limit. -/
theorem short_le (y : Year) (h : y.firstYearLimit = none) : y.limit ≤ y.basis.limit := by
  simp only [Year.limit, h]
  split
  · exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega : y.days ≤ 365)))
      (by rw [Nat.mul_div_cancel _ (by decide)]; exact Nat.le_refl _)
  · exact Nat.le_refl _

/-- A later year in the same calendar year never exceeds the first year's limit (for a full-length year). -/
theorem later_le_first (y : Year) (f : Cents) (h : y.firstYearLimit = some f) (hd : 357 ≤ y.days) : y.limit ≤ f := by
  simp only [Year.limit, h, show ¬ y.days < 357 from by omega, ite_false]
  exact Nat.min_le_left _ _

/-- Associated without an agreement or allocation: nil. -/
theorem no_agreement_nil (y : Year) (h : y.basis = .associatedNoAgreement) : y.limit = 0 := by
  simp only [Year.limit, h, Basis.limit]
  split <;> split <;> simp

/-- A member with half the partnership holds 50 deemed shares. -/
theorem half_member : deemedShares (some 5000) 0 = 50 := rfl

/-- `explain` concludes whether the limit is positive. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (0 < y.limit) := rfl

end Canteen.ITA.ExpensingGroups
