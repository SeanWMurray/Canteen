import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraph 18(1)(p): the expenses of a personal services business

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-1-p.txt`):

**18(1)(p)** A corporation may not deduct an outlay or expense made to earn income from a personal services business
(125(7)), other than (i) salary, wages and other remuneration paid in the year to an incorporated employee, (ii) the
cost of benefits and allowances provided to one, (iii) costs of selling property or negotiating contracts that the
incorporated employee could have deducted from employment income had the employee paid them under a contract
requiring it, and (iv) legal expenses of collecting amounts owed for services rendered; each only if otherwise
deductible.

Whether the business is a personal services business is decided by `SmallBusinessDeduction.personalServicesBusiness`
(and its income is not eligible for the small business deduction, and is taxed at the 123.5 additional rate); the
expenses, by category, are given.
-/

namespace Canteen.ITA.PersonalServicesExpenses

/-- The expenses of the business, by category, each otherwise deductible. -/
structure Expenses where
  /-- (i): remuneration paid in the year to an incorporated employee. -/
  remuneration : Cents := 0
  /-- (ii): benefits and allowances provided to an incorporated employee. -/
  benefits : Cents := 0
  /-- (iii): selling and contract-negotiating costs an employee could have deducted (8(1)(f) and the like). -/
  sellingCosts : Cents := 0
  /-- (iv): legal expenses of collecting amounts owed for services. -/
  collection : Cents := 0
  /-- Everything else (rent, interest, office costs, and so on). -/
  other : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Expenses.total (e : Expenses) : Cents := e.remuneration + e.benefits + e.sellingCosts + e.collection + e.other

/-- The deduction: all of it for an ordinary business; for a personal services business, only (i) to (iv). -/
def deduction (psb : Bool) (e : Expenses) : Cents :=
  if psb then e.remuneration + e.benefits + e.sellingCosts + e.collection else e.total

/-- 18(1)(p): what is denied. -/
def denied (psb : Bool) (e : Expenses) : Cents := e.total - deduction psb e

def explain (psb : Bool) (e : Expenses) : Finding :=
  let c := formatCents
  ⟨denied psb e > 0, [⟨s!"Of {c e.total} of expenses, {c (deduction psb e)} is deductible" ++
      (if psb then " (a personal services business: only the incorporated employee's pay and benefits, selling costs and collection costs)."
       else "."), "ITA 18(1)(p)"⟩], []⟩

/-! ## Truths -/

/-- A personal services business loses exactly its other expenses. -/
private theorem add_sub (a b c d o : Nat) : a + b + c + d + o - (a + b + c + d) = o := by omega

theorem psb_denied (e : Expenses) : denied true e = e.other := by
  simp only [denied, deduction, ite_true, Expenses.total]; exact add_sub _ _ _ _ _

/-- An ordinary business loses nothing. -/
theorem ordinary_nil (e : Expenses) : denied false e = 0 := by simp [denied, deduction]

end Canteen.ITA.PersonalServicesExpenses
