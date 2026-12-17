import Canteen.ITA.S130.SpecialCorporations

/-!
# Tests: investment corporations and cooperative corporations, sections 130 and 136

Constructed examples.
-/

namespace Canteen.Tests.SpecialCorporations

open Canteen Canteen.ITA Canteen.ITA.SpecialCorporations

-- A listed closed-end fund: 98% securities, all income from them, 90% Canadian revenue, 10% interest, at most 8% in
-- one issuer and no 25% holder. Taxable income $3,000,000, of which $1,200,000 is taxed capital gains; it receives
-- $600,000 of deductible dividends and has no non-capital loss. It must distribute 85% of (2/3 × 1,800,000 + 600,000):
-- $1,530,000. Distributing $1,600,000, it qualifies and deducts 20% of $1,800,000: $360,000.
def fund : Investment := { canadianPublicThroughout := true, minInvestmentPropertyBp := 9800,
                           incomeFromInvestmentsBp := 10000, canadianRevenueBp := 9000, interestRevenueBp := 1000,
                           maxSingleIssuerBp := 800, maxHolderBp := 1500, taxableIncome := 3000000_00,
                           taxableCapitalGains := 1200000_00, deductibleDividends := 600000_00,
                           distributed := 1600000_00 }
example : fund.requiredDistribution = 1530000_00 ∧ fund.qualifies = true ∧ fund.deduction = 360000_00 := by decide
-- Distributing $1,500,000, or with a 30% holder, or 12% in one issuer, it does not.
example : ({ fund with distributed := 1500000_00 } : Investment).deduction = 0 ∧
    ({ fund with maxHolderBp := 3000 } : Investment).deduction = 0 ∧
    ({ fund with maxSingleIssuerBp := 1200 } : Investment).deduction = 0 := by decide
-- (2): the 131 rules apply unless it is already a mutual fund corporation.
example : fund.mutualFundRules false = true ∧ fund.mutualFundRules true = false := by decide

-- 136: a dairy marketing cooperative, one member one vote, 95% farmer members: a cooperative corporation, not private
-- for most purposes, but private for the small business deduction (125) and the refund rules of 152 and 157.
def dairy : Cooperative := { underCooperativeLaw := true, purpose := .marketing, patronageHeldOut := true,
                             qualifyingMembersBp := 9500 }
example : dairy.isCooperative = true ∧ dairy.privateFor "125" = true ∧ dairy.privateFor "129" = false := by decide
-- With weighted voting, it is an ordinary private corporation.
example : ({ dairy with multipleVotes := true } : Cooperative).privateFor "129" = true := by decide

example : (explain fund).conclusion = true := by decide

end Canteen.Tests.SpecialCorporations
