import Canteen.ITA.S13.PassengerVehicles

/-!
# Passenger vehicles over the cost limit: acquisition from a related person, disposal, bad debts and transfers to a
# corporation: 13(2), 13(7)(h), (i)(ii), 20(4), 20(16.1)(a), 85(1)(e.4), Regulation 1100(2.5)

*Income Tax Act* (verbatim in `statute/ITA-13-2-7-h-i-20-4-16.1-85-1-e.4.txt`) and *Income Tax Regulations*
(verbatim in `statute/ITR-1100-2.5.txt`), as consolidated to 2026-10-29:

**13(7)(h)** A passenger vehicle acquired from a person not at arm's length has a capital cost of the least of its
value, that person's cost amount immediately before, and the 7307(1) amount. **13(2)** Where a passenger vehicle costing
more than the 7307(1) amount (and never designated immediate expensing property) leaves a negative balance in its class
(the 13(1) excess), the excess is not income, though for B of the UCC definition it is treated as included.
**20(16.1)(a)** Nor is there a terminal loss (20(16)) on such a vehicle. **20(4)** The bad debt deduction for unpaid
proceeds of depreciable property does not extend to such a vehicle (or to a zero-emission passenger vehicle limited by
13(7)(i)). **Reg. 1100(2.5)** In the year a Class 10.1 vehicle owned at the end of the previous year is disposed of, the
capital cost allowance on it is computed as if it were still owned and the year had half its days; none after.

**13(7)(i)(ii)** For a zero-emission passenger vehicle over the 7307(1.1) amount, or a designated immediate expensing
vehicle over the 7307(1) amount, the proceeds credited to the class are A × B/C: A the proceeds, B the capital cost (on
a disposal at arm's length) or C (otherwise), C the cost plus the 13(7.1)(d) and UCC C amounts, less the 13(7.1)(f) and
UCC J amounts.

**85(1)(e.4)** On a transfer of such a vehicle to a corporation not at arm's length, the elected amount is deemed to be
the UCC of its class immediately before the disposition; for the 6(2) standby charge, the corporation's cost is its
value.

Each vehicle over the limit is a class of its own (Class 10.1, Regulation 1101(1af)). The amounts are given in cents;
the sales tax rate is in basis points; the 13(7.1) and UCC C and J amounts are given as one adjustment each way.
Rounded down. The cost limit itself is `PassengerVehicles`.
-/

namespace Canteen.ITA.VehicleDisposition

open Canteen Canteen.ITA

structure Facts where
  cost : Cents
  /-- The year acquired (for the 7307 amounts). -/
  year : Nat
  /-- Sales taxes, in basis points. -/
  taxBp : Nat := 1300
  zeroEmission : Bool := false
  /-- Designated immediate expensing property at any time (1104(3.1)). -/
  immediateExpensing : Bool := false
  /-- 13(7)(h): acquired from a person not at arm's length, with its value and that person's cost amount. -/
  relatedAcquisition : Option (Cents × Cents) := none
  /-- The UCC of the class at the start of the year of disposal. -/
  openingUcc : Cents
  /-- Owned at the end of the previous year (1100(2.5)). -/
  ownedLastYear : Bool := true
  proceeds : Cents
  armsLengthDisposal : Bool := true
  /-- 13(7)(i)(ii) C: the 13(7.1)(d) and UCC C additions, and the 13(7.1)(f) and UCC J reductions. -/
  cAdditions : Cents := 0
  cReductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The 7307(1) amount. -/
def limit (f : Facts) : Cents := PassengerVehicles.withTax (PassengerVehicles.costA f.year) f.taxBp

/-- Over the 7307(1) amount and not a zero-emission vehicle or designated immediate expensing property: Class 10.1. -/
def class10_1 (f : Facts) : Bool := f.cost > limit f && !f.zeroEmission && !f.immediateExpensing

/-- 13(7)(i)(ii) applies: a zero-emission vehicle over 7307(1.1), or immediate expensing property over 7307(1). -/
def prorated (f : Facts) : Bool :=
  (f.zeroEmission && f.cost > PassengerVehicles.withTax (PassengerVehicles.zevA f.year) f.taxBp) ||
  (f.immediateExpensing && f.cost > limit f)

/-- 13(7)(g), (h), (i)(i): the capital cost. -/
def capitalCost (f : Facts) : Cents :=
  match f.relatedAcquisition with
  | some (value, costAmount) =>
    if f.zeroEmission then min value (PassengerVehicles.capitalCost f.cost f.year f.taxBp true)
    else min value (min costAmount (limit f))
  | none => PassengerVehicles.capitalCost f.cost f.year f.taxBp f.zeroEmission

/-- 13(7)(i)(ii) C. -/
def cTerm (f : Facts) : Cents := f.cost + f.cAdditions - f.cReductions

/-- The proceeds credited to the class: 13(7)(i)(ii) where it applies, and never more than the capital cost. -/
def credited (f : Facts) : Cents :=
  let a := if prorated f && cTerm f > 0 then
      f.proceeds * (if f.armsLengthDisposal then capitalCost f else cTerm f) / cTerm f
    else f.proceeds
  min a (capitalCost f)

/-- The 13(1) excess: the credit over the UCC. -/
def excess (f : Facts) : Cents := credited f - f.openingUcc

/-- 13(1), (2): the recapture included in income (none for Class 10.1). -/
def recapture (f : Facts) : Cents := if class10_1 f then 0 else excess f

/-- 20(16), (16.1)(a): the terminal loss, for a vehicle alone in its class (none for Class 10.1). -/
def terminalLoss (f : Facts) : Cents := if class10_1 f then 0 else f.openingUcc - credited f

/-- Reg. 1100(2.5): the Class 10.1 allowance in the year of disposal, at 30% for half the year. -/
def disposalYearCca (f : Facts) : Cents := if class10_1 f && f.ownedLastYear then f.openingUcc * 300 / 1000 / 2 else 0

/-- 20(4): a bad debt on the proceeds may be deducted (not for a vehicle limited by 13(7)(g) or (i)). -/
def badDebtAllowed (f : Facts) : Bool := f.cost ≤ limit f && !prorated f

/-- 85(1)(e.4): the elected amount on a transfer of a Class 10.1 vehicle to a corporation not at arm's length (`none`
where it does not apply). -/
def transferElectedAmount (f : Facts) : Option Cents := if class10_1 f then some f.openingUcc else none

