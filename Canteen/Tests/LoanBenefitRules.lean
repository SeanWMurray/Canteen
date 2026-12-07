import Canteen.ITA.S15.LoanBenefitRules

/-!
# Tests: 15(2.1), (2.11), (2.14), (2.31), (2.5), (2.51), (2.7), (3), (4), 80.4(1), (1.1), (4), (6) to (8)

Constructed examples.
-/

set_option maxRecDepth 4000

namespace Canteen.Tests.LoanBenefitRules

open Canteen Canteen.ITA Canteen.ITA.LoanBenefitRules

-- 15(2.1): the shareholder's sister: connected; an affiliated company: connected; a foreign affiliate: not.
example : connected true false false = true ∧ connected false true false = true ∧ connected true true true = false := by
  decide

-- 15(2.11): a 2024 loan from a Canadian subsidiary to its US parent, elected on 2025-05-30 for a 2025-06-30 due date:
-- pertinent; not elected: not; a 2011 loan: not.
def upstream : PertinentLoan := { owing := ⟨2024, 3, 1⟩, elected := some ⟨2025, 5, 30⟩, filingDue := ⟨2025, 6, 30⟩ }
example : upstream.qualifies = true := by decide
example : ({ upstream with elected := none } : PertinentLoan).qualifies = false := by decide
example : ({ upstream with owing := ⟨2011, 3, 1⟩ } : PertinentLoan).qualifies = false := by decide
-- (2.14): a partnership of the CRIC and a related Canadian sister: qualifying; with an unrelated member: not.
example : qualifyingCanadianPartnership [true, true] = true ∧ qualifyingCanadianPartnership [true, false] = false := by
  decide

-- 15(2.31): a partnership lender with one non-arm's length member: not at arm's length.
example : armsLengthLending [true, false] = false ∧ armsLengthLending [true, true] = true := by decide

-- 15(2.5): an employee share purchase trust funded by its private corporation: excepted.
example : employeeShareTrust true true true true = true ∧ employeeShareTrust true true true false = false := by decide
-- 15(2.51): a vendor-financed employee ownership trust buyout repayable over 15 years: excepted; 20 years: not.
example : employeeOwnershipTrust true true true 15 = true ∧ employeeOwnershipTrust true true true 20 = false := by decide
-- 15(2.7): an employee of a partnership whose holding companies share 6% and 5%: specified employee.
example : partnershipSpecifiedEmployee [600, 500] = true ∧ partnershipSpecifiedEmployee [600] = false := by decide

-- 15(3), (4): $40,000 of non-deductible income bond interest: a dividend.
example : incomeBondDividend 40000_00 false = 40000_00 ∧ incomeBondDividend 40000_00 true = 0 := by decide

-- 80.4(1): the client of a personal services business corporation lends it $200,000 interest-free for the year because
-- of its services, at a 5% prescribed rate: a $10,000 benefit; with $4,000 paid by January 30: $6,000.
example : becauseOfEmployment false true = true := by decide
example : benefit [⟨200000_00, 365, 500, none⟩] 0 0 0 = 10000_00 := by decide
example : benefit [⟨200000_00, 365, 500, none⟩] 0 4000_00 0 = 6000_00 := by decide
-- Interest the employer pays on the employee's bank loan, $3,000, reimbursed $1,000: adds $2,000.
example : benefit [] 3000_00 0 1000_00 = 2000_00 := by decide
-- (4): a home purchase loan taken at 2%, the rate now 5%: 2% for 182 days on $300,000: $2,991.78.
example : benefit [⟨300000_00, 182, 500, some 200⟩] 0 0 0 = 2991_78 := by decide
-- (6): a 25-year home loan in its seventh year is deemed received at year 5.
example : deemedReceivedYear 7 true = 5 ∧ deemedReceivedYear 7 false = 0 := by decide
-- (7): $400,000 borrowed, $350,000 used on the employee's home.
example : homePurchasePart 400000_00 350000_00 true = 350000_00 := by decide
-- Specified interest amount: $60,000 paid on $1,000,000 of funding, the deemed loan averaging $250,000: $15,000.
example : specifiedInterest 60000_00 250000_00 1000000_00 = 15000_00 := by decide

example : (explain [⟨200000_00, 365, 500, none⟩] 0 0 0).conclusion = true := by decide

end Canteen.Tests.LoanBenefitRules
