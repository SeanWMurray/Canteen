import Canteen.ITA.S18.EmployerArrangements

/-!
# Tests: employer arrangements, tax under the Act and the hybrid mismatch reversal (18(1), 20(1), 12(1))

Constructed examples.
-/

namespace Canteen.Tests.EmployerArrangements

open Canteen Canteen.ITA Canteen.ITA.EmployerArrangements

-- Opco pays $3,000 of arrears interest on its corporate tax and $800 of GST interest: neither is deductible (18(1)(t)).
example : denial (.underThisAct false) = some "ITA 18(1)(t)" ∧ denial .otherActInterest = some "ITA 18(1)(t)" := by
  decide
example : (explain (.underThisAct false) 300000).conclusion = true := by decide
-- Its Part XII.6 tax on flow-through share renunciations is not denied, and 20(1)(nn) deducts it.
example : denial (.underThisAct true) = none := by decide
-- A $1,000 political contribution: 18(1)(n). Ordinary wages: nothing denies them.
example : denial .politicalContribution = some "ITA 18(1)(n)" ∧ denial .ordinary = none := by decide

-- Opco contributes $50,000 to a retirement compensation arrangement for a retired executive: deductible under 20(1)(r),
-- not if part of a series of payments and refunds.
example : rcaDeduction 5000000 false = 5000000 ∧ rcaDeduction 5000000 true = 0 := by decide
-- A $20,000 deferred bonus included in the executive's income under 6(1)(a) for a year ending in Opco's year: 20(1)(oo).
example : deferralDeduction { included6_1a := 2000000 } = 2000000 := by decide

-- 18.4(4) denied $100,000 of interest to a hybrid entity; the next year $60,000 of foreign ordinary income for a foreign
-- year ending within 12 months is shown: $60,000 is deducted; later $70,000 more is shown: $40,000 (the rest).
def r1 : Reversal := { denied := 10000000, foreignOrdinaryIncome := 6000000 }
example : r1.deduction = 6000000 := by decide
example : ({ r1 with alreadyReversed := 6000000, foreignOrdinaryIncome := 7000000 } : Reversal).deduction = 4000000 := by
  decide
-- Income for a foreign year ending more than 12 months after: nothing.
example : ({ r1 with withinTwelveMonths := false } : Reversal).deduction = 0 := by decide

-- An employee benefit plan returns $30,000 to Opco, which contributed $50,000 and deducted $35,000 of it: $15,000 is
-- unrecovered, so $15,000 is included under 12(1)(n.1).
example : ({ received := 3000000, contributed := 5000000, deducted := 3500000 } : BenefitPlan).inclusion = 1500000 := by
  decide
-- A refund from the retirement compensation arrangement to which Opco made deductible contributions: 12(1)(n.3).
example : rcaReceipt 1000000 true = 1000000 := by decide

end Canteen.Tests.EmployerArrangements
