import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# A business owner's private health services plan premiums, and an employer's employee benefit plan contributions:
# 20.01, 32.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20.01-32.1.txt`):

**20.01(1)** An individual actively engaged in a business (directly or as a partner) may deduct private health services
plan premiums for themselves, their spouse or common-law partner and household, if (a) in the year or the one before,
their business income was more than half their income, or their income was no more than $10,000 more than it; and (b)
the contract is with an insurer or trust company, a plan administrator, or an exempt business or professional
organization or union of which they (or most employees) are members. **(2)** (a) Nothing deducted twice, or also claimed
as a medical expense; (b) for a period throughout which one or more full-time (not temporary or seasonal) employees with
three months' service are employed in the business (or one of the individual's, a majority-interest partnership's or an
affiliated corporation's) and arm's length employees covered are at least half of all covered owners and employees, the
deduction is limited to the cost of equivalent coverage for each arm's length such employee; (c) otherwise, to (days/365)
× ($1,500 for each covered adult in the family and $750 for each minor in the household); (d) and, if there are arm's
length such employees, also to the equivalent coverage cost for them. **(3)** The cost of equivalent coverage is what
identical coverage would cost the owner, times the share of the employee's cost that the owner pays.

**32.1(1)** An employer deducts (a) what the custodian of an employee benefit plan allocates to it, up to its
contributions less earlier deductions and returns; and (b) once the plan's obligations to its employees are satisfied
and nothing can revert to it, the rest of its contributions. **(2)** The custodian allocates each year to contributors
the excess of the plan's payments to employees (the taxable part) and their heirs over its income; **(3)** whose income is
a trust's income without 104(4) to (24), and otherwise the non-capital part of its payments.

Incomes, premiums, costs, days and counts are given; the equivalent coverage limit uses the least such cost.
-/

namespace Canteen.ITA.PlanDeductions

open Canteen

/-! ## Private health services plans, 20.01 -/

/-- (1)(a), in the year or the one before (each without 20.01 and Subdivision E). -/
def eligibleIn (businessIncome income : Cents) : Bool :=
  decide (income < 2 * businessIncome) || decide (income ≤ 10000_00 + businessIncome)

inductive Insurer where
  | insurerOrTrustCompany | planAdministrator | exemptOrganization | other
  deriving Repr, DecidableEq, Inhabited

/-- (1)(b). -/
def Insurer.qualifies : Insurer → Bool
  | .other => false
  | _ => true

structure Employee where
  armsLength : Bool := true
  /-- Full-time (not temporary or seasonal) with at least three months' service since last hired. -/
  fullTimeServiced : Bool := true
  covered : Bool := true
  /-- (3): the owner's cost of coverage identical to this employee's, and the percentage (basis points) of the
  employee's coverage cost the owner pays. -/
  identicalCost : Cents := 0
  paidBp : Nat := 10000
  deriving Repr, DecidableEq, Inhabited

/-- (3): the cost of equivalent coverage in respect of the employee. -/
def Employee.equivalentCost (e : Employee) : Cents := e.identicalCost * e.paidBp / 10000

structure Period where
  days : Nat
  premium : Cents
  /-- Covered: the individual and spouse, and household members 18 or older; and household minors. -/
  adults : Nat
  minors : Nat := 0
  /-- Owners carrying on the business who are covered. -/
  ownersCovered : Nat := 1
  employees : List Employee := []
  deriving Repr, DecidableEq, Inhabited

/-- The arm's length full-time employees with three months' service, (2)(b)(i). -/
def Period.qualifyingArmsLength (p : Period) : List Employee :=
  p.employees.filter fun e => e.armsLength && e.fullTimeServiced

/-- (2)(b)(ii): arm's length covered employees are at least half of covered owners and employees. -/
def Period.halfTest (p : Period) : Bool :=
  let al := (p.employees.filter fun e => e.armsLength && e.covered).length
  decide (p.ownersCovered + (p.employees.filter (·.covered)).length ≤ 2 * al)

/-- The least cost of equivalent coverage, if any qualifying employee. -/
def leastEquivalent : List Employee → Option Cents
  | [] => none
  | e :: es => some ((leastEquivalent es).elim e.equivalentCost (min e.equivalentCost))

/-- (2)(c): (A/365) × (B + C). -/
def Period.formula (p : Period) : Cents := p.days * (1500_00 * p.adults + 750_00 * p.minors) / 365

/-- (2)(b) to (d): the limit for the period. -/
def Period.limit (p : Period) : Cents :=
  match leastEquivalent p.qualifyingArmsLength with
  | some c => if p.halfTest then c else min p.formula c
  | none => p.formula

/-- (1), (2): the deduction. -/
def phspDeduction (eligible : Bool) (ins : Insurer) (claimedElsewhere : Bool) (ps : List Period) : Cents :=
  if eligible && ins.qualifies && !claimedElsewhere then (ps.map fun p => min p.premium p.limit).sum else 0

/-! ## Employee benefit plans, 32.1 -/

/-- (2), (3): the amount the custodian allocates to contributors. -/
def custodianAllocation (toEmployees toHeirs planIncome : Cents) : Cents := toEmployees + toHeirs - planIncome

/-- (3)(b): a non-trust plan's income: each payment's non-capital part. -/
def planIncome (payments : List (Cents × Cents)) : Cents := (payments.map fun (p, cap) => p - cap).sum

/-- (1)(a): the employer's deduction of its allocation. -/
def allocatedDeduction (allocated contributions deductedBefore returned : Cents) : Cents :=
  min allocated (contributions - deductedBefore - returned)

/-- (1)(b): on the plan's completion, the rest of its contributions. -/
def terminalDeduction (completed : Bool) (contributions deductedBefore deductedA returned : Cents) : Cents :=
  if completed then contributions - deductedBefore - deductedA - returned else 0

theorem phsp_le (e : Bool) (i : Insurer) (c : Bool) (ps : List Period) :
    phspDeduction e i c ps ≤ (ps.map (·.premium)).sum := by
  unfold phspDeduction; split
  · induction ps with
    | nil => exact Nat.le_refl _
    | cons p ps ih => simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add (Nat.min_le_left _ _) ih
  · exact Nat.zero_le _

theorem allocated_le (a c d r : Cents) : allocatedDeduction a c d r ≤ a := Nat.min_le_left _ _

theorem no_completion (c d a r : Cents) : terminalDeduction false c d a r = 0 := rfl

def explain (eligible : Bool) (ins : Insurer) (ps : List Period) : Finding :=
  ⟨decide (0 < phspDeduction eligible ins false ps),
    [⟨s!"The business owner deducts {formatCents (phspDeduction eligible ins false ps)} of private health services plan premiums.",
      "ITA 20.01(1), (2)"⟩], []⟩

end Canteen.ITA.PlanDeductions
