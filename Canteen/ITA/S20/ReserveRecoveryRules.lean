import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Reserves and recoveries: bad debts on class 14.1 property, food and transportation reserves, soft costs against rent,
# the pandemic pause in replacement periods, and worthless shares revived: 20(4.2), (6), (29), 44(1.01), 50(1.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20-4.2-6-29-44-1.01-50-1.1.txt`):

**20(4.2)** A 20(4) bad debt on the disposition of depreciable property to which 13(39) applied (pre-2017 eligible
capital property in class 14.1) is 3/4 of what it would otherwise be. **20(6)** A 20(1)(m) reserve for food or drink to
be delivered, or transportation to be provided, after the year is at most the amounts included in income for the year
for those not delivered or provided by its end. **20(29)** Building outlays denied by 18(3.1) may be deducted up to the
year's income from renting the building (computed without 20(28) and (29)).

**44(1.01)** For 44(1)(c), (d), the period from March 15, 2020 to March 12, 2022 is not counted.

**50(1.1)** A share deemed disposed of under 50(1)(b)(iii) (an insolvent corporation no longer carrying on business,
expected to be wound up) is deemed disposed of again, for its adjusted cost base before that disposition, and reacquired
at that cost, at the first time in the next 24 months that the corporation (or one it controls) carries on business
while the taxpayer or a non-arm's length person owns it.

Amounts, dates and the facts are given; days are counted inclusively.
-/

namespace Canteen.ITA.ReserveRecoveryRules

open Canteen

/-! ## Bad debts on class 14.1 property, 20(4.2) -/

def badDebt14_1 (otherwise : Cents) (under13_39 : Bool) : Cents := if under13_39 then otherwise * 3 / 4 else otherwise

/-! ## Food, drink and transportation reserves, 20(6) -/

def foodTransportReserve (claimed undeliveredIncluded : Cents) : Cents := min claimed undeliveredIncluded

/-! ## Soft costs against rent, 20(29) -/

def softCostDeduction (deniedOutlays rentalIncome : Cents) : Cents := min deniedOutlays rentalIncome

/-! ## The pandemic pause, 44(1.01) -/

def pauseStart : Date := ⟨2020, 3, 15⟩
def pauseEnd : Date := ⟨2022, 3, 12⟩

/-- The days of the pause within a period. -/
def pausedDays (start finish : Date) : Nat :=
  let s := max start.toDays pauseStart.toDays
  let e := min finish.toDays pauseEnd.toDays
  if e < s then 0 else e - s + 1

/-- (1.01): the replacement deadline, extended by the paused days between the disposition and the deadline. -/
def extendedDeadline (disposed deadline : Date) : Date := deadline.addDays (pausedDays disposed deadline)

/-- Whether the replacement is in time. -/
def inTime (disposed deadline replaced : Date) : Bool := !(extendedDeadline disposed deadline).before replaced

/-! ## Worthless shares revived, 50(1.1) -/

/-- (1.1): the gain when the business resumes within 24 months while the group owns the share: the adjusted cost base
before the 50(1) disposition, against the nil cost after it. -/
def revivalGain (acbBefore : Cents) (resumedWithin24Months ownedByGroup : Bool) : Cents :=
  if resumedWithin24Months && ownedByGroup then acbBefore else 0

theorem badDebt_le (o : Cents) (b : Bool) : badDebt14_1 o b ≤ o := by
  unfold badDebt14_1; split
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 4 o]; exact Nat.mul_le_mul_left o (by decide))
  · exact Nat.le_refl _

theorem soft_le (d r : Cents) : softCostDeduction d r ≤ r := Nat.min_le_right _ _

theorem no_revival (a : Cents) (o : Bool) : revivalGain a false o = 0 := rfl

def explain (disposed deadline replaced : Date) : Finding :=
  ⟨inTime disposed deadline replaced,
    [⟨s!"Deadline {(extendedDeadline disposed deadline).toIso}, with {pausedDays disposed deadline} paused days.",
      "ITA 44(1)(c), (d), (1.01)"⟩], []⟩

end Canteen.ITA.ReserveRecoveryRules
