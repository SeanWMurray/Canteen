import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Becoming or ceasing to be exempt, recreational clubs, part-year income, and exempt organizations' returns: 149(5) to
# (7.1), (10), (12)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-149-5-7.1-10-12.txt`):

**149(5)** A 149(1)(l) club whose main purpose is providing dining, recreational or sporting facilities to its members
is deemed to be an inter vivos trust (the corporation, or the officers, as trustee) taxed only on its income from
property and its taxable capital gains (net of allowable capital losses) from property other than property used
exclusively and directly to provide the facilities, less $2,000, with no 112 or 113 deduction and no Subdivision k
(other than 104(1), (2)). **(6)** Taxable income for part of a year is prorated by days. **(7), (7.1)** A 149(1)(j)
research corporation files a prescribed form by its filing-due date, failing which the penalty is the greater of $500
and 2% of its taxable income, times the months late (at most 12). **(10)** When a corporation (or trust) becomes or
ceases to be exempt: its year ends immediately before; it is deemed to have claimed its maximum 20, 138 and 140
reserves; it disposes of and reacquires each property at fair market value; and for SR&ED, resource pools, losses,
foreign tax credits and investment tax credits it is a new corporation. **(12)** A 149(1)(e) or (l) organization files
an information return within 6 months after its fiscal period if its dividends, interest, rents and royalties exceed
$10,000, its assets exceeded $200,000 at the end of the last period, or it had to file for an earlier period.

Incomes, values and the facts are given.
-/

namespace Canteen.ITA.ExemptStatus

open Canteen

/-! ## Recreational clubs, 149(5) -/

structure Club where
  /-- (e)(i): income from property (interest, dividends, rents). -/
  propertyIncome : Cents := 0
  /-- (e)(ii): net taxable capital gains on property not used exclusively and directly for the facilities. -/
  otherGains : Cents := 0
  /-- Gains on the facilities themselves (not taxed). -/
  facilityGains : Cents := 0
  /-- Operating surplus from members (not taxed). -/
  memberSurplus : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (e), (f): the deemed trust's taxable income. -/
def Club.taxable (c : Club) : Cents := c.propertyIncome + c.otherGains - 2000_00

/-! ## Part-year income, 149(6) -/

def periodTaxable (yearTaxable : Cents) (periodDays yearDays : Nat) : Cents :=
  if yearDays = 0 then 0 else yearTaxable * periodDays / yearDays

/-! ## Research corporations' form, 149(7), (7.1) -/

/-- Months, in whole or in part, from the due date to the filing date. -/
def monthsLate (due filed : Date) : Nat :=
  if !due.before filed then 0
  else
    let m := (filed.year * 12 + filed.month) - (due.year * 12 + due.month)
    if filed.day ≤ due.day then m else m + 1

/-- (7.1): A × B. -/
def formPenalty (taxableIncome : Cents) (due filed : Date) : Cents :=
  max 500_00 (taxableIncome * 2 / 100) * min 12 (monthsLate due filed)

/-! ## A change of status, 149(10) -/

structure Change where
  /-- Each property held: cost and fair market value. -/
  properties : List (Cents × Cents)
  /-- The greatest 20, 138 and 140 reserves that could be claimed for the year ending. -/
  maxReserves : Cents := 0
  /-- Losses, SR&ED pools, resource pools and credits carried before. -/
  carryforwards : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (b): the gains and losses on the deemed disposition. -/
def Change.gains (c : Change) : Cents := (c.properties.map fun (k, v) => v - k).sum
def Change.losses (c : Change) : Cents := (c.properties.map fun (k, v) => k - v).sum
def Change.newCosts (c : Change) : List Cents := c.properties.map (·.2)

/-- (c): the carryforwards available to the new corporation. -/
def Change.carried (_c : Change) : Cents := 0

/-- (a): the deemed year-end (the day before the change). -/
def yearEnd (change : Date) : Date := change.subDays 1

/-! ## Information returns, 149(12) -/

def infoReturnRequired (investmentIncome priorAssets : Cents) (filedBefore : Bool) : Bool :=
  decide (10000_00 < investmentIncome) || decide (200000_00 < priorAssets) || filedBefore

def infoReturnDue (periodEnd : Date) : Date := Reassessment.addMonths periodEnd 6

/-! ## Truths -/

theorem penalty_cap (t : Cents) (d f : Date) : formPenalty t d f ≤ max 500_00 (t * 2 / 100) * 12 :=
  Nat.mul_le_mul_left _ (Nat.min_le_left _ _)

theorem nothing_carried (c : Change) : c.carried = 0 := rfl

theorem newCosts_length (c : Change) : c.newCosts.length = c.properties.length := by
  simp [Change.newCosts]

def explain (c : Club) : Finding :=
  ⟨decide (0 < c.taxable),
    [⟨s!"The club's deemed trust has taxable income of {formatCents c.taxable}.", "ITA 149(5)"⟩], []⟩

end Canteen.ITA.ExemptStatus
