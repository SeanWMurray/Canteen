import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S78.UnpaidAmounts

/-!
# Salary deferral arrangements: subsection 248(1) "salary deferral arrangement" and "deferred amount", subsections
# 6(11) to 6(14), and Regulation 6801

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim
in `statute/ITA-248-1-SDA-6-11-14-ITR-6801.txt`):

**248(1)** A *salary deferral arrangement* in respect of a taxpayer is a plan or arrangement, funded or not, under which
any person has a right in a year to receive an amount after the year where one of the main purposes for the right is to
postpone the taxpayer's tax on salary or wages for services in the year or an earlier year (a right subject to
conditions counts unless there is a substantial risk one will not be satisfied). It excludes (a) a registered pension
plan, (a.1) a pooled registered pension plan, (b) a disability or income maintenance insurance plan with an insurer,
(c) a deferred profit sharing plan, (d) an employees profit sharing plan, (e) an employee trust, (e.1) an employee life
and health trust, (f) a group sickness or accident insurance plan, (g) a supplementary unemployment benefit plan, (h) a
149(1)(y) vacation pay trust, (i) a plan solely to train employees, (j) a professional athlete's deferral plan, (k) a
right to a bonus or similar payment for services in a year *to be paid within 3 years following the end of the year*,
and (l) a prescribed plan. A *deferred amount* at the end of a year is any amount a person has a right under the
arrangement at the end of the year to receive after it (for a trust, an amount receivable on account of the taxpayer's
salary for services in the year or before), conditional rights counting on the same terms.

**6(11)** The deferred amount at the end of a year is deemed received by the taxpayer as a 6(1)(a) benefit in the year,
to the extent not already included in the year or an earlier year. **6(12)** Interest or other amounts accrued to the
end of the year on a deferred amount (other than under a trust) are deemed to be a deferred amount for 6(11).
**6(13)** 6(11) does not apply to an arrangement established primarily for non-resident employees for services abroad,
to the extent the deferred amount is for services by an employee who was non-resident when rendering them, or was
resident for no more than 36 of the preceding 72 months and covered before becoming resident, and is not for services
in a non-excluded period of Canadian residence. **6(14)** An included arrangement that is part of a larger plan is a
separate arrangement, and a benefit received out of the plan is deemed received out of the arrangement except to the
extent it exceeds the amounts included under 6(1)(a) less those already deemed received and those deducted under
8(1)(o).

**Regulation 6801** Prescribed plans are written arrangements (a) established on or after July 28, 1986 between an
employer and employee, not to provide retirement benefits but mainly to fund a leave of absence of at least 3
consecutive months (for full-time study at a designated educational institution) or 6 consecutive months otherwise,
starting right after a deferral period of no more than 6 years, where (ii) deferrals in a year are at most 33 1/3% of
the salary otherwise expected, (iii) during the leave the employee receives no other salary from the employer or a non
arm's length person except the deferred or reduced amount and reasonable fringe benefits, (iv) income or interest
earned for the employee is paid out each year, (v) the employee returns for a period at least as long as the leave, and
(vi) all amounts are paid out by the end of the first year starting after the deferral period; (b) such leave plans
with deferrals commenced before 1987; (c) an NHL on-ice official's plan, with a Canadian-resident custodian if the
official is resident in Canada; and (d) a corporation's arrangement with an employee under which every amount is
received after death, retirement or loss of office and by the end of the next calendar year, and depends on the fair
market value of the corporation's (or a related corporation's) shares in the period from one year before that event to
payment, with no hedge against a fall in their value.

A salary deferral arrangement is outside 78(4): the employer deducts the deferred amount under 20(1)(oo) when it is
included in the employee's income, not when paid within 180 days. Purpose, risk and the facts of each plan are given.
-/

namespace Canteen.ITA.SalaryDeferral

open Canteen Canteen.ITA

/-- Regulation 6801(a): a leave of absence plan. -/
structure LeavePlan where
  /-- Established on or after July 28, 1986. -/
  afterJuly1986 : Bool := true
  /-- Not established to provide retirement benefits; mainly to fund the leave. -/
  forLeave : Bool := true
  leaveMonths : Nat
  /-- Full-time attendance at a designated educational institution. -/
  education : Bool := false
  /-- The deferral period, in months, ending when the leave starts. -/
  deferralMonths : Nat
  /-- Salary deferred in the year and salary otherwise expected. -/
  deferred : Cents
  expectedSalary : Cents
  /-- (iii) no other salary during the leave beyond the deferred amount and fringe benefits. -/
  noOtherPay : Bool := true
  /-- (iv) income or interest paid out each year. -/
  incomePaidAnnually : Bool := true
  /-- (v) the return period, in months. -/
  returnMonths : Nat
  /-- (vi) everything paid out by the end of the first year after the deferral period. -/
  paidOutPromptly : Bool := true
  deriving Repr, DecidableEq

