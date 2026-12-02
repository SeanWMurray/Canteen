import Canteen.ITA.S15.BackToBackLoans

/-!
# Tests: back-to-back shareholder loans, 15(2.16) to (2.192), and the exceptions in 15(2.2) to (2.4)

Opco deposits $1,000,000 with a bank, which lends $1,000,000 to Opco's shareholder against the deposit. Constructed
examples.
-/

namespace Canteen.Tests.BackToBackLoans

open Canteen Canteen.ITA Canteen.ITA.BackToBackLoans

def opco : Funder := { name := "Opco", funding := 100000000 }
def loan : Facts := { shareholderDebt := 100000000, funders := [opco] }

-- (2.17): the shareholder is deemed to borrow $1,000,000 from Opco.
example : applies loan = true ∧ deemedLoan loan opco = 100000000 := by decide
-- (2.19): after repaying $400,000 to the bank, $400,000 of the deemed loan is deemed repaid.
def later : Facts := { shareholderDebt := 60000000, funders := [{ opco with deemedBefore := 100000000 }] }
example : deemedRepayment later { opco with deemedBefore := 100000000 } = 40000000 ∧ deemedLoan later { opco with deemedBefore := 100000000 } = 0 := by
  decide
-- Two ultimate funders, $600,000 and $400,000, behind an $800,000 loan: shared 60:40.
def two : Facts := { shareholderDebt := 80000000, funders := [{ name := "Opco", funding := 60000000 }, { name := "Holdco", funding := 40000000 }] }
example : deemedLoan two { name := "Opco", funding := 60000000 } = 48000000 ∧ deemedLoan two { name := "Holdco", funding := 40000000 } = 32000000 := by
  decide
-- A $1,000,000 deposit behind a $500,000 loan: only $500,000.
example : deemedLoan { loan with shareholderDebt := 50000000 } opco = 50000000 := by decide
-- (2.16)(c): not linked (judged), or 15(2) already applies: no deemed loan.
example : deemedLoan { loan with linked := .judged "J-B2B" false } opco = 0 := by decide
example : deemedLoan { loan with notOtherwiseCaught := false } opco = 0 := by decide

-- (2.4)(a): a loan to an employee who is not a specified employee, because of the employment (judged).
example : ({ employee := some .notSpecified, becauseOfEmployment := .judged "J-EMP" true } : Exception).applies = true := by decide
-- … but not where it was because of a shareholding.
example : ({ employee := some .home, becauseOfEmployment := .judged "J-EMP" false } : Exception).applies = false := by decide
-- (2.3): a money-lending business with only 85% of its loans to arm's length borrowers.
example : ({ ordinaryCourseLoan := true, armsLengthLoanBp := 8500 } : Exception).applies = false := by decide
example : ({ ordinaryCourseLoan := true, armsLengthLoanBp := 9500 } : Exception).applies = true := by decide
-- (2.2): between non-residents.
example : ({ bothNonResident := true } : Exception).applies = true := by decide

end Canteen.Tests.BackToBackLoans
