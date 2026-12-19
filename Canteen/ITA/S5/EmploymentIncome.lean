import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Income and loss from an office or employment, and payments deemed remuneration (5, 6(3), (3.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-5-6-3-3.1.txt`):

**5(1)** Income from an office or employment is the salary, wages and other remuneration, including gratuities,
received in the year. **(2)** A loss from an office or employment is computed by applying the rules for computing
income from that source. **6(3)** An amount received by one person from another (a) while the payee was the payer's
officer or employee, or (b) under an agreement made immediately before, during or immediately after the employment, is
remuneration for section 5 unless it is established that it cannot reasonably be regarded as received (c) for
accepting the office or entering the contract, (d) as remuneration for services, or (e) for a covenant about what the
employee is or is not to do before or after the employment ends. **(3.1)** An amount (other than one taxed under
6(1)(a) because of 6(11)) receivable at the end of a year for a covenant agreed more than 36 months before, that would
be employment income if received, is deemed received at the end of that year for services, and not at any other time.

Whether each receipt is for the employment, and when each covenant was agreed, are given.
-/

namespace Canteen.ITA.EmploymentIncome

open Canteen

structure Receipt where
  amount : Cents
  /-- (a): received while the payee was the payer's officer or employee. -/
  during : Bool
  /-- (b): under an agreement made immediately before, during or immediately after the employment. -/
  underAgreement : Bool := false
  /-- It is established that it cannot reasonably be regarded as received for (c), (d) or (e). -/
  notForEmployment : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 6(3): deemed remuneration. -/
def deemedRemuneration (r : Receipt) : Bool := (r.during || r.underAgreement) && !r.notForEmployment

structure Covenant where
  /-- Receivable at the end of the year and not yet received. -/
  receivable : Cents
  /-- Months from the agreement to the end of the year. -/
  monthsAgreed : Nat
  deriving Repr, DecidableEq, Inhabited

/-- 6(3.1): deemed received at the end of the year. -/
def covenantInclusion (c : Covenant) : Cents := if 36 < c.monthsAgreed then c.receivable else 0

structure Year where
  /-- 5(1): salary, wages, other remuneration and gratuities received. -/
  remuneration : Cents
  /-- Other receipts from the employer or under an agreement with it. -/
  receipts : List Receipt := []
  covenants : List Covenant := []
  /-- Inclusions under section 6. -/
  benefits : Cents := 0
  /-- Deductions under section 8. -/
  deductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def gross (y : Year) : Cents :=
  y.remuneration + ((y.receipts.filter deemedRemuneration).map Receipt.amount).sum +
    (y.covenants.map covenantInclusion).sum + y.benefits

/-- 5(1): income. -/
def income (y : Year) : Cents := gross y - y.deductions

/-- 5(2): loss. -/
def loss (y : Year) : Cents := y.deductions - gross y

def explain (y : Year) : Finding :=
  let c := formatCents
  ⟨income y > 0,
    [⟨s!"Remuneration, deemed remuneration, covenants and benefits {c (gross y)}; deductions {c y.deductions}.",
      "ITA 5(1), 6(3), (3.1)"⟩,
     ⟨if income y > 0 then s!"Employment income {c (income y)}." else s!"Employment loss {c (loss y)}.",
      "ITA 5(1), (2)"⟩],
    ["whether each receipt is for the employment", "when each covenant was agreed"]⟩

/-! ## Truths -/

/-- Income and loss are never both positive. -/
theorem not_both (y : Year) : income y = 0 ∨ loss y = 0 := by
  have key : ∀ a b : Nat, a - b = 0 ∨ b - a = 0 := by intro a b; omega
  exact key _ _

/-- A payment shown not to be for the employment is never deemed remuneration. -/
theorem shown_not (r : Receipt) (h : r.notForEmployment = true) : deemedRemuneration r = false := by
  simp [deemedRemuneration, h]

/-- A covenant agreed within 36 months adds nothing until received. -/
theorem recent_covenant (c : Covenant) (h : c.monthsAgreed ≤ 36) : covenantInclusion c = 0 := by
  have : ¬ 36 < c.monthsAgreed := Nat.not_lt.mpr h
  simp [covenantInclusion, this]

/-- `explain` concludes income exactly when there is some. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (income y > 0) := rfl

end Canteen.ITA.EmploymentIncome
