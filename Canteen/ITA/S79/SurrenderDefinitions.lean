import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 79 and 79.1: definitions, foreign-currency debts, later benefits and the creditor's reserves: 79(1), (5) to
# (7), 79.1(1), (2.1), (3), (4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-79-1-5-7-79.1-1-3-4.txt`):

**79(1)** A *creditor* includes a mortgagee and a conditional seller (or its assignee); a *debt* includes mortgage and
conditional sale obligations; a *person* includes a partnership; *property* excludes money and government debt; the
*specified amount* of a debt is its unpaid principal and accrued unpaid interest. **(5)** An amount included under
6(1)(a) or 15(1) that can reasonably be considered counted in A, C or D of 79(3) for property surrendered in an earlier
year is a repayment of assistance at the end of the year. **(6)** The creditor's acquisition of surrendered property is
not a payment by the debtor of a debt counted in A to D. **(7)** A foreign-currency debt is counted at the exchange rate
when issued.

**79.1(1)** The *specified cost* of a debt is its adjusted cost base (capital property), otherwise its cost amount less
the part that would be deductible as a bad debt (other than principal). **(2.1)** Foreign resource property is not seized
from a non-resident (or a partnership not wholly of residents). **(3), (4)** On a seizure, last year's 40(1)(a)(iii),
44(1)(e)(iii) and 20(1)(n) reserves for the earlier disposition of the property are reduced by the 79.1(6)(a) and (b)
amounts (so less comes back into income).

Amounts, rates and the facts are given. Exchange rates are in millionths.
-/

namespace Canteen.ITA.SurrenderDefinitions

open Canteen

/-! ## Definitions, 79(1), 79.1(1) -/

inductive Asset where
  | money | governmentDebt | other
  deriving Repr, DecidableEq, Inhabited

/-- 79(1) "property". -/
def isProperty : Asset → Bool
  | .other => true
  | _ => false

/-- 79(1) "specified amount": unpaid principal and accrued unpaid interest. -/
def specifiedAmount (principal interest : Cents) : Cents := principal + interest

/-- 79(1) "creditor": a lender, a mortgagee, or a conditional seller or its assignee. -/
def creditor (lender mortgagee conditionalSeller : Bool) : Bool := lender || mortgagee || conditionalSeller

/-- 79.1(1) "specified cost". -/
def specifiedCost (capitalProperty : Bool) (adjustedCostBase costAmount badDebtPart : Cents) : Cents :=
  if capitalProperty then adjustedCostBase else costAmount - badDebtPart

/-! ## The debtor, 79(5) to (7) -/

/-- 79(7): a foreign-currency debt's amount in Canadian dollars at the rate when issued. -/
def atIssueRate (foreign rateMicroAtIssue : Nat) : Cents := foreign * rateMicroAtIssue / 1000000

/-- 79(5): the part of a 6(1)(a) or 15(1) inclusion that is a repayment of assistance (counted in A, C or D for
property surrendered before the year). -/
def repaymentOfAssistance (inclusion attributable : Cents) (surrenderedBefore : Bool) : Cents :=
  if surrenderedBefore then min inclusion attributable else 0

/-- 79(6): the creditor's acquisition counts as no payment of a debt counted in A to D. -/
def paidByAcquisition (countedInAtoD : Bool) (otherwise : Cents) : Cents := if countedInAtoD then 0 else otherwise

/-! ## The creditor, 79.1(2.1), (3), (4) -/

/-- 79.1(2.1): foreign resource property seized. -/
def seized (foreignResource fromNonResident : Bool) (otherwise : Bool) : Bool :=
  if foreignResource && fromNonResident then false else otherwise

/-- 79.1(3), (4): the reserve deemed claimed last year, reduced by the 79.1(6)(a), (b) amounts for the seizure. -/
def reserveAfterSeizure (claimed reductions : Cents) : Cents := claimed - reductions

theorem reserve_le (c r : Cents) : reserveAfterSeizure c r ≤ c := Nat.sub_le _ _

theorem specified_le (cap : Bool) (acb ca bd : Cents) (h : cap = false) : specifiedCost cap acb ca bd ≤ ca := by
  simp [specifiedCost, h]

def explain (claimed reductions : Cents) : Finding :=
  ⟨decide (0 < reductions),
    [⟨s!"The creditor's reserve for the earlier disposition becomes {formatCents (reserveAfterSeizure claimed reductions)}.",
      "ITA 79.1(3), (4)"⟩], []⟩

end Canteen.ITA.SurrenderDefinitions
