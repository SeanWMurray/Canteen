import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Trust interests: variations, consideration, residence distributions and vested values (107(2.01), 107.4(2), (4), 108(6), (7))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-107-2.01-107.4-108-6-7.txt`):

**107(2.01)** When a personal trust distributes property that would be its principal residence (if designated) under
107(2) and elects, it is deemed to dispose of it just before at fair market value and reacquire it at that value — so
the trust's principal residence exemption shelters the gain and the beneficiary takes the value as cost.
**107.4(2)** (a) A transfer within a day from one trust to others for no consideration, leaving every beneficiary's
share of value in each property unchanged, is not a change in beneficial ownership; (b) neither is a transfer between
an individual's own RRSP, RRIF or FHSA trusts. **(4)** A vested indefeasible capital interest in a trust (other than the
listed commercial and other trusts) whose interests are not ordinarily sold at net asset value is worth at least
(A − B) × C / D: A the trust's assets, B its debts, C the interest's value and D the value of all interests.
**108(6)** A variation of a trust's terms does not create a new trust for 104(4), (5) and (5.2) (the 21-year rule), and
beneficiaries' old interests are not consideration for the varied ones. **(7)** An interest acquired only by enforcing a
right as beneficiary, or acquired by a settlor (or related group) owning all the interests, is acquired for no
consideration.

Values and the facts of each transfer are given.
-/

namespace Canteen.ITA.TrustInterests

open Canteen

/-- 107(2.01): the trust's deemed proceeds and the reacquisition cost (the beneficiary's cost under 107(2)). -/
structure ResidenceDistribution where
  fmv : Cents
  cost : Cents
  /-- Would be the trust's principal residence if designated, and the trust elects. -/
  elected : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- The trust's gain on the deemed disposition (sheltered by its principal residence exemption). -/
def trustGain (r : ResidenceDistribution) : Cents := if r.elected then r.fmv - r.cost else 0

/-- The cost carried to the beneficiary. -/
def beneficiaryCost (r : ResidenceDistribution) : Cents := if r.elected then r.fmv else r.cost

/-- 107.4(2)(a): shares of value per beneficiary before and after, for each property. -/
def noChange (consideration : Bool) (withinADay : Bool) (before after : List (List Cents)) : Bool :=
  !consideration && withinADay && before == after

/-- 107.4(4): the floor on a vested interest's value. -/
def vestedFloor (assets debts interest allInterests : Cents) : Cents :=
  if allInterests = 0 then 0 else (assets - debts) * interest / allInterests

/-- The interest's value for the Act. -/
def vestedValue (applies : Bool) (assets debts interest allInterests : Cents) : Cents :=
  if applies then max interest (vestedFloor assets debts interest allInterests) else interest

/-- 108(6): the 21-year date continues after a variation. -/
def twentyOneYearDate (originalDate : Nat) (_varied : Bool) : Nat := originalDate

/-- 108(7): acquired for no consideration. -/
def noConsideration (enforcingRight allBySettlorGroup : Bool) : Bool := enforcingRight || allBySettlorGroup

def explain (r : ResidenceDistribution) : Finding :=
  let c := formatCents
  ⟨r.elected,
    [⟨s!"Trust's deemed gain {c (trustGain r)}; beneficiary's cost {c (beneficiaryCost r)}.", "ITA 107(2.01)"⟩],
    ["whether the property would be the trust's principal residence", "the election", "fair market value"]⟩

/-! ## Truths -/

/-- With the election the beneficiary's cost is stepped up to value. -/
theorem stepped_up (r : ResidenceDistribution) (h : r.elected = true) : beneficiaryCost r = r.fmv := by
  simp [beneficiaryCost, h]

/-- The vested value is never less than its ordinary value. -/
theorem vested_ge (a : Bool) (x y i t : Cents) : i ≤ vestedValue a x y i t := by
  unfold vestedValue; split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

/-- A sole interest is worth at least the net assets. -/
theorem sole_interest (x y i : Cents) (h : 0 < i) : vestedFloor x y i i = x - y := by
  simp [vestedFloor, Nat.pos_iff_ne_zero.mp h, Nat.mul_div_cancel _ h]

/-- Any consideration defeats 107.4(2)(a). -/
theorem consideration_defeats (w : Bool) (b a : List (List Cents)) : noChange true w b a = false := rfl

/-- Varying the trust does not move the 21-year date. -/
theorem variation_continues (d : Nat) (v : Bool) : twentyOneYearDate d v = d := rfl

/-- `explain` concludes the election applies exactly when made. -/
theorem explain_sound (r : ResidenceDistribution) : (explain r).conclusion = r.elected := rfl

end Canteen.ITA.TrustInterests
