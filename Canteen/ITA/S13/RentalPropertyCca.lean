import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 1100(11) to (14.2) and 1101(1ac): capital cost allowance on rental property

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-11-14.2-1101-1ac.txt`):

**1100(11)** The capital cost allowance (including immediate expensing) on classes that include rental property may not
exceed the taxpayer's net income from renting rental property (its own and its partnerships' shares), before capital
cost allowance: so it cannot create or increase a rental loss. **(12)** Not for a life insurance corporation or a
corporation whose principal business throughout the year was leasing, renting, developing or selling real property it
owned (or a partnership of them); **(13)** but that exception does not cover a leasehold interest building leased to
the landowner. **(14)** *Rental property* is a building (or a leasehold interest in Class 1, 3, 6 or 13) used principally
to earn rent; **(14.1)** with rent including payments to use or occupy and ancillary services, **(14.2)** except for
property used in an active business of a corporation, of an individual personally active in it, or of a partnership
two-thirds of whose income goes to such individuals and corporations.

**1101(1ac)** Each rental property costing $50,000 or more is in a separate class (so its recapture and terminal loss are
its own).

The rental incomes and losses (before capital cost allowance) and the capital cost allowance otherwise allowed are given.
-/

namespace Canteen.ITA.RentalPropertyCca

structure Facts where
  /-- (11): the capital cost allowance otherwise allowed on classes that include rental property. -/
  ccaOtherwise : Cents
  /-- (11)(a), (b): rental incomes and losses before capital cost allowance, the taxpayer's and its partnership shares. -/
  rentalIncomes : Cents
  rentalLosses : Cents := 0
  /-- (12): a life insurance corporation or a real estate principal-business corporation (or a partnership of them)
  throughout the year; (13) the leasehold-to-landowner case. -/
  realEstateCorporation : Bool := false
  leaseholdToLandowner : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (11): the limit. -/
def limit (f : Facts) : Cents := f.rentalIncomes - f.rentalLosses

/-- (12), (13): the limit applies. -/
def restricted (f : Facts) : Bool := !f.realEstateCorporation || f.leaseholdToLandowner

/-- 1100(11): the capital cost allowance allowed. -/
def allowed (f : Facts) : Cents := if restricted f then min f.ccaOtherwise (limit f) else f.ccaOtherwise

/-- The net rental result after capital cost allowance (as a signed amount): never below the loss before it. -/
def netRental (f : Facts) : Int := (f.rentalIncomes : Int) - f.rentalLosses - allowed f

/-- 1100(14), (14.2): rental property: a building (or qualifying leasehold) used principally to earn rent, unless used in
an active business as (14.2) describes. -/
def rentalProperty (building usedForRent activeBusiness : Bool) : Bool := building && usedForRent && !activeBusiness

/-- 1101(1ac): a separate class for a rental property costing $50,000 or more (not pre-1972). -/
def separateClass (rental : Bool) (capitalCost : Cents) (pre1972 : Bool := false) : Bool :=
  rental && decide (5000000 ≤ capitalCost) && !pre1972

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨allowed f < f.ccaOtherwise, [⟨s!"Net rental income before capital cost allowance {c (limit f)}: {c (allowed f)} of {c f.ccaOtherwise} " ++
    "allowed.", "ITR 1100(11), (12)"⟩], []⟩

/-! ## Truths -/

/-- 1100(11): capital cost allowance never creates a rental loss. -/
theorem no_loss (f : Facts) (h : restricted f = true) (hl : f.rentalLosses ≤ f.rentalIncomes) : 0 ≤ netRental f := by
  have ha : allowed f ≤ f.rentalIncomes - f.rentalLosses := by
    simp only [allowed, h, ite_true]; exact Nat.min_le_right _ _
  unfold netRental
  have : ((allowed f : Nat) : Int) ≤ ((f.rentalIncomes - f.rentalLosses : Nat) : Int) := Int.ofNat_le.mpr ha
  rw [Int.ofNat_sub hl] at this
  omega

/-- (12): a real estate corporation is not restricted. -/
theorem real_estate (f : Facts) (h : f.realEstateCorporation = true) (hl : f.leaseholdToLandowner = false) :
    allowed f = f.ccaOtherwise := by
  simp [allowed, restricted, h, hl]

/-- Never more than otherwise allowed. -/
theorem allowed_le (f : Facts) : allowed f ≤ f.ccaOtherwise := by
  unfold allowed; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

end Canteen.ITA.RentalPropertyCca
