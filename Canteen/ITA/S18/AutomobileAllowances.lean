import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Automobile allowances: 18(1)(r), 6(1)(b)(v), (vii.1), (x), (xi) and Regulation 7306

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-6-1-b-18-1-r-ITR-7306.txt`):

**18(1)(r)** No deduction is allowed for an allowance paid or payable for an individual's use of an automobile, to the
extent it exceeds the amount determined by prescribed rules, unless the allowance must be included in the individual's
income. **Regulation 7306** That amount, for the kilometres an individual drives in a year to earn income, is 66 cents
a kilometre, plus 6 cents a kilometre for the first 5,000, plus 4 cents a kilometre driven in Yukon, the Northwest
Territories or Nunavut.

**6(1)(b)** An employee includes allowances in income, except (v) reasonable travel allowances to an employee selling
property or negotiating contracts for the employer, and (vii.1) reasonable allowances to any other employee for the use
of a motor vehicle in the course of employment. For (v), (vi) and (vii.1), a motor vehicle allowance is deemed not
reasonable (x) if the use is not measured solely by the kilometres driven in the course of the employment, or (xi) if
the employee is also reimbursed for expenses of the same use (other than supplementary business insurance, tolls or
ferries, where the allowance was set without regard to them).

So a per-kilometre allowance that is reasonable and not doubled by a reimbursement is tax-free to the employee and
deductible by the employer only up to the prescribed amount; a flat or doubled allowance is taxable to the employee and
deductible in full. Amounts are in cents.
-/

namespace Canteen.ITA.AutomobileAllowances

open Canteen

/-! ## The prescribed amount, Regulation 7306 -/

/-- 7306(a) to (c), for the year's income-earning kilometres, of which `northernKm` were in the territories. -/
def prescribed (km northernKm : Nat) : Cents := 66 * km + 6 * min 5000 km + 4 * northernKm

/-! ## Whether the allowance is income to the individual, 6(1)(b) -/

structure Allowance where
  amount : Cents
  /-- An employee receiving it from the employer (a partner, contractor or shareholder is outside 6(1)(b)). -/
  employee : Bool := true
  /-- Reasonable in amount for the use: a judgment. -/
  reasonableAmount : Bool := true
  /-- (x): measured solely by the kilometres driven in the course of the employment. -/
  perKilometre : Bool := true
  /-- (xi): the employee is also reimbursed for expenses of the same use, other than supplementary business insurance,
  tolls or ferry charges that the allowance ignored. -/
  alsoReimbursed : Bool := false
  /-- For someone outside 6(1)(b): whether another provision (15(1), for a shareholder) includes it. -/
  includedOtherwise : Bool := false
  deriving Repr, Inhabited

/-- 6(1)(b)(v), (vii.1) read with (x) and (xi): a reasonable motor vehicle allowance. -/
def Allowance.reasonable (a : Allowance) : Bool := a.reasonableAmount && a.perKilometre && !a.alsoReimbursed

/-- Whether the allowance is required to be included in the individual's income. -/
def Allowance.included (a : Allowance) : Bool := if a.employee then !a.reasonable else a.includedOtherwise

/-! ## The payer's deduction, 18(1)(r) -/

/-- An individual's allowances for the year, and the kilometres the individual drove to earn income. -/
structure Individual where
  allowances : List Allowance
  km : Nat
  northernKm : Nat := 0
  deriving Repr, Inhabited

def Individual.includedTotal (i : Individual) : Cents := ((i.allowances.filter (·.included)).map (·.amount)).sum
def Individual.excludedTotal (i : Individual) : Cents :=
  ((i.allowances.filter fun a => !a.included).map (·.amount)).sum

def Individual.limit (i : Individual) : Cents := prescribed i.km i.northernKm

/-- The allowances the payer deducts: those included in the individual's income in full, the rest up to 7306. -/
def Individual.deductible (i : Individual) : Cents := i.includedTotal + min i.excludedTotal i.limit

/-- What 18(1)(r) denies. -/
def Individual.denied (i : Individual) : Cents := i.excludedTotal - i.limit

/-! ## Properties -/

/-- The deduction and the denial together are the allowances paid. -/
theorem deductible_add_denied (i : Individual) : i.deductible + i.denied = i.includedTotal + i.excludedTotal := by
  simp only [Individual.deductible, Individual.denied]
  rcases Nat.le_total i.excludedTotal i.limit with h | h
  · rw [Nat.min_eq_left h, Nat.sub_eq_zero_of_le h, Nat.add_zero]
  · rw [Nat.min_eq_right h, Nat.add_assoc, Nat.add_sub_cancel' h]

/-- An allowance not measured by kilometres is income to the employee, so the employer deducts it in full. -/
theorem flat_included (a : Allowance) (he : a.employee = true) (hk : a.perKilometre = false) : a.included = true := by
  simp [Allowance.included, Allowance.reasonable, he, hk]

/-- An allowance taxed to the employee is never limited. -/
theorem included_full (a : Allowance) (km n : Nat) (h : a.included = true) :
    ({ allowances := [a], km, northernKm := n } : Individual).deductible = a.amount := by
  simp [Individual.deductible, Individual.includedTotal, Individual.excludedTotal, h]

/-- The first 5,000 kilometres are worth 72 cents each, and those after 66 cents. -/
theorem rates : prescribed 5000 0 = 3600_00 ∧ prescribed 15000 0 = 3600_00 + 6600_00 := by decide

def explain (i : Individual) : Finding :=
  ⟨decide (0 < i.denied), [⟨s!"Allowances taxed to the individual {formatCents i.includedTotal}; tax-free " ++
    s!"{formatCents i.excludedTotal} against the prescribed {formatCents i.limit} for {i.km} km: deductible " ++
    s!"{formatCents i.deductible}, denied {formatCents i.denied}.", "ITA 18(1)(r), 6(1)(b); ITR 7306"⟩], []⟩

end Canteen.ITA.AutomobileAllowances
