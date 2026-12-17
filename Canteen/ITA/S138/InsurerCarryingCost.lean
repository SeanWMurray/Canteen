import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S138.MultinationalInsurers

/-!
# A life insurer's carrying cost on idle land and construction: Regulation 2410

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-2410.txt`):

**2410** For 138(4.4), the amount prescribed for an insurer's cost or capital cost of a property for a period in a
year is [(A × B) × C / 365] − D, where A is the average annual rate of interest set by reference to the rates
prescribed in section 4301 for the months (or parts of months) in the period; B is the excess of the average cost of the
property for the period over the average debt relating to its acquisition, bearing a fair market rate, outstanding in
the period; C is the number of days in the period; and D is the income from the property in the period of its owner.
The average cost is the cost at the start of the period plus each expenditure on the property in the period weighted
by the days from that day to the end of the period over the days in the period; the average debt is the debt at the
start plus each borrowing in the period so weighted, less each repayment of principal so weighted.

How 138(4.4) to (4.6) then include the amount and add it to cost is `MultinationalInsurers`. Amounts are in cents;
rates in basis points. A day in the period is counted from 0, and an amount on day k is weighted by the days from it to
the end of the period, (days − k) / days.
-/

namespace Canteen.ITA.InsurerCarryingCost

open Canteen Canteen.ITA

/-- An expenditure, borrowing or repayment on a day of the period. -/
structure Flow where
  day : Nat
  amount : Cents
  deriving Repr, Inhabited

/-- The rate prescribed by 4301 for a stretch of days in the period. -/
structure RateSpan where
  days : Nat
  rateBp : Nat
  deriving Repr, Inhabited

structure Period where
  days : Nat
  /-- The 4301 rates for the months, or parts of months, in the period. -/
  rates : List RateSpan
  costAtStart : Cents
  expenditures : List Flow := []
  /-- Debt relating to the acquisition, bearing a fair market rate of interest. -/
  debtAtStart : Cents := 0
  borrowings : List Flow := []
  repayments : List Flow := []
  /-- D: the owner's income from the property in the period. -/
  income : Cents := 0
  deriving Repr, Inhabited

/-- Each flow times the days from its day to the end of the period. -/
def Period.weighted (p : Period) (fs : List Flow) : Nat := (fs.map fun f => f.amount * (p.days - f.day)).sum

/-- The average cost and average debt, times the days in the period. -/
def Period.costDays (p : Period) : Nat := p.costAtStart * p.days + p.weighted p.expenditures

def Period.debtDays (p : Period) : Nat := p.debtAtStart * p.days + p.weighted p.borrowings - p.weighted p.repayments

/-- B, times the days in the period. -/
def Period.excessDays (p : Period) : Nat := p.costDays - p.debtDays

/-- The average annual rate times the days in the period: the rates weighted by their days. -/
def Period.rateDays (p : Period) : Nat := (p.rates.map fun r => r.days * r.rateBp).sum

def Period.averageCost (p : Period) : Cents := if p.days = 0 then 0 else p.costDays / p.days
def Period.averageDebt (p : Period) : Cents := if p.days = 0 then 0 else p.debtDays / p.days
def Period.averageRateBp (p : Period) : Nat := if p.days = 0 then 0 else p.rateDays / p.days

/-- (A × B) × C / 365: with A and B each a total over days divided by C, this is their product over C × 365. -/
def Period.carrying (p : Period) : Cents :=
  if p.days = 0 then 0 else p.excessDays * p.rateDays / (p.days * 365 * 10000)

/-- 2410: the prescribed amount, nil if the income from the property covers the carrying cost. -/
def Period.prescribed (p : Period) : Cents := p.carrying - p.income

/-- The 138(4.4) period with the prescribed amount computed. -/
def Period.toPeriod (p : Period) (kind : MultinationalInsurers.Carrying) (inCanadianBusiness : Bool := true)
    (transferred elected : Bool := false) : MultinationalInsurers.Period :=
  { kind, inCanadianBusiness, prescribed := p.prescribed, transferred, elected }

/-! ## Properties -/

/-- Fully financed at a fair market rate, the property carries no prescribed amount. -/
theorem financed_nil (p : Period) (h : p.costDays ≤ p.debtDays) : p.prescribed = 0 := by
  simp [Period.prescribed, Period.carrying, Period.excessDays, Nat.sub_eq_zero_of_le h]

/-- The prescribed amount never exceeds the carrying cost. -/
theorem le_carrying (p : Period) : p.prescribed ≤ p.carrying := Nat.sub_le _ _

/-- Income from the property reduces it dollar for dollar until it is nil. -/
theorem income_reduces (p : Period) (d : Cents) :
    ({ p with income := p.income + d }).prescribed = p.prescribed - d := by
  simp [Period.prescribed, Period.carrying, Period.excessDays, Period.costDays, Period.debtDays, Period.weighted,
    Period.rateDays, Nat.sub_sub]

def explain (p : Period) : Finding :=
  ⟨decide (0 < p.prescribed), [⟨s!"Average cost {formatCents p.averageCost}, average debt " ++
    s!"{formatCents p.averageDebt}, average rate {p.averageRateBp} bp over {p.days} days: carrying cost " ++
    s!"{formatCents p.carrying}, less income {formatCents p.income}, prescribed {formatCents p.prescribed}.",
    "ITR 2410; ITA 138(4.4)"⟩], []⟩

end Canteen.ITA.InsurerCarryingCost
