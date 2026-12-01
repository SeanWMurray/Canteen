import Canteen.ITA.S20.FinancingExpenses

/-!
# Tests: financing expenses (20(1)(e), (e.1))

Constructed examples.
-/

namespace Canteen.Tests.FinancingExpenses

open Canteen Canteen.ITA Canteen.ITA.FinancingExpenses

-- $25,000 of legal and lender's fees on a business loan: $5,000 a year.
def loanFees : Expense := { description := "fees to arrange the term loan", purpose := .borrowing, amount := 2500000 }
example : loanFees.deduction = 500000 := by decide
-- Over five full years, all of it, and nothing in a sixth.
example : loanFees.schedule 6 = [500000, 500000, 500000, 500000, 500000, 0] := by decide
-- A first year of 146 days: 146/365 of $5,000, $2,000.
example : loanFees.deduction 146 = 200000 := by decide
-- The loan repaid in year 3 with $10,000 deducted: the remaining $15,000.
example : ({ loanFees with deductedBefore := 1000000, settled := true } : Expense).deduction = 1500000 := by decide
-- Share issue costs: settlement has no effect (20(1)(e)(v) is for borrowings).
def issue : Expense := { description := "prospectus costs", purpose := .issuance, amount := 1000000, deductedBefore := 400000, settled := true }
example : issue.deduction = 200000 := by decide
-- A fee computed by reference to profit is an excluded amount.
example : ({ loanFees with excluded := true } : Expense).deduction = 0 := by decide
-- A loan used to buy a life insurance policy or exempt-income property: none.
example : ({ loanFees with exemptUse := true } : Expense).deduction = 0 := by decide
-- 20(1)(e.1): a $1,200 annual standby charge, in full; one relating to several years, not under (e.1).
example : deduction { expenses := [loanFees], fees := [⟨"the standby charge", 120000, true, false⟩] } = 620000 := by decide
example : deduction { fees := [⟨"a three-year guarantee fee", 360000, false, false⟩] } = 0 := by decide

/-! ## 20(1)(e)(vi), (f) -/

-- (e)(vi): the partnership's last fiscal period: nothing under (e), but the standby charge still under (e.1).
example : deduction { expenses := [loanFees], fees := [⟨"the standby charge", 120000, true, false⟩], ceasedPartnership := true } = 120000 := by
  decide
-- A member with 30% of the value of the interests takes 30% of the $5,000 the partnership would have deducted.
example : memberShare 500000 30 100 = 150000 := by decide

-- (f)(i): a $100,000 bond issued for $98,000, yielding 5.2% against 5% stipulated: the $2,000 discount on repayment.
def bond : Obligation := { description := "the 5% bond", principal := 10000000, issuedFor := 9800000, yieldBp := 520, interestBp := 500, paidInYear := 10000000 }
example : bond.shallow = true ∧ bond.deduction = 200000 := by decide
-- Repaid in two halves: nothing on the first, the $2,000 on the second.
example : ({ bond with paidInYear := 5000000 } : Obligation).deduction = 0 ∧
    ({ bond with paidBefore := 5000000, paidInYear := 5000000 } : Obligation).deduction = 200000 := by decide
-- (f)(ii): issued for $90,000, a deep discount: half of the $10,000.
example : ({ bond with issuedFor := 9000000, yieldBp := 700 } : Obligation).shallow = false ∧
    ({ bond with issuedFor := 9000000, yieldBp := 700 } : Obligation).deduction = 500000 := by decide
-- At 98% but yielding 7% on 5% interest (more than 4/3): still half.
example : ({ bond with yieldBp := 700 } : Obligation).deduction = 100000 := by decide
-- No interest stipulated (or issued before June 19, 1971): nothing.
example : ({ bond with qualifies := false } : Obligation).deduction = 0 := by decide
-- With the year's other financing expenses.
example : deduction { expenses := [loanFees], obligations := [bond] } = 700000 := by decide

end Canteen.Tests.FinancingExpenses