def LeavePlan.prescribed (p : LeavePlan) : Bool :=
  p.afterJuly1986 && p.forLeave
  && decide (p.leaveMonths ≥ (if p.education then 3 else 6))
  && decide (p.deferralMonths ≤ 72)
  && decide (3 * p.deferred ≤ p.expectedSalary)
  && p.noOtherPay && p.incomePaidAnnually
  && decide (p.returnMonths ≥ p.leaveMonths)
  && p.paidOutPromptly

/-- Regulation 6801(d): a deferred share unit plan. -/
structure ShareUnitPlan where
  /-- Every amount is received after death, retirement or loss of office... -/
  afterDeparture : Bool := true
  /-- ...and by the end of the first calendar year starting after it. -/
  byEndOfNextYear : Bool := true
  /-- Amounts depend on the value of the corporation's or a related corporation's shares, from one year before the
  departure to payment. -/
  tiedToShareValue : Bool := true
  /-- An arrangement to offset a fall in the shares' value for the employee or a non-arm's length person. -/
  hedged : Bool := false
  deriving Repr, DecidableEq

def ShareUnitPlan.prescribed (p : ShareUnitPlan) : Bool :=
  p.afterDeparture && p.byEndOfNextYear && p.tiedToShareValue && !p.hedged

/-- The kind of plan under which a person has a deferred right to salary or wages. -/
inductive Plan where
  | registeredPension | pooledPension | disabilityInsurance | dpsp | epsp | employeeTrust | lifeAndHealthTrust
  | groupSickness | supplementaryUnemployment | vacationPayTrust | training | athlete
  /-- (k): a bonus for services in a year, paid the given number of months after the end of the year. -/
  | bonus (monthsAfterYearEnd : Nat)
  /-- 6801(a). -/
  | leave (p : LeavePlan)
  /-- 6801(b): a leave plan with deferrals commenced before 1987. -/
  | oldLeave
  /-- 6801(c): an NHL on-ice official; `residentCustodian` matters only if the official is resident in Canada. -/
  | official (residentInCanada residentCustodian : Bool)
  /-- 6801(d). -/
  | shareUnits (p : ShareUnitPlan)
  | other
  deriving Repr, DecidableEq

/-- 248(1) paragraphs (a) to (l): the plan is excluded from the definition. -/
def Plan.excluded : Plan → Bool
  | .bonus m => decide (m ≤ 36)
  | .leave p => p.prescribed
  | .official r c => !r || c
  | .shareUnits p => p.prescribed
  | .other => false
  | _ => true

/-- An arrangement under which a right to salary is deferred. -/
structure Arrangement where
  plan : Plan
  /-- One of the main purposes of the right is to postpone tax on salary or wages. -/
  postponesTax : Bool := true
  /-- A trust governs the arrangement. -/
  trust : Bool := false
  /-- 6(13): established primarily for non-resident employees for services abroad. -/
  forNonResidentsAbroad : Bool := false
  deriving Repr, DecidableEq

/-- 248(1) "salary deferral arrangement". -/
def Arrangement.isSda (a : Arrangement) : Bool := a.postponesTax && !a.plan.excluded

/-- A deferred right at the end of a year. -/
structure Right where
  amount : Cents
  /-- Subject to a condition with a substantial risk it will not be satisfied. -/
  substantialRisk : Bool := false
  deriving Repr, DecidableEq

/-- 248(1) "deferred amount": the rights at the end of the year, ignoring those at substantial risk. -/
def deferredAmount (rs : List Right) : Cents := (rs.filter (fun r => !r.substantialRisk)).foldr (·.amount + ·) 0

