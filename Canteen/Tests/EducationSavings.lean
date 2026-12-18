import Canteen.ITA.S146_1.EducationSavings

/-!
# Tests: RESP payments, accumulated income payments and excess contributions (146.1, Parts X.4 and X.5)

Constructed examples.
-/

namespace Canteen.Tests.EducationSavings

open Canteen Canteen.ITA Canteen.ITA.EducationSavings

-- A student receives $8,000 of educational assistance payments: all income, no Part X.5 tax.
def student : Recipient := { payments := [.educationalAssistance 800000] }
example : inclusion student = 800000 ∧ partX5 student = 0 := by decide

-- Mei, the subscriber, takes back her $36,000 of contributions (not income) and a $30,000 accumulated income payment
-- (income). She deducts $20,000 of RRSP contributions, so $10,000 is taxed at 20%: $2,000.
def mei : Recipient :=
  { payments := [.refundOfPayments 3600000, .accumulatedIncome 3000000 true], rrspDeduction := 2000000 }
example : inclusion mei = 3000000 := by decide
example : offset mei = 2000000 ∧ partX5 mei = 200000 := by decide
-- In Quebec the federal rate is 12%: $1,200.
example : partX5 { mei with quebec := true } = 120000 := by decide

-- A later $60,000 payment with a $60,000 RRSP deduction: only $35,000 of the $50,000 offset is left after $15,000 used
-- earlier, so $25,000 is taxed: $5,000.
def later : Recipient :=
  { payments := [.accumulatedIncome 6000000 true], rrspDeduction := 6000000, priorOffsets := 1500000 }
example : offset later = 3500000 ∧ partX5 later = 500000 := by decide

-- A payment to a grandparent who is not a subscriber is taxed with no RRSP offset.
example : partX5 { payments := [.accumulatedIncome 1000000 false], rrspDeduction := 1000000 } = 200000 := by decide

-- A payment rolled into the student's RDSP under 146.1(1.2) is neither.
example : inclusion { payments := [.accumulatedIncome 1000000 true true] } = 0 := by decide

-- Over-contributing: $45,000 went in before 2026 and parents and grandparents put in $10,000 in 2026, $5,000 too much.
-- The mother put in $6,000 of the $10,000, so her share is $3,000 and her tax is $30 a month until withdrawn.
example : excessAmount 2026 4500000 1000000 = 500000 := by decide
example : share 600000 1000000 500000 = 300000 := by decide
example : monthTax 300000 0 = 3000 ∧ monthTax 300000 300000 = 0 := by decide

-- An RESP trust holding a non-qualified investment pays tax on that income only.
example : ({ nonQualifiedIncome := 50000, otherIncome := 900000 } : TrustYear).taxable = 50000 := by decide

#guard (explain student).conclusion
#guard !(explain mei).conclusion

end Canteen.Tests.EducationSavings
