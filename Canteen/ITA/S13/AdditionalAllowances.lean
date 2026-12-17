import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# New purpose-built residential rentals and Class 29 manufacturing property: Regulations 1100(1)(a.4), (ta),
# 1101(1ac.1) and 1104(2)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-1100-1-a.4-ta-1101-1ac.1.txt`):

**1104(2) "purpose-built residential rental"** A building or part of one situated in Canada (a) with (i) four or more
residential rental units, at least four having a private kitchen, bath and living area, or (ii) ten or more, and (b) all
or substantially all of whose units are rented or offered for rent for continuous periods of at least 28 days. **"new
purpose-built residential rental"** One (a) built as such, with construction begun after April 15, 2024 and before
2031, or converted from commercial property by substantial renovations begun in that period, and (b) available for use
before 2036. **"residential rental unit"** A housing unit used or intended for use as rented residential premises not
provided to the travelling or vacationing public.

**1101(1ac.1)** Each new purpose-built residential rental is a separate class. **1100(1)(a.4)** For a property that is a
new purpose-built residential rental throughout the year, an additional allowance of up to 6% of the class's
undepreciated capital cost at the end of the year, before any deduction under 1100(1).

**1100(1)(ta)** For Class 29 (and 24, 27, 34) in taxation years after November 12, 1981, the allowance is at most the
total of (i)(A) the lesser of 50% of the capital cost of designated property acquired in the year and the class's
undepreciated capital cost at the end of the year, (B) 25% of the lesser of that undepreciated capital cost without the
year's designated property and the capital cost of the year's other property, and (ii) the lesser of (A) the
undepreciated capital cost over the capital cost of all the year's acquisitions and (B) 50% of the capital cost of the
preceding year's acquisitions (other than designated property acquired in a specified transaction) plus the excess of
(A) over 75% of the preceding year's other property and 50% of its designated property (other than that acquired in a
specified transaction). Designated property is property acquired before November 13, 1981, deemed designated by
1100(2.1)(g) or (2.2)(j), or described in 1100(2) F (b)(iii) to (v) (outside the half-year rule); a specified transaction
is one under 85(5), 87(1), 88(1), 97(4) or 98(3) or (5); property is acquired when it becomes available for use. So other
property is written off 25%, 50%, 25% and designated property 50%, 50%.

The rental's unit counts, rental periods and dates, whether it was a new purpose-built residential rental throughout the
year, which property is designated, and which was acquired in a specified transaction are given. The undepreciated
capital cost under (i)(A)(II) where property was acquired by a specified transaction is taken as the same figure.
-/

namespace Canteen.ITA.AdditionalAllowances

open Canteen

/-! ## New purpose-built residential rentals -/

structure Rental where
  inCanada : Bool := true
  units : Nat
  /-- Units with a private kitchen, a private bath and a private living area. -/
  selfContained : Nat
  /-- All or substantially all the units are rented or offered for rent for periods of at least 28 days. -/
  longTerm : Bool
  /-- Converted from commercial property by substantial renovations, rather than built as a rental. -/
  converted : Bool := false
  /-- The date construction (or the renovations) began, YYYYMMDD. -/
  started : Nat
  /-- The date it became available for use, YYYYMMDD (0 if not yet). -/
  available : Nat := 0
  deriving Repr

/-- 1104(2) "purpose-built residential rental". -/
def Rental.purposeBuilt (r : Rental) : Bool :=
  r.inCanada && ((r.units ≥ 4 && r.selfContained ≥ 4) || r.units ≥ 10) && r.longTerm

/-- 1104(2) "new purpose-built residential rental". -/
def Rental.new (r : Rental) : Bool :=
  r.purposeBuilt && 20240415 < r.started && r.started < 20310101 && 0 < r.available && r.available < 20360101

/-- 1100(1)(a.4): the additional allowance, on the separate class of 1101(1ac.1), for a property that was a new
purpose-built residential rental throughout the year. -/
def rentalAllowance (throughout : Bool) (ucc : Cents) : Cents := if throughout then ucc * 6 / 100 else 0

/-! ## Class 29 -/