/-- 13(7)(h): the corporation's capital cost after such a transfer, at a value given. -/
def transfereeCapitalCost (f : Facts) (value : Cents) : Cents :=
  min value (min f.openingUcc (PassengerVehicles.withTax (PassengerVehicles.costA f.year) f.taxBp))

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨class10_1 f, [
    ⟨s!"Capital cost {c (capitalCost f)}; proceeds credited {c (credited f)} against a UCC of {c f.openingUcc}.",
      "ITA 13(7)(g) to (i)"⟩,
    if class10_1 f then
      ⟨s!"Class 10.1: no recapture of the {c (excess f)} excess and no terminal loss; allowance in the year of " ++
        s!"disposal {c (disposalYearCca f)}.", "ITA 13(2), 20(16.1)(a); ITR 1100(2.5)"⟩
    else ⟨s!"Recapture {c (recapture f)}; terminal loss {c (terminalLoss f)}.", "ITA 13(1), 20(16)"⟩], []⟩

/-! ## Truths -/

/-- A Class 10.1 vehicle gives neither recapture nor a terminal loss. -/
theorem class10_1_neutral (f : Facts) (h : class10_1 f = true) : recapture f = 0 ∧ terminalLoss f = 0 := by
  simp [recapture, terminalLoss, h]

theorem credited_le (f : Facts) : credited f ≤ capitalCost f := Nat.min_le_right _ _

/-- Bought from a related person, the capital cost is never more than the vehicle's value. -/
theorem related_le_value (f : Facts) (v a : Cents) (h : f.relatedAcquisition = some (v, a)) : capitalCost f ≤ v := by
  unfold capitalCost; rw [h]; simp only
  split
  · exact Nat.min_le_left _ _
  · exact Nat.min_le_left _ _

theorem transferee_le (f : Facts) (v : Cents) : transfereeCapitalCost f v ≤ f.openingUcc :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

end Canteen.ITA.VehicleDisposition
