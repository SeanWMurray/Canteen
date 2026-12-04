import Canteen.ITA.S95.FapiInstitutions

/-!
# Tests: foreign accrual property income, financial institution rules, 95(2.1) to (3.2)

Constructed examples.
-/

namespace Canteen.Tests.FapiInstitutions

open Canteen Canteen.ITA Canteen.ITA.FapiInstitutions

-- (2.1): a regulated Canadian bank's affiliate's currency swaps in a regulated arm's length business: arm's length.
example : currencyArmsLength (canadianInstitution true false) true true true true = true := by decide
example : currencyArmsLength (canadianInstitution false false) true true true true = false := by decide

-- (2.11): a Schedule I bank with $5 billion of equity may establish the exception; a $1 billion trust company with 40%
-- of its capital in a regulated Canadian business may not; one with 60% may.
example : ({ member := true, equity := 5000000000_00 } : Group).mayEstablish = true := by decide
example : ({ member := true, equity := 1000000000_00, regulatedCapital := 40, totalCapital := 100 } : Group).mayEstablish
    = false := by decide
example : ({ member := true, equity := 1000000000_00, regulatedCapital := 60, totalCapital := 100 } : Group).mayEstablish
    = true := by decide
-- A tracking corporation may not.
example : ({ member := true, tracking := true, equity := 5000000000_00 } : Group).mayEstablish = false := by decide

-- (2.3): a currency sale in an arm's length business in the home country, at arm's length terms.
example : currencySaleExcepted true true true false true = true ∧ currencySaleExcepted true true false false true = false :=
  by decide

-- (2.31), (2.32): a listed foreign share traded for a customer: excepted; a Canadian share held 30 days: not; held 5
-- days: excepted.
def trade : Trade :=
  { security := .other, daysHeld := 30, marketable := true, armsLengthTerms := true, dealerBusiness := true,
    forCustomer := true, regulation := { principal := true } }
def canadianShare30 : Trade := { trade with security := .canadianShare }
def canadianShare5 : Trade := { trade with security := .canadianShare, daysHeld := 5 }
example : trade.excepted true = true ∧ canadianShare30.excepted true = false ∧ canadianShare5.excepted true = true := by
  decide
-- Not an eligible bank's controlled affiliate: not excepted. (3.01): the services on the Canadian share are.
example : trade.excepted false = false ∧ canadianShare30.servicesExcepted true = true := by decide

-- (2.4): $800,000 of trading income within $1,000,000 of debt income: $800,000 out of (a.3); no competitors: none.
def dealer : DebtTrading :=
  { regulation := { home := true }, armsLengthBusiness := true, tradingIncome := 800000_00, marketPresence := true,
    competitors := true }
def lonely : DebtTrading := { dealer with competitors := false }
example : dealer.excepted 1000000_00 = 800000_00 ∧ lonely.excepted 1000000_00 = 0 := by decide

-- (2.41): 95% of premiums from arm's length non-residents: excepted; 85%: not.
example : lifeExcepted true true 95 100 true = true ∧ lifeExcepted true true 85 100 true = false := by decide
-- (2.42): a $10,000,000 debt, $7,000,000 for the foreign life business: $3,000,000 Canadian.
example : canadianPart 10000000_00 7000000_00 = 3000000_00 := by decide
-- (2.5)
example : excluded .specifiedDeposit = true ∧ excluded .other = false := by decide

-- (2.44): $10,000,000 of income, $1,000,000 of losses, $500,000 above benchmark: E = $8,500,000; total specified
-- indebtedness $200,000,000, excess liquidity $150,000,000: D = $2,125,000; formula $6,375,000; FAPI A $9,000,000.
def election : Election :=
  { fapiA := 9000000_00, income := 10000000_00, losses := 1000000_00, aboveBenchmark := 500000_00,
    totalSpecified := 200000000_00, excessLiquidity := 150000000_00 }
example : election.e = 8500000_00 ∧ election.d = 2125000_00 ∧ election.formula = 6375000_00 := by decide
example : election.deduction = 6375000_00 ∧ election.active 6375000_00 = 6375000_00 := by decide
-- FAPI A of $4,000,000 caps the deduction, and the active business inclusion scales with it.
def capped : Election := { election with fapiA := 4000000_00 }
example : capped.deduction = 4000000_00 ∧ capped.active 6375000_00 = 4000000_00 := by decide
-- (2.45)(a): 75% excess liquidity: no arm's length deeming; 90%: deemed.
def liquid : Election := { election with excessLiquidity := 180000000_00 }
example : election.armsLength = false ∧ liquid.armsLength = true := by decide
-- Excess liquidity: average deposits $300,000,000, organic assets $120,000,000.
example : excessLiquidity [290000000_00, 310000000_00] [100000000_00, 140000000_00] = 180000000_00 := by decide
-- C: a $100,000,000 upstream deposit at 5.00% with a 4.25% benchmark: $750,000.
example : aboveBenchmark 100000000_00 500 425 = 750000_00 := by decide
-- (2.45)(b): $50,000,000 of debts, deposits $300,000,000 over organic assets $280,000,000: $20,000,000 excluded.
example : excludedValue 50000000_00 300000000_00 280000000_00 = 20000000_00 ∧
    otherValue 50000000_00 300000000_00 280000000_00 = 30000000_00 := by decide

-- (3), (3.02)
example : Service.counts .canadianRiskInsurance = true ∧ Service.counts .tollManufacturing = false := by decide
example : relevantPerson false true false = true ∧ relevantPerson false true true = false := by decide
-- (3.1), (3.2)
example : designated .madeInCanada true = true ∧ designated .madeInCanada false = false ∧
    designated .localRealProperty false = true := by decide
example : deemedManufactured true true true true true = true ∧ deemedManufactured true true false true true = false := by
  decide

example : (explain election).conclusion = true := by decide

end Canteen.Tests.FapiInstitutions
