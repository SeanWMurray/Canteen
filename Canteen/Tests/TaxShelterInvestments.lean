import Canteen.ITA.S143_2.TaxShelterInvestments

/-!
# Tests: tax shelter investments, 143.2

Constructed examples.
-/

namespace Canteen.Tests.TaxShelterInvestments

open Canteen Canteen.ITA Canteen.ITA.TaxShelterInvestments

-- An investor buys a $100,000 limited partnership unit in a film shelter: $20,000 cash and an $80,000 promoter loan.
-- A non-recourse loan: limited-recourse.
def nonRecourse : Debt := { unpaid := 8000000, recourseLimited := true, repaymentYears := some 5, interestTerms := true }
example : nonRecourse.amount = 8000000 := by decide
-- (7): a full-recourse loan repayable over 15 years, or with interest below the prescribed rate, or with no written
-- plan: deemed limited-recourse. Over 8 years at the prescribed rate, paid on time: not.
def bank : Debt := { unpaid := 8000000, repaymentYears := some 8, interestTerms := true }
example : bank.amount = 0 ∧ ({ bank with repaymentYears := some 15 } : Debt).amount = 8000000 ∧
    ({ bank with interestTerms := false } : Debt).amount = 8000000 ∧
    ({ bank with repaymentYears := none } : Debt).amount = 8000000 := by decide
-- (12): an 8-year loan that is part of a series of refinancings beyond 10 years: deemed.
example : ({ bank with longSeries := true } : Debt).amount = 8000000 := by decide
-- (8): the partnership's own debt with recourse limited against a member.
example : ({ bank with memberLimited := true } : Debt).amount = 8000000 := by decide
-- (11): a bridge loan without terms, repaid within 60 days: not; but a non-recourse loan repaid in 60 days still is.
example : ({ bank with repaymentYears := none, promptlyRepaid := true } : Debt).amount = 0 ∧
    ({ nonRecourse with promptlyRepaid := true } : Debt).amount = 8000000 := by decide
-- (13): the loan's records are offshore and not produced: deemed.
example : ({ bank with hiddenAbroad := true } : Debt).amount = 8000000 := by decide

-- (6): the $100,000 unit financed by the non-recourse loan, with a $10,000 revenue guarantee: $10,000 recognized.
def unit : Expenditure := { amount := 10000000, debts := [nonRecourse], protections := [.benefit 1000000] }
example : unit.reduced = 1000000 := by decide
-- With the bank loan instead: $90,000.
example : ({ unit with debts := [bank] } : Expenditure).reduced = 9000000 := by decide
-- (4): a right to buy property worth $70,000, stated at $40,000: $70,000.
example : (Protection.rightToAcquire 4000000 7000000).amount = 7000000 := by decide
example : ({ unit with debts := [bank], protections := [.rightToAcquire 4000000 7000000] } : Expenditure).reduced =
    3000000 := by decide
-- (5): the promoter guarantees the investor's $80,000 bank loan, $2,000 of interest outstanding: $82,000.
example : ({ unit with debts := [bank], protections := [.guarantee 0 8000000 200000] } : Expenditure).reduced =
    1800000 := by decide
-- (3): arm's length liability insurance: no adjustment.
example : ({ unit with debts := [bank], protections := [.excepted] } : Expenditure).reduced = 10000000 := by decide
-- (6)(b)(iii): $5,000 determined for an upper-tier holder.
example : ({ unit with debts := [bank], protections := [], upperTier := 500000 } : Expenditure).reduced = 9500000 := by
  decide

-- (10): the investor repays $30,000 of the non-recourse loan: $30,000 more of the expenditure is made.
example : ({ unit with debts := [nonRecourse.repay 3000000] } : Expenditure).reduced = 4000000 := by decide

-- (6.1): a $10,000 gift financed with a $7,000 limited-recourse loan and a $1,000 guaranteed loan.
example : giftDebt [{ unpaid := 700000, recourseLimited := true, repaymentYears := none, interestTerms := false }]
    100000 = 800000 := by decide

example : unit.explain.conclusion = true := by decide

end Canteen.Tests.TaxShelterInvestments
