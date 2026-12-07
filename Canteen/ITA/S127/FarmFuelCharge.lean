import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Return of fuel charge proceeds to farmers, 127.42, and the small business carbon rebate's remaining rules,
# 127.421(6) to (11)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.42-127.421-6-11.txt`):

**127.42(1)** A taxpayer's *eligible farming expenses* for a designated province are its farming deductions (other than
section 28 inventory adjustments and non-arm's length transactions), nil if under $25,000, times its *relevant
proportion* for the province: for an individual or partnership, the Part XXVI share of farming income; for a
corporation, the Part IV share of taxable income. **(2)** A taxpayer filing the prescribed form is deemed to have paid,
on its balance-due day, for each designated province and each calendar year overlapping the taxation year, the payment
rate times its eligible farming expenses times the days of the year in that calendar year over the days in the year.
**(3)** A member of a partnership filing the form gets the partnership's amount (computed on its fiscal period) times
its specified proportion; **(4)** through tiers, the product of the proportions. **(5), (6)** The Minister of Finance
specifies the provinces and rates; an unspecified rate is nil. **(7)** The amount is government assistance received
immediately before the year-end. **(8)** With nil income, the proportion is computed as if the income were $1,000,000.
**(9)** It is a rebate of fuel charges for the province.

**127.421(6)** The small business carbon rebate is not income. **(7)** It is a rebate of fuel charges. **(8)** A
corporation formed by an amalgamation before 2023 continues each predecessor registered for source deductions under its
2023 business number. **(9)** A corporation formed by an amalgamation in a calendar year after 2022 has no employees for
that year. **(10)** A person employed in more than one province is employed only in the one where it was paid the most.
**(11)** With more than one taxation year ending in a calendar year, the first counts.

Deductions, incomes, rates (millionths of a dollar per dollar of expenses) and proportions (millionths) are given.
-/

namespace Canteen.ITA.FarmFuelCharge

open Canteen

/-! ## Eligible farming expenses, 127.42(1), (8) -/

/-- The relevant proportion as a fraction: the province's share, or (8) its share of a notional $1,000,000. -/
def relevantProportion (inProvince whole inProvinceOfMillion : Cents) : Cents × Cents :=
  if whole = 0 then (inProvinceOfMillion, 1000000_00) else (inProvince, whole)

/-- "eligible farming expenses": A × B, A nil under $25,000. -/
def eligibleExpenses (deductions : Cents) (p : Cents × Cents) : Cents :=
  if deductions < 25000_00 || p.2 = 0 then 0 else deductions * p.1 / p.2

/-! ## The amount deemed paid, 127.42(2) to (6) -/

structure Province where
  /-- B: eligible farming expenses for the province. -/
  expenses : Cents
  /-- A: the payment rate for each calendar year (millionths); none specified is nil, (6). -/
  rates : List (Nat × Nat) := []
  deriving Repr, DecidableEq, Inhabited

def Province.rate (p : Province) (year : Nat) : Nat := ((p.rates.find? (·.1 == year)).map (·.2)).getD 0

/-- C: the days of the period in the calendar year. -/
def daysIn (start finish : Date) (year : Nat) : Nat :=
  let a := max start.toDays (Date.toDays ⟨year, 1, 1⟩)
  let b := min finish.toDays (Date.toDays ⟨year, 12, 31⟩)
  b + 1 - a

/-- D: the days in the period. -/
def days (start finish : Date) : Nat := finish.toDays + 1 - start.toDays

/-- The amount for one province: (A × B) × (C ÷ D) summed over the calendar years the period overlaps. -/
def Province.amount (start finish : Date) (p : Province) : Cents :=
  let ys := List.range' start.year (finish.year + 1 - start.year)
  (ys.map fun y => p.expenses * p.rate y * daysIn start finish y / (1000000 * days start finish)).sum

/-- (2): the taxpayer's own amount, if it files the form. -/
def deemedPaid (filed : Bool) (start finish : Date) (ps : List Province) : Cents :=
  if filed then (ps.map (·.amount start finish)).sum else 0

/-- (4)(c): a member's specified proportion of a lower-tier partnership (millionths). -/
def tieredProportion (inUpper upperInLower : Nat) : Nat := inUpper * upperInLower / 1000000

/-- (3): a member's share of a partnership's amount (computed on its fiscal period), if both file. -/
def memberPaid (bothFiled : Bool) (start finish : Date) (ps : List Province) (proportion : Nat) : Cents :=
  deemedPaid bothFiled start finish ps * proportion / 1000000

/-- (7): government assistance received immediately before the year-end. -/
def assistance (paid : Cents) : Cents := paid

/-! ## The small business carbon rebate, 127.421(6) to (11) -/

/-- (6): the rebate in income. -/
def rebateIncluded (_rebate : Cents) : Cents := 0

/-- (8): the 2023 filer continues a predecessor amalgamated before 2023 registered under its business number. -/
def continuesPredecessor (amalgamatedBefore2023 registeredUnder2023Bn : Bool) : Bool :=
  amalgamatedBefore2023 && registeredUnder2023Bn

/-- (9): the employees counted for a calendar year. -/
def employeesCounted (calendarYear : Nat) (amalgamatedThatYear : Bool) (n : Nat) : Nat :=
  if 2022 < calendarYear && amalgamatedThatYear then 0 else n

/-- (10): the one province of employment: the one with the highest remuneration (the first on a tie). -/
def provinceOf : List (Nat × Cents) → Option Nat
  | [] => none
  | (p, r) :: rest => match provinceOf rest with
    | none => some p
    | some q => if ((rest.find? (·.1 == q)).map (·.2)).getD 0 ≤ r then some p else some q

/-- (11): the particular taxation year for a calendar year: the first one ending in it. -/
def particularYear (yearEnds : List Date) (calendarYear : Nat) : Option Date :=
  (yearEnds.filter (·.year == calendarYear)).foldl
    (fun acc d => match acc with
      | none => some d
      | some e => if d.toDays < e.toDays then some d else some e) none

/-! ## Truths -/

theorem small_farm (d : Cents) (p : Cents × Cents) (h : d < 25000_00) : eligibleExpenses d p = 0 := by
  simp [eligibleExpenses, h]

theorem not_filed (s f : Date) (ps : List Province) : deemedPaid false s f ps = 0 := rfl

theorem amalgamated_nil (y n : Nat) (h : 2022 < y) : employeesCounted y true n = 0 := by
  simp [employeesCounted, h]

def explain (filed : Bool) (s f : Date) (ps : List Province) : Finding :=
  ⟨decide (0 < deemedPaid filed s f ps),
    [⟨s!"Fuel charge proceeds returned: {formatCents (deemedPaid filed s f ps)}.", "ITA 127.42(2)"⟩], []⟩

end Canteen.ITA.FarmFuelCharge
