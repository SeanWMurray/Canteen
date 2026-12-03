import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127.421: the Canada Carbon Rebate for Small Businesses

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.421.txt`):

**127.421(2), (3)** A corporation that was a Canadian-controlled private corporation throughout the year, and files its
return on time (by December 31, 2024 for its 2023 year, covering 2019 to 2023; by July 15 of the next year for later
years), is deemed to have paid on account of its tax, for each designated province and calendar year, the fuel return
specified by the Minister of Finance per employee times its employees in that province (those who received a statement
of remuneration) — nothing if it employed more than 499 people across Canada in the calendar year. **(4), (5)** The
Minister specifies the provinces and the amounts; none specified is nil.

The amounts per employee and the employees by province are given.
-/

namespace Canteen.ITA.CarbonRebate

/-- One designated province for one calendar year. -/
structure ProvinceYear where
  /-- A: the fuel return specified per person employed (nil if none was specified, (5)). -/
  perEmployee : Cents := 0
  /-- B: the persons employed in the province in the calendar year. -/
  employees : Nat
  deriving Repr, DecidableEq, Inhabited

/-- One calendar year: its designated provinces, and the persons employed in all provinces. -/
structure CalendarYear where
  provinces : List ProvinceYear
  employedInCanada : Nat
  deriving Repr, DecidableEq, Inhabited

/-- A × B × C for a calendar year. -/
def CalendarYear.rebate (ccpcThroughout : Bool) (y : CalendarYear) : Cents :=
  if !ccpcThroughout || 499 < y.employedInCanada then 0
  else (y.provinces.map fun p => p.perEmployee * p.employees).sum

/-- (2), (3): the amount deemed paid, if the return was filed in time. -/
def deemedPaid (ccpcThroughout filedInTime : Bool) (years : List CalendarYear) : Cents :=
  if filedInTime then (years.map (·.rebate ccpcThroughout)).sum else 0

def explain (ccpc filed : Bool) (ys : List CalendarYear) : Finding :=
  ⟨deemedPaid ccpc filed ys > 0, [⟨s!"Carbon rebate deemed paid: {formatCents (deemedPaid ccpc filed ys)}.", "ITA 127.421"⟩], []⟩

/-! ## Truths -/

private theorem zeros (ys : List CalendarYear) : (ys.map fun _ => (0 : Nat)).sum = 0 := by
  induction ys with
  | nil => rfl
  | cons _ _ ih => simp only [List.map_cons, List.sum_cons, ih]

/-- C: a corporation that was not a CCPC throughout gets nothing. -/
theorem not_ccpc (f : Bool) (ys : List CalendarYear) : deemedPaid false f ys = 0 := by
  unfold deemedPaid; split
  · have : ys.map (·.rebate false) = ys.map fun _ => 0 := by
      apply List.map_congr_left; intro y _; simp [CalendarYear.rebate]
    rw [this, zeros]
  · rfl

/-- B: 500 or more employees in Canada in a year: nothing for that year. -/
theorem large_employer (y : CalendarYear) (h : 499 < y.employedInCanada) (c : Bool) : y.rebate c = 0 := by
  simp [CalendarYear.rebate, h]

/-- A late return: nothing. -/
theorem late (c : Bool) (ys : List CalendarYear) : deemedPaid c false ys = 0 := rfl

end Canteen.ITA.CarbonRebate
