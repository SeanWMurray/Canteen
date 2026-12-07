import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Income and loss from a business or property, a proprietor's fiscal periods, and timing rules: 9, 11, 13(5.5),
# (12), (18.1), 18(9.02)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-9-11-13-12-18-9.02.txt`):

**9(1)** Income from a business or property is the profit from it for the year, subject to this Part. **(2)** A loss
is computed by the same rules (subject to section 31). **(3)** Income and loss from a property exclude capital gains
and losses on disposing of it. **11(1)** A proprietor's income from a business for a year is that for the fiscal
periods ending in the year (subject to 34.1); **(2)** references to a year in the subdivision are to those fiscal
periods.

**13(5.5)** A 20(1)(z) or (z.1) lease cancellation payment is not an outlay for the use of the property for 13(5.4).
**13(12)** A 20(1)(cc) (or 20(9)) amount paid on account of depreciable property's capital cost is deemed capital cost
allowance for the later of the year and the year the property was acquired. **13(18.1)** Natural Resources Canada's
Technical Guide to Class 43.1 and 43.2 is conclusive on engineering and scientific matters. **18(9.02)** An insurer's
outlay to acquire a policy before it is issued is for services rendered in the year it is issued.

The revenues, expenses, capital gains and losses, and fiscal periods are given.
-/

namespace Canteen.ITA.BusinessIncome

open Canteen

/-! ## Profit and loss, 9 -/

inductive Source where
  | business | property
  deriving Repr, DecidableEq, Inhabited

/-- An item in computing profit: revenue or an expense, and whether it is a capital gain or loss on disposing of the
property (excluded from property income by (3)). -/
structure Item where
  amount : Cents
  revenue : Bool
  capitalOnDisposition : Bool := false
  deriving Repr, DecidableEq, Inhabited

def counted (s : Source) (i : Item) : Bool := !(s == .property && i.capitalOnDisposition)

/-- (1), (2): the income and the loss from the source. -/
def profit (s : Source) (items : List Item) : Cents × Cents :=
  let kept := items.filter (counted s)
  let rev := ((kept.filter (·.revenue)).map (·.amount)).sum
  let exp := ((kept.filter (!·.revenue)).map (·.amount)).sum
  (rev - exp, exp - rev)

/-! ## A proprietor's fiscal periods, 11 -/

structure FiscalPeriod where
  endYear : Nat
  income : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 11(1): the proprietor's business income for a year: the fiscal periods ending in it, plus any 34.1 additional
amount (net of the previous year's, given). -/
def proprietorIncome (periods : List FiscalPeriod) (year : Nat) (additional34_1 : Cents := 0) : Cents :=
  ((periods.filter (·.endYear == year)).map (·.income)).sum + additional34_1

/-! ## Timing rules, 13(5.5), (12), (18.1), 18(9.02) -/

/-- 13(5.5): whether an amount is an outlay for the use of the property for 13(5.4). -/
def forUseOfProperty (leaseCancellation20z : Bool) (otherwise : Bool) : Bool := !leaseCancellation20z && otherwise

/-- 13(12): the year a 20(1)(cc) amount paid on account of capital cost is deemed capital cost allowance. -/
def deemedCcaYear (deductedIn acquiredIn : Nat) : Nat := max deductedIn acquiredIn

/-- 13(18.1): whether property meets the Class 43.1 or 43.2 criteria on an engineering or scientific matter: the
Technical Guide decides. -/
def meetsCriteria (engineeringMatter guide otherEvidence : Bool) : Bool := if engineeringMatter then guide else otherEvidence

/-- 18(9.02): the year an insurer's acquisition outlay is for services rendered. -/
def servicesYear (paidIn : Nat) (policyIssuedIn : Option Nat) : Nat := policyIssuedIn.getD paidIn

private theorem nat_one_sided (x y : Nat) : x - y = 0 ∨ y - x = 0 := by omega

theorem profit_one_sided (s : Source) (items : List Item) : (profit s items).1 = 0 ∨ (profit s items).2 = 0 :=
  nat_one_sided _ _

theorem single_period (p : FiscalPeriod) : proprietorIncome [p] p.endYear = p.income := by
  simp [proprietorIncome]

theorem deemed_after_acquired (d a : Nat) : a ≤ deemedCcaYear d a := Nat.le_max_right _ _

def explain (s : Source) (items : List Item) : Finding :=
  ⟨decide (0 < (profit s items).1),
    [⟨s!"Income {formatCents (profit s items).1}, loss {formatCents (profit s items).2}.", "ITA 9(1), (2), (3)"⟩], []⟩

end Canteen.ITA.BusinessIncome
