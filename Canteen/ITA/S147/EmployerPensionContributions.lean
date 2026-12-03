import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 147.2(1) to (3), (7), (8); Regulation 8516: an employer's contributions to a registered pension plan

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-147.2-1-3-7-8-ITR-8516.txt`, with 20(1)(q)):

**147.2(1)** An employer deducts its contributions to a registered pension plan for its employees or former employees,
made in the year or within 120 days after it, to the extent that (a) a money purchase contribution was made for
periods before the year end, as the plan is registered or under 147.1(20); (b) a defined benefit contribution (other
than to a specified multi-employer plan) is an *eligible contribution*, funds benefits for periods before the year end,
and complies with 147.1(10); (c) a specified multi-employer plan contribution was made as the plan is registered for
periods before the year end; and (d) it was not deducted for an earlier year.

**147.2(2)** A defined benefit contribution is eligible if it is prescribed, or made on an actuary's recommendation
that it is needed for the plan to have enough assets to pay the employer's employees' benefits, where (a) the
recommendation rests on a valuation (i) effective no more than 4 years before the contribution, (ii) with a funding
method reasonably matching contributions to accruing benefits, (iii) on reasonable assumptions, (iv) under generally
accepted actuarial principles, (v) meeting prescribed conditions and (vi) reasonably apportioned among employers; and (b)
the Minister approves it. (d) The recommendation may disregard plan assets up to the lesser of the employer's actuarial
surplus and 25% of its actuarial liabilities. **(3)** The actuary's report is filed with the Minister.

**Reg. 8516(1) to (3)** Prescribed contributions: (2) a contribution recommended so that, if the plan were terminated,
it would have enough assets to pay the benefits accrued (a solvency valuation), and (3) one required by the *Pension
Benefits Standards Act, 1985* or provincial law; each on a valuation no more than 4 years old with reasonable
assumptions and apportionment, approved by the Minister, to a plan that is not a designated plan.

**147.2(7)** An amount paid to the plan under a letter of credit for the employer's funding obligations, where the
pension standards law permits it, is the employer's eligible contribution if it would have been one. **(8)** A predecessor
employer's former employees with defined benefits for their service with it are the employer's former employees.

The recommendation is modelled as the funding shortfall: actuarial liabilities and the current service cost, less the
assets counted (assets less what may be disregarded). Days are counted from a fixed origin; 4 years is 1,461 days.
-/

namespace Canteen.ITA.EmployerPensionContributions

inductive Provision | moneyPurchase | definedBenefit | multiEmployer
  deriving DecidableEq, Repr

/-- The basis of the actuary's recommendation: a going-concern valuation under 147.2(2), a solvency valuation under
Reg. 8516(2), or a pension standards requirement under 8516(3). -/
inductive Basis | goingConcern | solvency | pensionStandards
  deriving DecidableEq, Repr

structure Valuation where
  basis : Basis := .goingConcern
  effectiveDay : Nat
  /-- (a)(ii): a funding method reasonably matching contributions with accruing benefits. -/
  fundingMethod : Bool := true
  /-- (a)(iii), 8516(2)(b)(ii), (3)(b)(ii): reasonable assumptions. -/
  assumptions : Bool := true
  /-- (a)(iv), 8516(2)(b)(iii): generally accepted actuarial principles (on a termination basis for 8516(2)). -/
  principles : Bool := true
  /-- (a)(v): prescribed conditions. -/
  prescribedConditions : Bool := true
  /-- (a)(vi), 8516(2)(b)(iv), (3)(b)(iii): reasonable apportionment among employers. -/
  apportioned : Bool := true
  /-- (b), 8516(2)(c), (3)(c). -/
  approved : Bool := true
  /-- 8516(2)(d), (3)(d): the plan is a designated plan. -/
  designatedPlan : Bool := false
  /-- 8516(3)(a)(i): required under the pension standards law. -/
  required : Bool := true
  /-- The employer's apportioned actuarial liabilities, current service cost to the year end, and assets. -/
  liabilities : Cents
  currentServiceCost : Cents := 0
  assets : Cents
  deriving Repr

/-- Four years of days. -/
def fourYears : Nat := 1461

/-- The conditions on the valuation and recommendation for a contribution made on `day`. -/
def Valuation.supports (v : Valuation) (day : Nat) : Bool :=
  decide (v.effectiveDay ≤ day ∧ day ≤ v.effectiveDay + fourYears) && v.assumptions && v.apportioned && v.approved &&
  match v.basis with
  | .goingConcern => v.fundingMethod && v.principles && v.prescribedConditions
  | .solvency => v.principles && !v.designatedPlan
  | .pensionStandards => v.required && !v.designatedPlan

/-- 147.2(2)(d): the assets the recommendation may disregard: the lesser of the surplus and 25% of the liabilities. -/
def Valuation.disregarded (v : Valuation) : Cents := min (v.assets - v.liabilities) (v.liabilities / 4)

/-- The most the actuary can recommend: liabilities and current service cost, less the assets counted. The
disregard is a going-concern rule (147.2(2)(d)); the prescribed contributions count all the assets. -/
def Valuation.recommendation (v : Valuation) : Cents :=
  let counted := if v.basis = .goingConcern then v.assets - v.disregarded else v.assets
  v.liabilities + v.currentServiceCost - counted

structure Contribution where
  amount : Cents
  day : Nat
  provision : Provision
  /-- For periods before the end of the year. -/
  priorPeriods : Bool := true
  /-- As the plan is registered, or under 147.1(20). -/
  asRegistered : Bool := true
  /-- 147.1(10). -/
  complies : Bool := true
  deductedEarlier : Bool := false
  /-- For the employer's employees or former employees. -/
  ownEmployees : Bool := true
  /-- 147.2(8): for a predecessor employer's former employees, with defined benefits for their service with it. -/
  predecessorEmployees : Bool := false
  /-- 147.2(7): paid by the issuer of a letter of credit; `permitted` by the pension standards law. -/
  letterOfCredit : Bool := false
  permitted : Bool := true
  deriving Repr

/-- 147.2(1): made in the year or within 120 days after. -/
def Contribution.inWindow (c : Contribution) (yearStart yearEnd : Nat) : Bool :=
  decide (yearStart ≤ c.day ∧ c.day ≤ yearEnd + 120)

/-- Whom the contribution is for: the employer's own, or (8) a predecessor's former defined benefit members. -/
def Contribution.employees (c : Contribution) : Bool :=
  c.ownEmployees || (c.predecessorEmployees && c.provision == .definedBenefit)

/-- The conditions of 147.2(1) other than the eligible contribution limit. -/
def Contribution.qualifies (c : Contribution) (yearStart yearEnd : Nat) : Bool :=
  c.inWindow yearStart yearEnd && c.employees && !c.deductedEarlier && c.priorPeriods &&
  (!c.letterOfCredit || (c.permitted && c.provision == .definedBenefit)) &&
  match c.provision with
  | .moneyPurchase | .multiEmployer => c.asRegistered
  | .definedBenefit => c.complies

def sumOf : List Contribution → Cents
  | [] => 0
  | c :: cs => c.amount + sumOf cs

/-- 147.2(1), 20(1)(q): the year's deduction. Money purchase and multi-employer contributions count in full; defined
benefit contributions count to the extent of the recommendation, if the valuation supports the last of them. -/
def deduction (yearStart yearEnd : Nat) (cs : List Contribution) (v : Option Valuation) : Cents :=
  let q := cs.filter (·.qualifies yearStart yearEnd)
  let other := sumOf (q.filter (·.provision != .definedBenefit))
  let db := q.filter (·.provision == .definedBenefit)
  let eligible := match v with
    | none => 0
    | some v => if db.all (fun c => v.supports c.day) then min (sumOf db) v.recommendation else 0
  other + eligible

/-! ## Results -/

private theorem sum_filter_le (p : Contribution → Bool) : ∀ cs, sumOf (cs.filter p) ≤ sumOf cs
  | [] => Nat.le_refl _
  | c :: cs => by
    have ih := sum_filter_le p cs
    simp only [List.filter_cons]
    split
    · simp only [sumOf]; exact Nat.add_le_add_left ih _
    · simp only [sumOf]; exact Nat.le_trans ih (Nat.le_add_left _ _)

private theorem split_le (a b c : Nat) (h : a + b ≤ c) (x : Nat) (hx : x ≤ b) : a + x ≤ c := by omega

private theorem l1 (x a b s : Nat) (h : a + b = s) : x + a + b = x + s := by omega
private theorem l2 (x a b s : Nat) (h : a + b = s) : a + (x + b) = x + s := by omega

private theorem sum_split (p : Contribution → Bool) : ∀ cs,
    sumOf (cs.filter (fun c => !p c)) + sumOf (cs.filter p) = sumOf cs
  | [] => rfl
  | c :: cs => by
    have ih := sum_split p cs
    cases hc : p c
    · simp only [List.filter_cons, hc, Bool.not_false, ite_true, Bool.false_eq_true, ite_false, sumOf]
      exact l1 _ _ _ _ ih
    · simp only [List.filter_cons, hc, Bool.not_true, ite_true, Bool.false_eq_true, ite_false, sumOf]
      exact l2 _ _ _ _ ih

/-- The deduction never exceeds the contributions. -/
theorem deduction_le (s e : Nat) (cs : List Contribution) (v : Option Valuation) :
    deduction s e cs v ≤ sumOf cs := by
  unfold deduction
  have hsplit := sum_split (fun c => c.provision == .definedBenefit) (cs.filter (·.qualifies s e))
  have hq := sum_filter_le (·.qualifies s e) cs
  have hne : (fun c : Contribution => c.provision != .definedBenefit) =
      (fun c => !(c.provision == .definedBenefit)) := by funext c; simp [bne]
  rw [hne]
  apply split_le _ _ _ (Nat.le_trans (Nat.le_of_eq hsplit) hq)
  cases v with
  | none => exact Nat.zero_le _
  | some v =>
    dsimp only
    split
    · exact Nat.min_le_left _ _
    · exact Nat.zero_le _

/-- 147.2(2)(d): the disregard is at most 25% of the liabilities, and at most the surplus. -/
theorem disregard_le (v : Valuation) :
    v.disregarded ≤ v.liabilities / 4 ∧ v.disregarded ≤ v.assets - v.liabilities :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

private theorem csc_lemma (l c a : Nat) (h : a ≤ l + l / 4) :
    l + c - (a - min (a - l) (l / 4)) ≥ c := by omega

/-- While the surplus is no more than 25% of the liabilities, the employer may keep funding the current service cost. -/
theorem current_service (v : Valuation) (hb : v.basis = .goingConcern) (h : v.assets ≤ v.liabilities + v.liabilities / 4) :
    v.recommendation ≥ v.currentServiceCost := by
  simp only [Valuation.recommendation, hb, ite_true, Valuation.disregarded]
  exact csc_lemma _ _ _ h

private theorem holiday_lemma (l c a : Nat) (h : l + l / 4 + c ≤ a) : l + c - (a - min (a - l) (l / 4)) = 0 := by omega

/-- Beyond that, a surplus covering the current service cost leaves nothing to recommend: a contribution holiday. -/
theorem holiday (v : Valuation) (hb : v.basis = .goingConcern)
    (h : v.liabilities + v.liabilities / 4 + v.currentServiceCost ≤ v.assets) : v.recommendation = 0 := by
  simp only [Valuation.recommendation, hb, ite_true, Valuation.disregarded]
  exact holiday_lemma _ _ _ h

/-- 147.2(1): a contribution more than 120 days after the year end is not deductible for that year. -/
theorem late (c : Contribution) (s e : Nat) (h : e + 120 < c.day) : c.qualifies s e = false := by
  simp [Contribution.qualifies, Contribution.inWindow]; omega

/-- (d): never deducted twice. -/
theorem once (c : Contribution) (s e : Nat) (h : c.deductedEarlier = true) : c.qualifies s e = false := by
  simp [Contribution.qualifies, h]

/-- 8516(2)(d), (3)(d): a designated plan gets no prescribed contributions. -/
theorem designated (v : Valuation) (day : Nat) (hb : v.basis ≠ .goingConcern) (h : v.designatedPlan = true) :
    v.supports day = false := by
  cases hv : v.basis <;> simp_all [Valuation.supports]

def explain (s e : Nat) (cs : List Contribution) (v : Option Valuation) : Finding :=
  ⟨true, [⟨s!"Registered pension plan contributions deductible for the year: {formatCents (deduction s e cs v)} of {formatCents (sumOf cs)}.",
    "ITA 20(1)(q), 147.2(1), (2); ITR 8516"⟩], []⟩

end Canteen.ITA.EmployerPensionContributions
