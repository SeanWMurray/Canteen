import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 144.1: employee life and health trusts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-144.1.txt`):

**144.1(2)** A trust for employees of participating employers is an employee life and health trust if, throughout the
year, its terms (a) limit its purpose to benefits for employees and their families, all or substantially all
designated employee benefits; (b) limit distributions on wind-up; (c) require Canadian residence (or, for a cross-border
plan, residence where a participating employer resides); (d) limit its beneficiaries; (e) either (i) have a class of at
least 25% of the employee beneficiaries, at least 75% of whom are not key employees (or whose key employees' contributions
are collectively bargained), or (ii) cap each key employee's private health services plan benefits at
$2,500 × A × B/C (A, the key employee and family members covered; B/C, the fraction of the year employed full time); (f)
give key employees no better rights than that class (unless (e)(ii) is met); (g) give employers no rights but to
benefits, enforcement and prescribed payments; and (i) do not have a majority of non-arm's length trustees.

**144.1(3)** The trust cannot deduct under 104(6) in a year it is not operated in accordance with those terms (unless
its trustees did not and ought not to have known of benefits to others), or provides a benefit for which the employer
could not have deducted premiums.

**144.1(4)** An employer deducts (a) the part of its contributions made in the year that enables the trust to pay
insurance premiums, group term life insurance or designated employee benefits for the year or earlier years, and (b)
the excess, for the later year whose benefits it enables. **(5)** An independent actuary's report is presumed to fix
those parts. **(6)** Despite (4), contributions required under a fixed contribution formula (not varying with the
trust's experience), either collectively bargained or, otherwise, a required arrangement with at least 50 arm's length
employee beneficiaries, and determined by hours worked or a similar measure, are deductible for the year. **(7)** The
deductions cannot exceed the contributions made less the amounts already deducted. **(8)** A promissory note is not a
contribution; payments on it are.
-/

namespace Canteen.ITA.EmployeeHealthTrusts

structure Terms where
  /-- (a), (b), (c), (d), (g) and (i). -/
  purpose : Bool
  windUp : Bool
  residence : Bool
  beneficiaries : Bool
  employerRights : Bool
  armsLengthTrustees : Bool
  /-- (e)(i): the class's members, the employee beneficiaries, the key employees in the class, and whether key
  employees' contributions are collectively bargained. -/
  classMembers : Nat
  employeeBeneficiaries : Nat
  keyInClass : Nat
  bargained : Bool := false
  /-- (e)(ii): every key employee's private health services plan benefits within the cap. -/
  keyCapMet : Bool := false
  /-- (f): key employees' rights no better than the class's. -/
  keyNoBetter : Bool
  deriving Repr

/-- (e)(i). -/
def Terms.broadClass (t : Terms) : Bool :=
  4 * t.classMembers ≥ t.employeeBeneficiaries && (4 * t.keyInClass ≤ t.classMembers || t.bargained)

/-- (e)(ii): $2,500 × A × B/C. -/
def keyCap (covered fullTimeDays daysInYear : Nat) : Cents :=
  if daysInYear = 0 then 0 else 250000 * covered * fullTimeDays / daysInYear

/-- 144.1(2). -/
def Terms.elht (t : Terms) : Bool :=
  t.purpose && t.windUp && t.residence && t.beneficiaries && t.employerRights && t.armsLengthTrustees &&
    (t.broadClass || t.keyCapMet) && (t.keyCapMet || t.keyNoBetter)

/-- 144.1(3): whether the trust may deduct under 104(6). -/
def trustMayDeduct (t : Terms) (operatedSo excused nondeductibleBenefit : Bool) : Bool :=
  t.elht && (operatedSo || excused) && !nondeductibleBenefit

structure Year where
  /-- Contributions in the year, including payments on a promissory note (8), not the note itself. -/
  contributions : Cents
  /-- (4)(a), (b): the premiums and benefits for this year and earlier years that contributions (of this year or
  earlier) enable the trust to pay. -/
  benefitsEnabled : Cents
  /-- (6): the contribution required for the year under a qualifying fixed formula, if one applies. -/
  required : Option Cents := none
  deriving Repr

/-- The year's deduction: (4) or (6), within (7). -/
def deduction (contributed deducted : Cents) (y : Year) : Cents :=
  let room := contributed + y.contributions - deducted
  match y.required with
  | some r => min r room
  | none => min y.benefitsEnabled room

/-- The deductions year by year, carrying the contributions made (A) and deducted (B). -/
def run (contributed deducted : Cents) : List Year → List Cents
  | [] => []
  | y :: ys => deduction contributed deducted y :: run (contributed + y.contributions) (deducted + deduction contributed deducted y) ys

/-! ## Results -/

/-- (7): never more than contributed and not yet deducted. -/
theorem deduction_le (c d : Cents) (y : Year) : deduction c d y ≤ c + y.contributions - d := by
  unfold deduction
  split <;> exact Nat.min_le_right _ _

/-- (4): without a fixed formula, never more than the benefits the contributions fund. -/
theorem deduction_le_benefits (c d : Cents) (y : Year) (h : y.required = none) : deduction c d y ≤ y.benefitsEnabled := by
  simp only [deduction, h]
  exact Nat.min_le_left _ _

private theorem step (c d x t e r : Nat) (he : e ≤ c + x - d) (hr : r ≤ c + x + t - (d + e)) :
    e + r ≤ c + (x + t) - d := by omega

/-- (7) over the years: the total deducted never exceeds the total contributed. -/
theorem total_le (c d : Cents) (ys : List Year) : (run c d ys).sum ≤ c + (ys.map (·.contributions)).sum - d := by
  induction ys generalizing c d with
  | nil => exact Nat.zero_le _
  | cons y ys ih =>
    simp only [run, List.sum_cons, List.map_cons]
    exact step _ _ _ _ _ _ (deduction_le c d y) (ih (c + y.contributions) (d + deduction c d y))

theorem keyCap_full (n : Nat) : keyCap n 365 365 = 250000 * n := by
  unfold keyCap
  simp

def explain (c d : Cents) (y : Year) : Finding :=
  ⟨deduction c d y > 0, [⟨s!"Employee life and health trust contributions deductible: {formatCents (deduction c d y)}.", "ITA 144.1(4), (7)"⟩], []⟩

end Canteen.ITA.EmployeeHealthTrusts
