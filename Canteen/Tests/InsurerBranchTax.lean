import Canteen.ITA.S219.InsurerBranchTax

/-!
# Tests: the branch tax on non-resident insurers, 219(4), (5.1) to (5.3), (7), (8); 138(12)

Constructed examples.
-/

namespace Canteen.Tests.InsurerBranchTax

open Canteen Canteen.ITA Canteen.ITA.InsurerBranchTax

-- 138(12): $50 million of income since 1969, $2 million of gains on Canadian property, $5 million of losses, $14 million
-- of taxes and $1 million of gifts: $32 million of surplus funds.
def ops : Operations :=
  { incomes := 5000000000, otherGains := 200000000, losses := 500000000, taxes := 1400000000, gifts := 100000000 }
example : ops.surplusFunds = 3200000000 := by decide

-- 219(4): $4 million already taxed and a $20 million attributed surplus leave an $8 million ceiling.
def f : Facts := { operations := ops, previouslyTaxed := 400000000, attributedSurplus := 2000000000 }
example : f.accumulated = 2800000000 ∧ f.ceiling = 800000000 := by decide
-- Electing $3 million out of the fund: $750,000 of tax. Electing $10 million: taxed only on the $8 million ceiling.
example : tax f 300000000 0 = 75000000 ∧ tax f 1000000000 0 = 200000000 := by decide
-- No election, no tax.
example : tax f 0 0 = 0 := by decide
-- A $1 million 219(5.2) amount in the year reduces the taxed amount.
example : tax f 300000000 100000000 = 50000000 := by decide
-- $1 million of earlier 219(5.2) amounts and $500,000 of pre-1969 items come off the accumulated amount.
example : ({ f with priorElections52 := 100000000, items1968 := 50000000 } : Facts).ceiling = 650000000 := by decide
-- $3 million of pre-1988 transfer excess adds to it.
example : ({ f with transferExcess := 300000000 } : Facts).ceiling = 1100000000 := by decide
-- Losses beyond the surplus: no accumulated amount and no tax.
def poor : Facts := { operations := { incomes := 100000000, losses := 300000000 }, attributedSurplus := 0 }
example : poor.accumulated = 0 ∧ tax poor 500000000 0 = 0 := by decide

-- 219(5.1), (5.2): $6 million attributable to a business transferred to a qualified related corporation for shares with
-- $4 million of paid-up capital and contributed surplus: the most they may elect is $4 million, leaving $2 million
-- taxed ($500,000).
example : maxElection 600000000 400000000 = 400000000 ∧
    cessationTax 600000000 (maxElection 600000000 400000000) = 50000000 := by decide
-- With $8 million of paid-up capital, the whole $6 million defers; without an election, $1.5 million of tax.
example : cessationTax 600000000 (maxElection 600000000 800000000) = 0 ∧ cessationTax 600000000 0 = 150000000 := by
  decide
-- An election above the attributable amount saves no more.
example : cessationTax 600000000 900000000 = 0 := by decide

-- 219(7), (5.3): the account of $4 million; the corporation reduces its paid-up capital to $2.5 million: a $1.5 million
-- deemed dividend leaves $2.5 million in the account.
example : deemedDividend 400000000 250000000 true = 150000000 ∧
    taxDeferredAccount 400000000 (deemedDividend 400000000 250000000 true) = 250000000 := by decide
-- Paid-up capital still covering the account: no dividend.
example : deemedDividend 400000000 500000000 true = 0 := by decide
-- The corporation is sold outside the group: the whole $4 million.
example : qualifiedRelated true false = false ∧ deemedDividend 400000000 500000000 false = 400000000 ∧
    taxDeferredAccount 400000000 400000000 = 0 := by decide
example : qualifiedRelated true true = true ∧ qualifiedRelated false true = false := by decide

-- The finding.
example : (explain f 300000000 0).conclusion = true := by decide

end Canteen.Tests.InsurerBranchTax
