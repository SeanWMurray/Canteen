import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 6(1)(e), (k) and subsections 6(2), (2.1): the automobile standby charge and operating benefit

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations* (verbatim in `statute/ITA-6-1-e-6-2.txt`,
`statute/ITA-6-1-k-6-2.1.txt` and `statute/ITR-7305.1.txt`):

* **6(1)(e)** an employee includes a reasonable standby charge for an automobile the employer makes
  available, less what the employee pays the employer for its use (other than operating expenses).
* **6(2)** the reasonable standby charge is A/B × [2% × (C × D) + 2/3 × (E − F)]: B 1,667 km times the
  total available days over 30; A the personal kilometres if less than B, where the employee must use the
  car for work and drives it primarily for work, and B otherwise; C the employer's cost of an owned car,
  D the days it was owned over 30; E the lease payments for the days leased, F the insurance in them.
  Days over 30 are rounded to the nearest whole number (half down) only if more than one and not whole.
* **6(2.1)** for an employee principally selling or leasing automobiles, given an automobile the employer owns, where
  the employer acquired automobiles in the year, the employer may compute the charge at 1½% instead of 2%, on a cost
  that is the greater of the average cost of the new automobiles and of all the automobiles it acquired in the year for
  sale or lease.
* **6(1)(k)** where there is a standby charge and the employer pays amounts for the automobile's personal operation, not
  all repaid in the year or within 45 days after, the employee includes A − B: A half the standby charge, if the car
  is used primarily for work and the employee notifies the employer in writing before the year ends; otherwise the
  prescribed amount per personal kilometre; B what was repaid in that time. **Regulation 7305.1** prescribes 34 cents,
  or 31 cents for an employee principally selling or leasing automobiles.

The charge is computed exactly, as a fraction, and rounded down to the cent once. The facts (cost, lease
payments, kilometres, days) are given. The Regulation 7305.1 rates are the current ones; for an earlier year the rate
in force then is given. Not encoded: 6(1)(l) (other operating benefits), and the definition of "automobile".
-/

namespace Canteen.ITA.StandbyCharge

structure Facts where
  /-- The total available days in the year. -/
  availableDays : Nat
  /-- C, D: the employer's cost of the automobile, and the available days on which the employer owned it. -/
  cost : Cents := 0
  ownedDays : Nat := 0
  /-- E, F: lease payments for the available days leased, and the insurance included in them. -/
  leasePayments : Cents := 0
  leaseInsurance : Cents := 0
  /-- A (a): required to use it for work, and the kilometres driven primarily for work. -/
  requiredForWork : Bool := false
  primarilyForWork : Bool := false
  personalKm : Nat := 0
  /-- 6(1)(e)(ii): paid by the employee to the employer for its use (not operating expenses). -/
  employeePaid : Cents := 0
  /-- 6(2.1)(a), Reg. 7305.1(a): employed principally in selling or leasing automobiles. -/
  salesperson : Bool := false
  /-- 6(2.1): the employer opts for the salesperson computation (the automobile being its own). -/
  salespersonOption : Bool := false
  /-- 6(2.1)(e)(i): the cost and number of the new automobiles acquired in the year for sale or lease. -/
  newCarsCost : Cents := 0
  newCars : Nat := 0
  /-- 6(2.1)(e)(ii): the cost and number of all the automobiles acquired in the year for sale or lease. -/
  allCarsCost : Cents := 0
  allCars : Nat := 0
  /-- 6(1)(k)(ii): operating costs for personal driving paid by the employer for the year. -/
  operatingPaid : Cents := 0
  /-- 6(1)(k) B: repaid to the employer in the year or within 45 days after. -/
  operatingRepaid : Cents := 0
  /-- 6(1)(k)(iv): the employee notified the employer in writing, before the year ended, to use half the standby charge. -/
  electedHalf : Bool := false
  /-- 6(1)(k)(v): the prescribed amount per kilometre, in cents, if not the current Regulation 7305.1 rate. -/
  prescribedRate : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- Days over 30, as a fraction (numerator, denominator): rounded to the nearest whole number (half
down) if more than one and not whole. -/
def months (days : Nat) : Nat × Nat :=
  if days ≤ 30 then (days, 30)
  else (days / 30 + (if days % 30 > 15 then 1 else 0), 1)

/-- B, as a fraction: 1,667 km times the months. -/
def b (f : Facts) : Nat × Nat := let (n, d) := months f.availableDays; (1667 * n, d)

