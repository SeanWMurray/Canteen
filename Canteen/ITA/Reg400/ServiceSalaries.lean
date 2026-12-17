import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg400.ProvincialAllocation

/-!
# Salaries for services to related corporations, and banks' and federal credit unions' loans and deposits: Regulations
# 402.1, 404(2) to (4) and 404.1

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-402.1-404-404.1.txt`):

**402.1(1)** If an employee of an employer performs a service in a province for a corporation that is not the
employer, the salary reasonably attributable to the service is deemed salary paid by the corporation to its employee in
its taxation year in which it is paid, if (a) when the service is performed the corporation and the employer do not
deal at arm's length and the corporation has a permanent establishment in the province, (b) the service is performed
in the normal course of the employee's employment, for the corporation in the ordinary course of its business, and is
of a type its own employees could reasonably be expected to perform, and (c) it is not otherwise included in the
corporation's salaries and wages. **(2)** It is paid to an employee of the establishment in the province where the
service was performed (or another establishment there, reasonably determined). **(3)** The employer deducts it from its
salaries and wages. **(4)** The section applies to arm's length parties if the Minister determines they arranged the
services to reduce provincial tax. **(5)** A partnership is a corporation and its fiscal period its taxation year.

**404(1)** A bank's income in a province is 1/3 of (a) its income times its wages proportion plus (b) twice its income
times its loans and deposits proportion. **(2), (3)** Loans and deposits for a year are 1/12 of the amounts outstanding at
the close of business on the last day of each month. **(4)** Bonds, stocks, debentures, items in transit and deposits
for the federal Crown are not loans or deposits. **404.1** The same for a federal credit union.

Whether each condition is met and the amounts are given.
-/

namespace Canteen.ITA.ServiceSalaries

open Canteen Canteen.ITA.ProvincialAllocation

/-- A service an employee of an employer performs for the corporation. -/
structure Service where
  /-- The salary reasonably attributable to it. -/
  salary : Cents
  /-- The province where it was performed, and the one where the employee's own establishment is. -/
  province : Nat
  employerProvince : Nat
  /-- (1)(a)(i), (4): not at arm's length, or an arrangement the Minister finds was to reduce provincial tax. -/
  nonArmsLength : Bool := true
  ministerArrangement : Bool := false
  /-- (1)(a)(ii): the corporation has an establishment in the province. -/
  establishmentThere : Bool := true
  /-- (1)(b)(i) to (iii). -/
  normalCourse : Bool := true
  ordinaryBusiness : Bool := true
  typicalOfOwnEmployees : Bool := true
  /-- (1)(c). -/
  alreadyIncluded : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 402.1(1), (4): the salary is deemed the corporation's. -/
def Service.deemed (s : Service) : Bool :=
  (s.nonArmsLength || s.ministerArrangement) && s.establishmentThere && s.normalCourse && s.ordinaryBusiness &&
    s.typicalOfOwnEmployees && !s.alreadyIncluded

/-- Add (or, with `add = false`, take away) wages at the first establishment in a place. -/
def adjustWages (add : Bool) (amt : Cents) (p : Nat) : List Establishment → List Establishment
  | [] => []
  | e :: es =>
    if e.place = p then { e with wages := if add then e.wages + amt else e.wages - amt } :: es
    else e :: adjustWages add amt p es

/-- 402.1(1), (2): the corporation's establishments with the deemed salaries added in the province of service. -/
def corporation (es : List Establishment) (ss : List Service) : List Establishment :=
  (ss.filter (·.deemed)).foldl (fun acc s => adjustWages true s.salary s.province acc) es

/-- 402.1(3): the employer's establishments with the particular salaries taken away. -/
def employer (es : List Establishment) (ss : List Service) : List Establishment :=
  (ss.filter (·.deemed)).foldl (fun acc s => adjustWages false s.salary s.employerProvince acc) es

/-- The total of the deemed salaries. -/
def deemedTotal (ss : List Service) : Cents := ((ss.filter (·.deemed)).map (·.salary)).sum

/-- 404(2) to (4): a month-end balance, less the bonds, stocks, debentures, items in transit and federal Crown deposits
in it. -/
structure MonthEnd where
  balance : Cents
  excluded : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 404(2), (3): 1/12 of the month-end amounts. -/
def yearAmount (ms : List MonthEnd) : Cents := (ms.map (fun m => m.balance - m.excluded)).sum / 12

/-- 404.1: a federal credit union's income in a province, as for a bank. -/
def federalCreditUnion (ti wagesHere wages loansHere loans : Cents) : Cents := bank ti wagesHere wages loansHere loans

def explain (ss : List Service) : Finding :=
  ⟨decide (0 < deemedTotal ss), [
    ⟨s!"Salaries of a related employer's staff for services to the corporation, deemed its own: {formatCents (deemedTotal ss)}.",
      "ITR 402.1(1) to (4)"⟩], []⟩

/-! ## Truths -/

/-- Moving salaries between establishments never changes gross revenue. -/
theorem adjust_revenue (add : Bool) (amt : Cents) (p : Nat) :
    ∀ es : List Establishment, totalRevenue (adjustWages add amt p es) = totalRevenue es
  | [] => rfl
  | e :: es => by
    unfold adjustWages; split
    · simp [totalRevenue]
    · have ih := adjust_revenue add amt p es
      simp only [totalRevenue, List.map_cons, List.sum_cons] at *
      rw [ih]

/-- An arm's length service is never deemed unless the Minister finds an arrangement to reduce provincial tax. -/
theorem arms_length (s : Service) (h1 : s.nonArmsLength = false) (h2 : s.ministerArrangement = false) :
    s.deemed = false := by
  simp [Service.deemed, h1, h2]

/-- No salary is deemed twice: an amount already in the corporation's wages is not added. -/
theorem no_double (s : Service) (h : s.alreadyIncluded = true) : s.deemed = false := by
  simp [Service.deemed, h]

/-- A federal credit union never has more income in a province than its taxable income. -/
theorem credit_union_le (ti a b c d : Cents) (h1 : a ≤ b) (h2 : c ≤ d) : federalCreditUnion ti a b c d ≤ ti :=
  bank_le ti a b c d h1 h2

/-- `explain` concludes whether any salary is deemed. -/
theorem explain_sound (ss : List Service) : (explain ss).conclusion = decide (0 < deemedTotal ss) := rfl

end Canteen.ITA.ServiceSalaries
