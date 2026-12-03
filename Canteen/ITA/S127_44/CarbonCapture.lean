import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.44 and subsections 211.92(2) to (4): the carbon capture, utilization and storage tax credit

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.44-211.92.txt`):

**127.44(1), (2)** A qualifying taxpayer filing the prescribed form is deemed to have paid the increase in its cumulative
CCUS development tax credit (and its refurbishment credit): the specified percentage of its qualified carbon capture,
transportation, storage and use expenditures, each measured by the project's eligible use percentage (the share of the
captured carbon expected to be stored or used in eligible uses). **"specified percentage"** capture directly from ambient
air: 60% for 2022 to 2035, 30% for 2036 to 2040; other capture: 50%, then 25%; transportation, storage and use: 37.5%,
then 18.75%; nil after 2040. **(12)** Expenditures unpaid 180 days after the year end are incurred when paid.

**211.92(2)** Before commercial operations, a fall in the cumulative credit is a tax. **(4)** For each project period (the
first about five years, then three of five), if the projected eligible use percentage exceeds the actual by more than five
points, the taxpayer pays A − B − C: its cumulative credit, less what it would be at the actual percentage, less recovery
tax already paid on dispositions. **(3)** An actual percentage under 10% counts as nil for that period and every later
one, and the recovery is accelerated.

The expenditures, the eligible use percentages and the year incurred are given. Rates are kept in hundredths of a
percent; amounts are rounded down to the cent.
-/

namespace Canteen.ITA.CarbonCapture

inductive Kind where
  | directAirCapture
  | otherCapture
  /-- Transportation, storage or use. -/
  | transportStorageUse
  deriving Repr, DecidableEq, Inhabited

/-- 127.44(1) "specified percentage", in hundredths of a percent, by kind and the calendar year incurred. -/
def rate (k : Kind) (year : Nat) : Nat :=
  let full := match k with
    | .directAirCapture => 6000
    | .otherCapture => 5000
    | .transportStorageUse => 3750
  if year < 2022 then 0 else if year ≤ 2035 then full else if year ≤ 2040 then full / 2 else 0

structure Expenditure where
  kind : Kind
  year : Nat
  amount : Cents
  deriving Repr, DecidableEq, Inhabited

/-- The cumulative credit at an eligible use percentage (basis points) for the expenditures. -/
def credit (useBp : Nat) (xs : List Expenditure) : Cents :=
  (xs.map fun x => rate x.kind x.year * x.amount * min useBp 10000).sum / 100000000

/-- 211.92(3): an actual percentage under 10% counts as nil. -/
def effectiveActual (actualBp : Nat) : Nat := if actualBp < 1000 then 0 else actualBp

/-- 211.92(4): the recovery for a project period: where the projected percentage exceeds the actual by more than five
points, the credit less the credit at the actual percentage, less earlier disposition recovery. -/
def recovery (projectedBp actualBp : Nat) (xs : List Expenditure) (earlier : Cents := 0) : Cents :=
  let a := effectiveActual actualBp
  if a + 500 < projectedBp then (credit projectedBp xs - credit a xs) - earlier else 0

/-- 211.92(2): before commercial operations, a fall in the cumulative credit. -/
def preOperation (before after : Cents) : Cents := before - after

def explain (useBp : Nat) (xs : List Expenditure) : Finding :=
  ⟨credit useBp xs > 0, [⟨s!"At {useBp / 100}% eligible use, a cumulative credit of {formatCents (credit useBp xs)}.",
    "ITA 127.44(1) \"specified percentage\", (2)"⟩], []⟩

/-! ## Truths -/

theorem rate_le (k : Kind) (y : Nat) : rate k y ≤ 6000 := by
  unfold rate; cases k <;> simp only <;> split <;> (try split) <;> (try split) <;> omega

/-- Within five points, no recovery. -/
theorem within_five (p a : Nat) (xs : List Expenditure) (e : Cents) (h : p ≤ effectiveActual a + 500) : recovery p a xs e = 0 := by
  simp [recovery, Nat.not_lt.mpr h]

/-- Nothing stored or used in eligible uses: no credit. -/
private theorem zeros : ∀ xs : List Expenditure, (xs.map fun (_ : Expenditure) => (0 : Nat)).sum = 0
  | [] => rfl
  | _ :: xs => by simp [zeros xs]

theorem no_use (xs : List Expenditure) : credit 0 xs = 0 := by simp [credit, zeros]

/-- 211.92(3): below 10% actual, the whole credit is recovered (less earlier recovery). -/
theorem accelerated (p a : Nat) (xs : List Expenditure) (h : a < 1000) (hp : 500 < p) :
    recovery p a xs 0 = credit p xs := by
  simp [recovery, effectiveActual, h, hp, no_use]

end Canteen.ITA.CarbonCapture
