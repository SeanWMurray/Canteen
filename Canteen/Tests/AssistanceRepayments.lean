import Canteen.ITA.S127.AssistanceRepayments

/-!
# Tests: assistance applied to investment tax credits, and its repayment: 127(18) to (20), (10.7), (10.8), (11.1);
# 127(9) (e.1); 20(1)(hh)

Constructed examples.
-/

namespace Canteen.Tests.AssistanceRepayments

open Canteen Canteen.ITA Canteen.ITA.AssistanceRepayments

-- 127(19): $500,000 of assistance against $300,000 of the recipient's expenditures and $100,000 of a related
-- performer's: both reduced to nil, $100,000 left for the next year, where it reduces the recipient's $400,000.
example : apply 50000000 [{ own := 30000000, related := 10000000, agreed := 5000000 }, { own := 40000000 }] =
    [⟨30000000, 10000000, 0⟩, ⟨10000000, 0, 0⟩] := by decide
-- 127(20): $350,000 against the same: (19) does not apply; an agreement for $80,000 transfers only the $50,000 left.
example : apply 35000000 [{ own := 30000000, related := 10000000, agreed := 8000000 }] = [⟨30000000, 0, 5000000⟩] := by
  decide

-- 127(11.1)(a), (b): a $1 million machine with $50,000 of capitalized interest and $100,000 of assistance: $850,000
-- for the credit; a later $100,000 repayment earns back 10% (the Atlantic rate), $10,000.
example : creditCapitalCost 100000000 5000000 10000000 = 85000000 ∧ propertyRestored 10 10000000 = 1000000 := by decide

-- A CCPC with a $6 million expenditure limit had $1 million of current expenditures after $200,000 of assistance; it
-- repays the assistance: $30,000 under (e.1) and $40,000 under (10.7), 35% in all.
def ccpc : ScientificResearch.Corporation := { kind := .ccpc }
example : ccpc.expenditureLimit = 600000000 := by decide
example : basicRestored 20000000 = 3000000 ∧ enhancedRestored ccpc { currentQualified := 100000000 } 20000000 20000000
    = 4000000 := by decide
-- Repaying more than the reduction restores only the reduction.
example : enhancedRestored ccpc { currentQualified := 100000000 } 20000000 50000000 = 4000000 := by decide
-- An earlier year with $6.5 million of expenditures was already over the limit: (10.7) adds nothing.
example : enhancedRestored ccpc { currentQualified := 650000000 } 20000000 20000000 = 0 := by decide
-- A year $100,000 under the limit: only that part of the $200,000 restored counts.
example : enhancedRestored ccpc { currentQualified := 590000000 } 20000000 20000000 = 2000000 := by decide

-- 127(10.8): $200,000 applied, $50,000 received, the rest no longer expected: $150,000 deemed repaid.
example : deemedRepaid 20000000 5000000 false = 15000000 ∧ deemedRepaid 20000000 5000000 true = 0 := by decide

-- 20(1)(hh): repaying a $10,000 grant included under 12(1)(x), or one excluded under 12(2.2) for a deductible
-- expense, is deductible; one for the cost of property that was not included is not; nor a voluntary repayment.
example : Repayment.deduction { amount := 1000000, included := true } = 1000000 := by decide
example : Repayment.deduction { amount := 1000000, excluded := true } = 1000000 := by decide
example : Repayment.deduction { amount := 1000000, excluded := true, propertyCost := true } = 0 := by decide
example : Repayment.deduction { amount := 1000000, included := true, legalObligation := false } = 0 := by decide

end Canteen.Tests.AssistanceRepayments
