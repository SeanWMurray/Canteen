import Canteen.ITA.S18.EifelRules

/-!
# Tests: EIFEL details, 18.2(3), (5) to (8) and (10) to (19)

Constructed examples. Specified participating percentages are parts per million.
-/

namespace Canteen.Tests.EifelRules

open Canteen Canteen.ITA Canteen.ITA.EifelRules

-- (3): a $1,000,000 class, $100,000 of CCA claimed, $20,000 of capitalized interest denied: $880,000 left.
example : poolAfter 1000000_00 100000_00 20000_00 = 880000_00 := by decide
-- (5), (6), (7)
example : extensionAllowed true true true = true ∧ extensionAllowed true false true = false := by decide
example : returnFiled false true true = true ∧ returnFiled false true false = false := by decide
-- (11): $50,000 of shares given for an election, cost $30,000: the transferee's $20,000 gain; the transferor's cost
-- $50,000 and no income.
example : transfereeGain 50000_00 30000_00 = 20000_00 ∧ transferorCost 50000_00 = 50000_00 ∧
    transferorIncome 50000_00 = 0 := by decide
-- (12)
example : throughTiers 10000 [6000, 5000] = 3000 := by decide

-- (13): interest from the controlling shareholder (an individual) is not revenue; from an arm's length borrower it is;
-- from a related bank, only for a non-financial taxpayer.
example : excludedFromRevenue false .nalIndividual false false false = true := by decide
example : excludedFromRevenue false .armsLength false false false = false := by decide
example : excludedFromRevenue false .nalFinancial false false false = true ∧
    excludedFromRevenue false .nalFinancial true false false = false := by decide
-- Deductible in a non-controlled affiliate's FAPI, or a purpose to include it with the counterpart escaping.
example : excludedFromRevenue true .armsLength false false false = true ∧
    excludedFromRevenue false .armsLength false true true = true := by decide

-- (14), (15), (16), (17)
example : taxIndifferent false true true = true ∧ taxIndifferent false true false = false := by decide
example : eligibleGroup false true true = true ∧ eligibleGroup false true false = false := by decide
example : countsForGroup true true = false ∧ countsForGroup true false = true := by decide

-- (19): $100,000 of interest from a wholly-owned affiliate (C 100%) to a 60%-owned one (D 60%); the payer's revenues
-- $50,000, other expenses $20,000, inter-affiliate interest $100,000 in all: A $40,000, B $30,000, payer expense
-- $70,000; recipient revenue $50,000.
def loan : InterAffiliate :=
  { interest := 100000_00, payerSpp := 1000000, recipientSpp := 600000, payerRevenues := 50000_00,
    payerOtherExpenses := 20000_00, allInterAffiliate := 100000_00 }
example : loan.a = 40000_00 ∧ loan.b = 30000_00 ∧ loan.payerExpense = 70000_00 ∧ loan.recipientRevenue = 50000_00 := by
  decide
-- Same ownership: A nil, both sides $30,000.
def sibling : InterAffiliate := { loan with recipientSpp := 1000000 }
example : sibling.a = 0 ∧ sibling.payerExpense = 30000_00 ∧ sibling.recipientRevenue = 30000_00 := by decide
-- A payer with no net revenue: B nil, only A.
def bare : InterAffiliate := { loan with payerRevenues := 10000_00 }
example : bare.b = 0 ∧ bare.payerExpense = 40000_00 ∧ bare.recipientRevenue = 0 := by decide

example : (explain loan).conclusion = true := by decide

end Canteen.Tests.EifelRules