structure Class29Year where
  /-- The class's undepreciated capital cost at the end of the year, before the (ta) deduction. -/
  ucc : Cents
  designatedNow : Cents := 0
  otherNow : Cents := 0
  designatedPrior : Cents := 0
  /-- Of `designatedPrior`, what was acquired in a specified transaction. -/
  designatedPriorSpecified : Cents := 0
  otherPrior : Cents := 0
  deriving Repr

/-- (i)(A): half the year's designated property, up to the undepreciated capital cost. -/
def Class29Year.paraIA (y : Class29Year) : Cents := min (y.designatedNow * 50 / 100) y.ucc

/-- (i)(B): a quarter of the year's other property, up to the undepreciated capital cost without the year's designated
property. -/
def Class29Year.paraIB (y : Class29Year) : Cents := min (y.ucc - y.designatedNow) y.otherNow * 25 / 100

/-- (ii)(A): the undepreciated capital cost left after the year's acquisitions. -/
def Class29Year.carried (y : Class29Year) : Cents := y.ucc - (y.designatedNow + y.otherNow)

/-- (ii)(B): half of last year's acquisitions (not designated property from a specified transaction), plus what (ii)(A)
leaves after 75% of last year's other property and 50% of its designated property. -/
def Class29Year.paraIIB (y : Class29Year) : Cents :=
  let unspecified := y.designatedPrior - y.designatedPriorSpecified
  (y.otherPrior + unspecified) * 50 / 100 + (y.carried - (y.otherPrior * 75 / 100 + unspecified * 50 / 100))

/-- 1100(1)(ta): the most that may be claimed for the class. -/
def Class29Year.maximum (y : Class29Year) : Cents := y.paraIA + y.paraIB + min y.carried y.paraIIB

def explain (y : Class29Year) : Finding :=
  ⟨y.maximum != 0, [
    ⟨s!"Of the year's acquisitions, {formatCents y.paraIA} is allowed on designated property and {formatCents y.paraIB} on other property.", "ITR 1100(1)(ta)(i)"⟩,
    ⟨s!"On the earlier balance of {formatCents y.carried}, {formatCents (min y.carried y.paraIIB)} is allowed.", "ITR 1100(1)(ta)(ii)"⟩,
    ⟨s!"The Class 29 allowance is at most {formatCents y.maximum}.", "ITR 1100(1)(ta)"⟩], []⟩

/-! ## Truths -/

/-- Nine units, none self-contained: not a purpose-built residential rental. -/
theorem nine_bedsits (r : Rental) (h : r.units = 9) (h' : r.selfContained = 0) : r.purposeBuilt = false := by
  simp [Rental.purposeBuilt, h, h']

/-- A rental begun on or before April 15, 2024 is not new. -/
theorem early_start (r : Rental) (h : r.started ≤ 20240415) : r.new = false := by
  have : ¬ 20240415 < r.started := by omega
  simp [Rental.new, this]

/-- The rental allowance is at most 6% of the class. -/
theorem rental_le (b : Bool) (u : Cents) : rentalAllowance b u ≤ u * 6 / 100 := by
  unfold rentalAllowance; split <;> simp

private theorem bound (u d o a b : Nat) (ha : a ≤ min (d * 50 / 100) u) (hb : b ≤ min (u - d) o * 25 / 100) :
    a + b + (u - (d + o)) ≤ u := by
  have h1 := Nat.min_le_left (d * 50 / 100) u
  have h2 := Nat.min_le_right (d * 50 / 100) u
  have h3 := Nat.min_le_left (u - d) o
  have h4 := Nat.min_le_right (u - d) o
  omega

/-- The allowance never exceeds the undepreciated capital cost. -/
theorem maximum_le (y : Class29Year) : y.maximum ≤ y.ucc :=
  Nat.le_trans (Nat.add_le_add_left (Nat.min_le_left y.carried y.paraIIB) _)
    (bound y.ucc y.designatedNow y.otherNow y.paraIA y.paraIB (Nat.le_refl _) (Nat.le_refl _))

/-- `explain` concludes whether anything may be claimed. -/
theorem explain_sound (y : Class29Year) : (explain y).conclusion = (y.maximum != 0) := rfl

end Canteen.ITA.AdditionalAllowances
