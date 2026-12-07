import Canteen.ITA.S181_3.FinancialInstitutionCapital

/-!
# Tests: 181.3, 181.2(5), (6)

Constructed examples.
-/

namespace Canteen.Tests.FinancialInstitutionCapital

open Canteen Canteen.ITA Canteen.ITA.FinancialInstitutionCapital

-- 181.3(3)(a): a trust company with $200M of long-term debt, $500M of equity, $20M of undeducted reserves and a $5M
-- deferred tax debit: $715M.
def trustCo : General := { longTermDebt := 200000000_00, equity := 500000000_00, reservesNotDeducted := 20000000_00,
                           deferredTaxDebit := 5000000_00 }
example : trustCo.capital = 715000000_00 := by decide

-- (b): a life insurer with $100M of debt, $3,000M of equity and policyholder liabilities, $400M of service margins
-- and $50M of reinsurance margins: $100M + $3,000M + $360M − $45M = $3,415M.
def life : Insurer := { longTermDebt := 100000000_00, equityAndLiabilities := 3000000000_00,
                        serviceMargins := 400000000_00, reinsuranceMargins := 50000000_00 }
example : life.lifeCapital = 3415000000_00 := by decide
-- (c): a P&C insurer, $40M of undeducted reserves and $10M of reinsurance held: $3,445M.
example : ({ life with reserves := 40000000_00, reinsuranceHeld := 10000000_00 } : Insurer).nonLifeCapital = 3445000000_00 := by decide

-- (d): a UK insurer's branch: surplus of $80M (none taxed under Part XIV) against an attributed surplus of $90M, $5M
-- of other surpluses, and $30M of reserves of which $25M were deducted: $100M.
def branch : Branch := { surplusFromOperations := 80000000_00, attributedSurplus := 90000000_00,
                         otherSurpluses := 5000000_00, reserves := 30000000_00, reservesDeducted := 25000000_00 }
example : branch.capital = 100000000_00 := by decide
-- (e): an authorized foreign bank with $2,000M of risk-weighted assets and $15M of capital deductions: $215M.
example : foreignBankCapital 2000000000_00 15000000_00 = 215000000_00 := by decide

-- (4), (5): the trust company holds $100M of shares of its related mortgage company and $50M of an unrelated bank's:
-- the allowance is $100M; its taxable capital $615M.
def holdings : List Investment := [{ carryingValue := 100000000_00 }, { carryingValue := 50000000_00, related := false }]
example : investmentAllowance true (.general trustCo) holdings = 100000000_00 := by decide
example : taxableCapital true (.general trustCo) holdings = 615000000_00 := by decide
-- The branch: only investments used in its Canadian business.
example : investmentAllowance false (.nonResidentInsurer branch)
    [{ carryingValue := 20000000_00 }, { carryingValue := 7000000_00, usedInCanadianBusiness := false }] = 20000000_00 := by decide

-- (1): $30M of Canadian buildings, a $4M partnership share, and 90% Canadian assets: $30M + $4M + $553.5M.
example : employedInCanada 30000000_00 [partnershipShare 20000000_00 1000000_00 5000000_00] 615000000_00
    (.assets 900000000_00 1000000000_00) = 587500000_00 := by decide
-- A life insurer: ($3,415M + $10M − $10M) × $600M / ($1,000M + $0).
example : Proportion.apply 3415000000_00 (.reserves 10000000_00 10000000_00 0 600000000_00 1000000000_00) = 2049000000_00 := by decide
-- A P&C insurer writing 40% of its premiums in Canada; a non-resident insurer: all.
example : Proportion.apply 1000_00 (.premiums 40_00 100_00) = 400_00 ∧ Proportion.apply 1000_00 .all = 1000_00 := by decide

-- 181.2(5): a 30% partner in a partnership whose allowance would be $10M: $3M.
example : partnershipCarryingValue 3000 10000000_00 = 3000000_00 := by decide
-- 181.2(6): a $5M loan to a family trust that lends $4M to a sister company and borrowed nothing else: $4M.
example : throughTrust 5000000_00 4000000_00 4000000_00 0 = 4000000_00 := by decide

example : (explain true (.general trustCo) holdings).conclusion = true := by decide

end Canteen.Tests.FinancialInstitutionCapital
