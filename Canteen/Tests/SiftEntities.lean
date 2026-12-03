import Canteen.ITA.S122_1.SiftEntities

/-!
# Tests: SIFT trusts and partnerships

Constructed examples.
-/

namespace Canteen.Tests.SiftEntities

open Canteen Canteen.ITA Canteen.ITA.SiftEntities

-- A listed income trust worth $1,000,000 holding 20% of an operating company: a non-portfolio property, so a SIFT trust.
def opco : Holding := { value := 2000000, withAffiliates := 2000000, subjectEquity := 10000000 }
def fund : Entity := { listed := true, equityValue := 100000000, holdings := [opco] }
example : fund.siftTrust false = true ∧ fund.siftPartnership = true := by decide
-- A REIT, an unlisted trust, an excluded subsidiary: not.
example : fund.siftTrust true = false ∧ ({ fund with listed := false } : Entity).siftTrust false = false ∧
    ({ fund with excludedSubsidiary := true } : Entity).siftTrust false = false := by decide
-- 5% of a company: a portfolio investment.
def portfolioFund : Entity := { fund with holdings := [{ opco with value := 500000, withAffiliates := 500000 }] }
example : portfolioFund.siftTrust false = false := by decide
-- (b): Canadian real property worth 60% of its equity value; (c): property used in a Canadian business.
example : ({ portfolioFund with canadianRealProperty := 60000000 } : Entity).siftTrust false = true ∧
    ({ portfolioFund with businessProperty := true } : Entity).siftTrust false = true := by decide
-- "real estate investment trust": 95% qualified REIT property, 95% and 80% of revenue, 80% real assets.
def reitFacts : ReitFacts :=
  { qualifiedReitProperty := 95, nonPortfolioProperty := 100, grossRevenue := 1000, ninetyRevenue := 950,
    seventyFiveRevenue := 800, realAssets := 80000000 }
example : reitFacts.reit fund = true ∧ ({ reitFacts with seventyFiveRevenue := 700 } : ReitFacts).reit fund = false := by
  decide

-- The trust earns $100,000 from the operating company's business and distributes $120,000 to three unitholders:
-- $100,000 is non-deductible, deemed dividends pro rata; $20,000 is deductible.
def trust : Trust :=
  { earnings := { businessIncome := 10000000 }, payable := [6000000, 4000000, 2000000], amountTaxable := 10000000,
    provincialRate := 1000 }
example : trust.nonDeductible = 10000000 ∧ trust.deduction = 2000000 := by decide
example : trust.dividends = [5000000, 3333333, 1666666] := by decide
-- 122(1)(b): taxed at 15% + 10% provincial, 25%, on the $100,000.
example : trust.taxableDistributions = 10000000 ∧ trust.tax = 2500000 := by decide
-- With $150,000 taxable, the gross-up ($100,000 / 0.75) limits the corporate-rate part to $133,333.33; the rest at 33%.
example : ({ trust with amountTaxable := 15000000 } : Trust).taxableDistributions = 13333333 ∧
    ({ trust with amountTaxable := 15000000 } : Trust).tax = 3883333 := by decide
-- No non-portfolio earnings: all deductible, no SIFT tax.
example : ({ trust with earnings := { businessIncome := 0 } } : Trust).deduction = 12000000 := by decide

-- A listed partnership with $100,000 of non-portfolio earnings and $120,000 of income: Part IX.1 tax of $25,000; the
-- members are allocated $20,000 of ordinary income and a $75,000 deemed dividend.
def lp : Partnership := { earnings := { businessIncome := 10000000 }, income := 12000000, provincialRate := 1000 }
example : lp.taxable = 10000000 ∧ lp.tax = 2500000 ∧ lp.dividend = 7500000 ∧ lp.allocable = 2000000 := by decide
-- Income below the earnings (a portfolio loss): the lesser.
example : ({ lp with income := 8000000 } : Partnership).taxable = 8000000 := by decide
-- Net taxable gains on non-portfolio properties count; business losses reduce.
example : ({ businessIncome := 10000000, businessLosses := 3000000, taxableGains := 500000 } : Earnings).amount =
    7500000 := by decide

example : (explain trust).conclusion = true := by decide

end Canteen.Tests.SiftEntities
