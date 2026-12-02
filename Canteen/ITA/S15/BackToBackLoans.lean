import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 15(2.16) to (2.192), and (2.2) to (2.4): back-to-back shareholder loans, and the exceptions

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-15-2.16-2.192-2.2-2.4.txt`):

**15(2.16)** Subsection (2.17) applies at a time where (a) an intended borrower owes a shareholder debt to an immediate
funder, (b) 15(2) would not otherwise apply to it, (c) a funder in respect of a funding arrangement owes a debt (with
recourse limited to a funding arrangement, or that it can reasonably be concluded the arrangement depends on), or has a
specified right granted to it, and (d) one or more funders is an *ultimate funder* (one to which 15(2) would apply were
it the creditor). **(2.17)** The intended borrower is deemed to receive a loan from each ultimate funder of A × B/C − (D −
E): A the lesser of the shareholder debt and the total C owed to (or the value of specified rights granted by) ultimate
funders under funding arrangements; B the part of that for this ultimate funder; D the loans already deemed received
from it; E the deemed repayments. **(2.18), (2.19)** When the shareholder debt or a funding debt is repaid, or a
specified right falls in value or is extinguished, the borrower is deemed to repay the excess of the deemed loans (less
deemed repayments) over the new A × B/C. **(2.191)** A negative (2.17) amount is a deemed repayment.

**15(2.2)** 15(2) does not apply between non-residents. **(2.3)** Nor to a debt in the ordinary course of the creditor's
business, or a loan in the ordinary course of a money-lending business (with at least 90% of its loans owed by arm's
length borrowers), with bona fide arrangements for repayment within a reasonable time. **(2.4)** Nor to a loan (a) to an
employee who is not a specified employee, or to an employee (or spouse) (b) to acquire a home, (c) to acquire treasury
shares of the employer or a related corporation, or (d) to acquire a car for work, where (e) it is reasonable to
conclude it was received because of employment and not shareholdings, and (f) there were bona fide repayment
arrangements.

Amounts outstanding and values of specified rights are given; whether an arrangement is a funding arrangement is a fact
or a judgment call. Proportions are rounded down to the cent. The deemed loans feed `ShareholderLoans`.
-/

namespace Canteen.ITA.BackToBackLoans

/-! ## The exceptions, 15(2.2) to (2.4) -/

inductive EmployeePurpose where
  /-- (a): an employee who is not a specified employee (any purpose). -/
  | notSpecified
  | home
  | treasuryShares
  | car
  deriving Repr, DecidableEq, Inhabited

structure Exception where
  /-- (2.2): between non-resident persons. -/
  bothNonResident : Bool := false
  /-- (2.3): a debt in the ordinary course of the creditor's business, or a loan in the ordinary course of its
  money-lending business, and the share (basis points) of its loans owed by arm's length borrowers. -/
  ordinaryCourseDebt : Bool := false
  ordinaryCourseLoan : Bool := false
  armsLengthLoanBp : Nat := 10000
  /-- (2.4): the employee case, if any; (e) because of employment and not shareholdings. -/
  employee : Option EmployeePurpose := none
  becauseOfEmployment : Answer := .fact false
  /-- (2.3), (2.4)(f): bona fide repayment arrangements within a reasonable time. -/
  bonaFideRepayment : Bool := true
  deriving Repr, Inhabited

/-- 15(2.2) to (2.4): an exception applies. -/
def Exception.applies (x : Exception) : Bool :=
  x.bothNonResident ||
    ((x.ordinaryCourseDebt || (x.ordinaryCourseLoan && decide (9000 ≤ x.armsLengthLoanBp))) && x.bonaFideRepayment) ||
    (x.employee.isSome && x.becauseOfEmployment.value && x.bonaFideRepayment)

/-! ## Back-to-back loans, 15(2.16) to (2.191) -/

/-- An ultimate funder: what is owed to it under funding arrangements (or the value of specified rights it granted),
and the loans already deemed received from it and repaid. -/
structure Funder where
  name : String
  funding : Cents
  deemedBefore : Cents := 0
  repaidBefore : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- (2.16)(a): the shareholder debt outstanding. -/
  shareholderDebt : Cents
  /-- (2.16)(b): 15(2) would not otherwise apply to it. -/
  notOtherwiseCaught : Bool := true
  /-- (2.16)(c): the funding arrangements are linked (limited recourse, or reasonably concluded to depend on each other). -/
  linked : Answer := .fact true
  /-- (2.16)(d): the ultimate funders. -/
  funders : List Funder
  deriving Repr, Inhabited

/-- (2.16): the conditions. -/
def applies (f : Facts) : Bool := f.notOtherwiseCaught && f.linked.value && !f.funders.isEmpty

/-- C: the total funding by ultimate funders. -/
def c (f : Facts) : Cents := (f.funders.map (·.funding)).sum

/-- A: the lesser of the shareholder debt and C. -/
def a (f : Facts) : Cents := min f.shareholderDebt (c f)

/-- A × B/C: the funder's share of the shareholder debt. -/
def position (f : Facts) (x : Funder) : Cents := if c f = 0 then 0 else a f * x.funding / c f

/-- D − E: the funder's net deemed loans so far. -/
def outstanding (x : Funder) : Cents := x.deemedBefore - x.repaidBefore

/-- (2.17): the loan deemed received now. -/
def deemedLoan (f : Facts) (x : Funder) : Cents := if applies f then position f x - outstanding x else 0

/-- (2.19), (2.191): the repayment deemed made now. -/
def deemedRepayment (f : Facts) (x : Funder) : Cents := outstanding x - (if applies f then position f x else 0)

def explain (f : Facts) : Finding :=
  let cc := formatCents
  ⟨f.funders.any (fun x => deemedLoan f x > 0), f.funders.map fun x =>
      ⟨s!"{x.name}: its share of the {cc f.shareholderDebt} shareholder debt is {cc (position f x)}; a loan of {cc (deemedLoan f x)} " ++
        s!"is deemed received, and {cc (deemedRepayment f x)} repaid.", "ITA 15(2.17), (2.19), (2.191)"⟩,
    f.linked.judgments⟩

/-! ## Truths -/

/-- A: never more than the shareholder debt. -/
theorem a_le (f : Facts) : a f ≤ f.shareholderDebt := Nat.min_le_left _ _

/-- (2.17): a funder's share is never more than A. -/
theorem position_le (f : Facts) (x : Funder) (hx : x.funding ≤ c f) : position f x ≤ a f := by
  unfold position; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ hx) (Nat.le_of_eq (Nat.mul_comm _ _)))

private theorem one_zero (p o : Nat) : p - o = 0 ∨ o - p = 0 := by omega
private theorem catch_up (p o : Nat) : p ≤ o + (p - o) := by omega

/-- (2.17), (2.19): never a deemed loan and a deemed repayment from the same funder at once. -/
theorem not_both (f : Facts) (x : Funder) : deemedLoan f x = 0 ∨ deemedRepayment f x = 0 := by
  unfold deemedLoan deemedRepayment; split
  · exact one_zero _ _
  · exact Or.inl rfl

/-- (2.17): after the deemed loan, the net deemed loans cover the funder's share. -/
theorem covered (f : Facts) (x : Funder) (h : applies f = true) : position f x ≤ outstanding x + deemedLoan f x := by
  simp only [deemedLoan, h, ite_true]; exact catch_up _ _

/-- (2.2): between non-residents, 15(2) does not apply. -/
theorem non_residents (x : Exception) (h : x.bothNonResident = true) : x.applies = true := by simp [Exception.applies, h]

end Canteen.ITA.BackToBackLoans
