import Canteen.ITA.S190.FinancialInstitutionsCapitalTax

/-!
# Tests: the capital tax on financial institutions, Part VI

Constructed examples.
-/

namespace Canteen.Tests.FinancialInstitutionsCapitalTax

open Canteen Canteen.ITA Canteen.ITA.FinancialInstitutionsCapitalTax

-- A bank: $5 billion of long-term debt, $10 billion of equity, $1 billion of reserves not deducted, a $500 million
-- deferred tax debit: capital of $15.5 billion; less $2.5 billion invested in a related trust company: $13 billion;
-- 80% of its assets in Canada: $10.4 billion employed in Canada.
example : ({ longTermDebt := 500000000000, equity := 1000000000000, reserves := 100000000000, deferredTaxDebit := 50000000000, relatedInvestments := 250000000000, canadianAssets := 80, totalAssets := 100 } : Balance).capital = 1550000000000 := by
  decide
example : ({ longTermDebt := 500000000000, equity := 1000000000000, reserves := 100000000000, deferredTaxDebit := 50000000000, relatedInvestments := 250000000000, canadianAssets := 80, totalAssets := 100 } : Balance).employedInCanada = 1040000000000 := by
  decide
-- Unrelated, the $1 billion deduction: 1.25% of $9.4 billion, $117.5 million; for a 182-day year, $58,589,041.09.
example : gross 1040000000000 (capitalDeduction false) = 11750000000 := by decide
example : gross 1040000000000 (capitalDeduction false) 182 true = 5858904109 := by decide
-- Related to another financial institution: nil unless the group allocates; $600 million allocated.
example : capitalDeduction true = 0 ∧ capitalDeduction true (some 60000000000) = 60000000000 := by decide

-- (3): Part I tax of $80 million leaves $37.5 million; unused credits of $20 million ($5 million already claimed) and $50
-- million, oldest first: $15 million and $22.5 million; nothing payable.
example : claim (11750000000 - 8000000000) [{ amount := 2000000000, claimedBefore := 500000000 }, { amount := 5000000000 }] = [1500000000, 2250000000] := by
  decide
example : payable 11750000000 8000000000 [{ amount := 2000000000, claimedBefore := 500000000 }, { amount := 5000000000 }] = 0 := by decide
-- Only $10 million of credits: $27.5 million payable.
example : payable 11750000000 8000000000 [{ amount := 1000000000 }] = 2750000000 := by decide
-- (5): Part I tax of $90 million against gross Part VI tax of $70 million: a $20 million unused credit.
example : unusedCredit 9000000000 7000000000 = 2000000000 := by decide

-- (6): after an acquisition of control, Part I tax of $3,000 on taxable income of $10,000, $6,000 from the continuing
-- business: credits are limited to $1,800.
example : acrossControl 100000 300000 600000 1000000 = 100000 ∧ acrossControl 250000 300000 600000 1000000 = 180000 := by decide

-- 190(1): a manufacturer is not a financial institution.
example : Kind.financialInstitution .other = false ∧ Kind.financialInstitution .trustCompany = true := by decide

end Canteen.Tests.FinancialInstitutionsCapitalTax