/-- One employee's position at the end of a year. -/
structure YearEnd where
  rights : List Right
  /-- 6(12): interest or other amounts accrued to the end of the year (ignored for a trust). -/
  accrued : Cents := 0
  /-- Amounts already included in this or an earlier year. -/
  priorIncluded : Cents := 0
  /-- 6(13): the employee was non-resident when rendering the services, or resident for no more than 36 of the 72
  months before and covered before becoming resident, and the amount is not for a non-excluded resident period. -/
  nonResidentServices : Bool := false
  deriving Repr, DecidableEq

/-- 6(11), (12): the deferred amount counted for the inclusion. -/
def YearEnd.counted (a : Arrangement) (y : YearEnd) : Cents :=
  deferredAmount y.rights + (if a.trust then 0 else y.accrued)

/-- 6(11) to (13): the amount deemed received as a 6(1)(a) benefit in the year. -/
def inclusion (a : Arrangement) (y : YearEnd) : Cents :=
  if !a.isSda || (a.forNonResidentsAbroad && y.nonResidentServices) then 0
  else y.counted a - y.priorIncluded

/-- 6(14)(b): of a benefit received out of the larger plan, the part deemed received out of the arrangement. -/
def fromArrangement (received included receivedBefore deducted8o : Cents) : Cents :=
  min received (included - (receivedBefore + deducted8o))

/-- The employer's deduction in the year for remuneration it owes: under 20(1)(oo) the amount included in the
employee's income if the arrangement is a salary deferral arrangement, otherwise the 78(4) split (paid within 180
days). -/
def employerDeduction (a : Arrangement) (y : YearEnd) (amount paidWithin180 : Cents) : Cents :=
  if a.isSda then inclusion a y else (UnpaidAmounts.remunerationSplit amount paidWithin180).1

def explain (a : Arrangement) (y : YearEnd) : Finding :=
  let c := formatCents
  ⟨a.isSda, [
    ⟨if a.isSda then s!"A salary deferral arrangement: {c (inclusion a y)} deemed received this year."
      else "Not a salary deferral arrangement: excluded, or no main purpose of postponing tax.",
      "ITA 248(1) salary deferral arrangement, 6(11)-(13); ITR 6801"⟩], []⟩

/-! ## Truths -/

/-- A bonus paid within 3 years of the year end is never a salary deferral arrangement. -/
theorem bonus_within_3_years (m : Nat) (h : m ≤ 36) (p t n : Bool) :
    (Arrangement.isSda ⟨.bonus m, p, t, n⟩) = false := by
  simp [Arrangement.isSda, Plan.excluded, h]

/-- An unhedged deferred share unit plan paid out by the end of the year after departure is not one. -/
theorem share_units_out (p t n : Bool) :
    (Arrangement.isSda ⟨.shareUnits {}, p, t, n⟩) = false := by
  simp [Arrangement.isSda, Plan.excluded, ShareUnitPlan.prescribed]

/-- A plan with no main purpose of postponing tax is never one. -/
theorem no_purpose (pl : Plan) (t n : Bool) : (Arrangement.isSda ⟨pl, false, t, n⟩) = false := rfl

private theorem sub_add_ge (a b : Nat) : a ≤ a - b + b := by omega

/-- Over the years, what has been included catches up with the deferred amount. -/
theorem catches_up (a : Arrangement) (y : YearEnd) (h : a.isSda = true) (hn : a.forNonResidentsAbroad = false) :
    y.counted a ≤ inclusion a y + y.priorIncluded := by
  simp only [inclusion, h, hn, Bool.not_true, Bool.false_and, Bool.or_false, Bool.false_eq_true, ite_false]
  exact sub_add_ge _ _

/-- Nothing is included twice: the inclusion never exceeds the counted amount. -/
theorem inclusion_le (a : Arrangement) (y : YearEnd) : inclusion a y ≤ y.counted a := by
  unfold inclusion; split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

/-- 6(14)(b) never deems more than was received. -/
theorem from_le (r i b d : Cents) : fromArrangement r i b d ≤ r := Nat.min_le_left _ _

/-- Outside a salary deferral arrangement the employer follows 78(4). -/
theorem employer_78_4 (a : Arrangement) (y : YearEnd) (amt p : Cents) (h : a.isSda = false) :
    employerDeduction a y amt p = min amt p := by
  simp [employerDeduction, h, UnpaidAmounts.remunerationSplit]

/-- `explain` concludes whether the plan is a salary deferral arrangement. -/
theorem explain_sound (a : Arrangement) (y : YearEnd) : (explain a y).conclusion = a.isSda := rfl

end Canteen.ITA.SalaryDeferral
