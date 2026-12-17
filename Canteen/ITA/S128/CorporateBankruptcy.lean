import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Date

/-!
# Subsection 128(1): a bankrupt corporation

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-128-1.txt`):

**128(1)** Where a corporation has become a bankrupt: (a) the trustee in bankruptcy is deemed its agent for all purposes
of the Act; (b) the estate of the bankrupt is deemed not to be a trust or an estate; (c) its income and taxable income
for each year in which it is a bankrupt, and later, are computed as if (i) its property had not vested in the trustee
but remained its own, and (ii) the trustee's dealings and business were carried on as its agent, the income being the
corporation's and not the trustee's; (d) a taxation year begins on the day it becomes a bankrupt, and the year that
would otherwise have ended after that day ends the day before; (e) for a year ending while it is a bankrupt, tax it
fails to pay is owed jointly and severally (solidarily) by the corporation and the trustee, the trustee only to the
extent of the bankrupt's property in its possession, payment by either discharging both to that extent; (f) for a
year ending while it is a bankrupt, it is deemed not associated with any other corporation; and (g) once an absolute
order of discharge is granted, its losses of years before the year of the order are not deductible under section 111
in that year or later.

So a bankrupt corporation keeps its own tax attributes and the trustee files for it (150(3)); the bankruptcy ends
a taxation year; while bankrupt it has its own business limit (125(2), no association); and an absolute discharge
wipes out its loss carryforwards.

The date of bankruptcy, the year it would otherwise have ended, the tax unpaid, the property the trustee holds, the
discharge and the losses' years are given. A loss is identified by the calendar year of the taxation year in which it
arose.
-/

namespace Canteen.ITA.CorporateBankruptcy

open Canteen

/-! ## (d): taxation years -/

structure Years where
  /-- The day the corporation became a bankrupt (the bankruptcy order or the assignment). -/
  bankrupt : Date
  /-- The start of the taxation year in progress. -/
  yearStart : Date
  /-- The day that year would otherwise have ended. -/
  yearEnd : Date
  deriving Repr, DecidableEq, Inhabited

/-- (d): the year in progress ends the day before the bankruptcy, where it would otherwise end after it. -/
def Years.endOfCurrent (y : Years) : Date :=
  if Date.before y.bankrupt y.yearEnd then y.bankrupt.subDays 1 else y.yearEnd

/-- (d): the next taxation year begins on the day of the bankruptcy. -/
def Years.nextStart (y : Years) : Date := y.bankrupt

/-- The year in progress is cut short. -/
def Years.cutShort (y : Years) : Bool := Date.before y.bankrupt y.yearEnd

/-! ## (e): joint and several liability -/

structure Liability where
  /-- Tax the corporation fails to pay for a year ending while it is a bankrupt. -/
  unpaid : Cents
  /-- The bankrupt's property in the trustee's possession. -/
  trusteeHolds : Cents
  /-- Paid so far, by either. -/
  paid : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (e): what the corporation still owes. -/
def Liability.corporation (l : Liability) : Cents := l.unpaid - l.paid

/-- (e)(i): what the trustee owes, only to the extent of the property it holds. -/
def Liability.trustee (l : Liability) : Cents := min (l.unpaid - l.paid) l.trusteeHolds

/-! ## (f): association -/

/-- (f): whether the corporation can be associated with another corporation in a taxation year. -/
def canBeAssociated (yearEndsWhileBankrupt : Bool) : Bool := !yearEndsWhileBankrupt

/-! ## (g): losses after an absolute discharge -/

structure Loss where
  /-- The calendar year of the taxation year in which the loss arose. -/
  year : Nat
  amount : Cents
  deriving Repr, DecidableEq, Inhabited

structure Discharge where
  /-- The calendar year of the taxation year in which an absolute order of discharge was granted, if one was. -/
  absoluteIn : Option Nat
  losses : List Loss
  deriving Repr, DecidableEq, Inhabited

/-- (g): whether a loss can still be deducted under section 111 in the taxation year `year`. -/
def Discharge.deductible (d : Discharge) (year : Nat) (l : Loss) : Bool := match d.absoluteIn with
  | some y => !(l.year < y && y ≤ year)
  | none => true

/-- (g): the losses still available in `year`. -/
def Discharge.available (d : Discharge) (year : Nat) : Cents :=
  ((d.losses.filter (d.deductible year)).map (·.amount)).sum

/-! ## (a) to (c): agency and income -/

structure Income where
  /-- Income from the trustee's dealings in the estate and its carrying on of the business. -/
  fromTrustee : Cents
  /-- The corporation's other income. -/
  other : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (c)(ii): the trustee's income from the estate is the corporation's. -/
def Income.corporation (i : Income) : Cents := i.fromTrustee + i.other

/-- (c)(ii): and none of it is the trustee's. -/
def Income.trustee (_ : Income) : Cents := 0

/-- (b): the estate of the bankrupt is not a trust or an estate. -/
def estateIsTrust : Bool := false

def explain (y : Years) (d : Discharge) (year : Nat) : Finding :=
  ⟨y.cutShort, [
    if y.cutShort then
      ⟨s!"The corporation became a bankrupt on {y.bankrupt}: its taxation year ends on {y.endOfCurrent} and a new one " ++
        s!"begins on {y.nextStart}.", "ITA 128(1)(d)"⟩
    else ⟨s!"The year in progress ends on {y.yearEnd}, before the bankruptcy: it is not cut short.", "ITA 128(1)(d)"⟩,
    match d.absoluteIn with
    | some n => ⟨s!"An absolute discharge was granted in {n}: losses of earlier years are not deductible from then on; " ++
        s!"{formatCents (d.available year)} remains available in {year}.", "ITA 128(1)(g)"⟩
    | none => ⟨s!"No absolute discharge: {formatCents (d.available year)} of losses remains available.", "ITA 128(1)(g); 111"⟩],
    []⟩

/-! ## Truths -/

/-- (e)(i): the trustee never owes more than the property it holds, nor more than the corporation. -/
theorem trustee_le (l : Liability) : l.trustee ≤ l.trusteeHolds ∧ l.trustee ≤ l.corporation :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- (f): a corporation whose year ends while it is a bankrupt is not associated in that year. -/
theorem not_associated : canBeAssociated true = false := rfl

/-- (g): after an absolute discharge, no loss of an earlier year survives into the year of discharge or later. -/
theorem discharge_wipes (d : Discharge) (y year : Nat) (h : d.absoluteIn = some y) (hy : y ≤ year)
    (hl : ∀ l ∈ d.losses, l.year < y) : d.available year = 0 := by
  unfold Discharge.available
  rw [List.filter_eq_nil_iff.mpr (fun l hm => by simp [Discharge.deductible, h]; have := hl l hm; omega)]
  rfl

/-- (g): without an absolute discharge, every loss stays deductible (as far as 128(1) is concerned). -/
theorem no_discharge (d : Discharge) (year : Nat) (l : Loss) (h : d.absoluteIn = none) : d.deductible year l = true := by
  simp [Discharge.deductible, h]

/-- (c)(ii): all the income from the estate is the corporation's. -/
theorem income_is_corporations (i : Income) : i.fromTrustee ≤ i.corporation ∧ i.trustee = 0 :=
  ⟨Nat.le_add_right _ _, rfl⟩

end Canteen.ITA.CorporateBankruptcy