/-- A/B, as a fraction (numerator, denominator), never more than 1. -/
def ratio (f : Facts) : Nat × Nat :=
  let (bn, bd) := b f
  if f.requiredForWork && f.primarilyForWork && f.personalKm * bd < bn then (f.personalKm * bd, bn) else (1, 1)

/-- 6(2.1): the salesperson computation applies. -/
def salespersonRule (f : Facts) : Bool := f.salesperson && f.salespersonOption && (0 < f.newCars || 0 < f.allCars)

/-- 6(2.1)(e): the greater of the two average costs. -/
def salespersonCost (f : Facts) : Cents :=
  max (if f.newCars = 0 then 0 else f.newCarsCost / f.newCars) (if f.allCars = 0 then 0 else f.allCarsCost / f.allCars)

/-- 6(2): the reasonable standby charge (with 6(2.1) where it applies). -/
def charge (f : Facts) : Cents :=
  let (dn, dd) := months f.ownedDays
  let (rn, rd) := ratio f
  -- r% × C × D + 2/3 × (E − F) = (k × C × dn + 400 × dd × (E − F)) / (600 × dd), k = 12 for 2%, 9 for 1½%
  let (k, cost) := if salespersonRule f then (9, salespersonCost f) else (12, f.cost)
  if f.availableDays = 0 then 0
  else rn * (k * cost * dn + 400 * dd * (f.leasePayments - f.leaseInsurance)) / (rd * 600 * dd)

/-- 6(1)(e): the benefit included in income. -/
def benefit (f : Facts) : Cents := charge f - f.employeePaid

/-- Regulation 7305.1: the prescribed amount per kilometre, in cents. -/
def rate (f : Facts) : Nat := f.prescribedRate.getD (if f.salesperson then 31 else 34)

/-- 6(1)(k)(i) to (iii): there is a standby charge, and personal operating costs paid by the employer not all repaid. -/
def operatingApplies (f : Facts) : Bool := 0 < charge f && 0 < f.operatingPaid && f.operatingRepaid < f.operatingPaid

/-- 6(1)(k) A: half the standby charge on election, otherwise the prescribed amount per personal kilometre. -/
def operatingA (f : Facts) : Cents :=
  if f.primarilyForWork && f.electedHalf then charge f / 2 else rate f * f.personalKm

/-- 6(1)(k): the operating cost benefit. -/
def operatingBenefit (f : Facts) : Cents := if operatingApplies f then operatingA f - f.operatingRepaid else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  let (rn, rd) := ratio f
  ⟨benefit f > 0, [
    ⟨s!"The automobile was available for {f.availableDays} days" ++
      (if rn < rd then s!", driven {f.personalKm} km for personal use, less than 1,667 km a month: the charge is reduced" else "") ++
      s!". The reasonable standby charge is {c (charge f)}.", "ITA 6(2)"⟩,
    ⟨s!"Less {c f.employeePaid} paid for its use, the benefit is {c (benefit f)}.", "ITA 6(1)(e)"⟩] ++
    (if operatingApplies f then
      [⟨s!"The employer paid {c f.operatingPaid} of personal operating costs, {c f.operatingRepaid} repaid in time: an operating " ++
        s!"benefit of {c (operatingBenefit f)}" ++
        (if f.primarilyForWork && f.electedHalf then " (half the standby charge, on election)." else s!" ({rate f} cents a personal km)."),
        "ITA 6(1)(k); Reg. 7305.1"⟩] else []), []⟩

/-! ## Truths -/

private theorem twelve (c : Nat) : 12 * c * 12 / 600 = c * 24 / 100 := by omega

/-- An owned car available all year: 2% of its cost for each of 12 months, 24%. -/
theorem full_year (cost : Cents) : charge { availableDays := 365, cost, ownedDays := 365 } = cost * 24 / 100 := by
  simp [charge, months, ratio, b]
  exact twelve cost

/-- 6(1)(k): all repaid within 45 days after the year: no operating benefit. -/
theorem repaid_nil (f : Facts) (h : f.operatingPaid ≤ f.operatingRepaid) : operatingBenefit f = 0 := by
  have : ¬ f.operatingRepaid < f.operatingPaid := Nat.not_lt.mpr h
  simp [operatingBenefit, operatingApplies, this]

/-- 6(1)(k)(iv): on the election, never more than half the standby charge. -/
theorem half_le (f : Facts) (hp : f.primarilyForWork = true) (he : f.electedHalf = true) : operatingBenefit f ≤ charge f / 2 := by
  unfold operatingBenefit operatingA; split
  · simp only [hp, he, Bool.and_self, ite_true]; exact Nat.sub_le _ _
  · exact Nat.zero_le _

end Canteen.ITA.StandbyCharge
