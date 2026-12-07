import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Mutual fund trusts' December 15 year-end: 132.11

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-132.11.txt`):

**132.11(1)** A trust (not prescribed) that is a mutual fund trust on the 74th day after a calendar year may elect, with
its return for the year including December 15, to end that year on December 15, each later year running from December
16 to December 15 (or ending earlier under 128.1(4)(a), 132.2(3)(b), 142.6(1)(a) or 249(4)(a)), its fiscal periods
ending by then. **(1.1)** On application before a December 15, with the Minister's concurrence, the next year ends on
December 31 and later years are calendar years again. **(2)** Its share of a partnership's income or loss for a fiscal
period ending after December 15 in the year is income of the year ending December 15; **(3)** likewise amounts from
another trust whose year ends after December 15. **(4)** Amounts paid or payable to beneficiaries from December 16 to
31 are paid or payable on December 15 (**(5)** a beneficiary not yet one, or not yet in existence, being treated as one
then). **(6)** A trust may designate an amount, added to its income for the year and allocated to beneficiaries as
income paid or payable at the year-end; **(7)** the lesser of the designation and the allocations is deducted the next
year, **(8)** unless the designation was part of a series changing the composition of beneficiaries.

Dates within a calendar year are (month, day); the amounts and facts are given.
-/

namespace Canteen.ITA.FundYearEnd

open Canteen

/-! ## The election, 132.11(1), (1.1) -/

/-- (1): the election is valid: a mutual fund trust on the 74th day after the year, not prescribed, filed with the
return. -/
def validElection (mftOnDay74 prescribed filedWithReturn : Bool) : Bool := mftOnDay74 && !prescribed && filedWithReturn

/-- The trust's year-end (month, day) in a calendar year, given whether the election is in force and whether (1.1)
has reverted it. -/
def yearEnd (elected reverted : Bool) : Nat × Nat := if elected && !reverted then (12, 15) else (12, 31)

/-- Whether a day (month, day) falls in the December 16 to 31 window. -/
def inWindow (d : Nat × Nat) : Bool := d.1 == 12 && decide (16 ≤ d.2)

/-! ## Timing, 132.11(2) to (4) -/

/-- The trust's taxation year (named by the calendar year in which it ends) that would include its share of income
for a partnership fiscal period or another trust's year ending on a day of a calendar year, but for (2) and (3): for an
elected trust, a period ending December 16 to 31 falls in the year ending the next December 15. -/
def ordinaryYear (elected : Bool) (calendarYear : Nat) (periodEnd : Nat × Nat) : Nat :=
  if elected && inWindow periodEnd then calendarYear + 1 else calendarYear

/-- (2), (3): the year that includes it: the year ending December 15 of the same calendar year. -/
def includedYear (elected : Bool) (calendarYear : Nat) (periodEnd : Nat × Nat) : Nat :=
  if elected && inWindow periodEnd then calendarYear else ordinaryYear elected calendarYear periodEnd

/-- (4): the day a payment to a beneficiary is deemed paid or payable. -/
def deemedPaidOn (elected : Bool) (paid : Nat × Nat) : Nat × Nat := if elected && inWindow paid then (12, 15) else paid

/-! ## Designations, 132.11(6) to (8) -/

/-- (6)(a): the trust's income with the designation added. -/
def incomeWithDesignation (income designated : Cents) : Cents := income + designated

/-- (7), (8): the deduction the following year. -/
def followingDeduction (designated allocated : Cents) (beneficiaryChangeSeries : Bool) : Cents :=
  if beneficiaryChangeSeries then 0 else min designated allocated

theorem deduction_le (d a : Cents) (s : Bool) : followingDeduction d a s ≤ d := by
  unfold followingDeduction; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

theorem window_paid_dec15 (d : Nat × Nat) (h : inWindow d = true) : deemedPaidOn true d = (12, 15) := by
  simp [deemedPaidOn, h]

theorem included_same_year (e : Bool) (y : Nat) (d : Nat × Nat) : includedYear e y d = y := by
  unfold includedYear ordinaryYear; split <;> simp_all

theorem reverted_calendar (e : Bool) : yearEnd e true = (12, 31) := by cases e <;> rfl

def explain (mftOnDay74 prescribed filed : Bool) : Finding :=
  ⟨validElection mftOnDay74 prescribed filed,
    [⟨if validElection mftOnDay74 prescribed filed then "The trust's taxation year ends on December 15."
      else "The trust's taxation year ends on December 31.", "ITA 132.11(1)"⟩], []⟩

end Canteen.ITA.FundYearEnd
