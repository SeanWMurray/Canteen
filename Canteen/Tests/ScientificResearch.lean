import Canteen.ITA.S127.ScientificResearch

/-!
# Tests: SR&ED, 37(1), 127(9), (10.1) to (10.6), 127(5), 127.1

A Canadian-controlled private corporation with $10 million of taxable capital and $300,000 of taxable income last year
spends $8 million on current SR&ED. Constructed examples.
-/

namespace Canteen.Tests.ScientificResearch

open Canteen Canteen.ITA Canteen.ITA.ScientificResearch

def ccpc : Corporation := { kind := .ccpc, taxableCapital := 1000000000, priorTaxableIncome := 30000000 }
def year : Year := { currentQualified := 800000000 }

-- (10.2): the full $6 million limit; a qualifying corporation (its $500,000 income limit).
example : ccpc.expenditureLimit = 600000000 ∧ ccpc.qualifying = true := by decide
-- 15% of $8 million, and 20% more on the first $6 million: $2,400,000.
example : year.basic = 120000000 ∧ enhanced ccpc year = 120000000 ∧ credit ccpc year = 240000000 := by decide
-- 127.1: the 35% on $6 million is refunded in full ($2,100,000), 40% of the rest ($120,000).
example : enhancedCurrentCredit ccpc year = 210000000 ∧ refundable ccpc year = 222000000 := by decide
-- Having used $1 million of the enhanced credit against tax, $1,100,000 of it is left to refund.
example : refundable ccpc { year with deductedEnhancedCurrent := 100000000 } = 122000000 := by decide
-- 127.1(1): a designation of $1 million is the most refunded.
example : refund ccpc { year with designated := some 100000000 } = 100000000 := by decide
-- (10.1)(a): claiming only $2 million of the enhancement.
example : credit ccpc { year with claim := some 200000000 } = 160000000 := by decide

-- At $45 million of taxable capital: a $3 million limit and a $250,000 income limit, so not qualifying;
-- 127.1(2.01) still refunds the enhanced 35% on current expenditures in full.
def bigger : Corporation := { ccpc with taxableCapital := 4500000000 }
example : bigger.expenditureLimit = 300000000 ∧ bigger.qualifyingIncomeLimit = 25000000 ∧ bigger.qualifying = false := by decide
example : credit bigger year = 180000000 ∧ refundable bigger year = 105000000 := by decide
-- At $75 million, no limit: 15% only, none refundable.
def large : Corporation := { ccpc with taxableCapital := 7500000000 }
example : large.expenditureLimit = 0 ∧ credit large year = 120000000 ∧ refundable large year = 0 := by decide

-- (10.21): associated, with no agreement, nil; (10.3) an agreement allocating $4 million of the group's $6 million.
example : ({ ccpc with associated := true }).expenditureLimit = 0 := by decide
example : ({ ccpc with associated := true, allocated := some 400000000, groupAllocated := 600000000 }).expenditureLimit = 400000000 := by
  decide
example : ({ ccpc with associated := true, allocated := some 400000000, groupAllocated := 700000000 }).expenditureLimit = 0 := by decide
-- (10.32): the group elects to be measured by its $20 million average revenue instead of $45 million of capital.
example : ({ bigger with revenueElection := true, averageRevenue := 2000000000 }).expenditureLimit = 550000000 := by decide

-- (10.6): an eligible Canadian public corporation with $10 million average revenue, $2 million current and $4 million
-- capital: 40% of the capital part's 35% and all of the current part's.
def ecpc : Corporation := { kind := .ecpc, averageRevenue := 1000000000 }
def mixed : Year := { currentQualified := 200000000, capitalQualified := 400000000 }
example : enhancedCurrentCredit ecpc mixed = 70000000 ∧ enhancedCapitalCredit ecpc mixed = 140000000 := by decide
example : refundable ecpc mixed = 126000000 := by decide

-- An excluded corporation that qualifies gets only 40%; a foreign-controlled one only the 15%, none refundable.
example : refundable { ccpc with excluded := true } year = 96000000 := by decide
example : credit { ccpc with kind := .other } year = 120000000 ∧ refundable { ccpc with kind := .other } year = 0 := by decide

-- 37(1): the pool, less $500,000 of assistance; $5 million deducted; next year the $2,400,000 credit comes off.
def pool : Pool := { current := 800000000, assistance := 50000000 }
example : pool.balance = 750000000 ∧ pool.deduction 500000000 = 500000000 := by decide
example : (pool.next 500000000 240000000).balance = 10000000 := by decide
-- 127(5): against $500,000 of tax, only $500,000 of the credit.
example : deductible 240000000 50000000 = 50000000 := by decide

end Canteen.Tests.ScientificResearch
