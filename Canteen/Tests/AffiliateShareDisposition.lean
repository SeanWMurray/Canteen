import Canteen.ITA.S93.AffiliateShareDisposition

/-!
# Tests: disposing of foreign affiliate shares, 93(1), (2.01)

A Canadian corporation sells the shares of its foreign affiliate for $10 million; its cost is $4 million. Constructed
examples.
-/

namespace Canteen.Tests.AffiliateShareDisposition

open Canteen Canteen.ITA Canteen.ITA.AffiliateShareDisposition

-- 93(1): $5 million of exempt surplus elected: a $5 million tax-free dividend, and $1 million of gain left.
def sale : Election := { proceeds := 1000000000, adjustedCostBase := 400000000, designated := 500000000, surplus := { exempt := 500000000 } }
example : sale.gainBefore = 600000000 ∧ sale.elected = 500000000 ∧ sale.gainAfter = 100000000 := by decide
example : sale.deduction = 500000000 ∧ sale.taxableDividend = 0 := by decide
-- Designating more than the gain: only the gain.
example : ({ sale with designated := 800000000 }).elected = 600000000 := by decide
-- From taxable surplus with $1 million of underlying foreign tax (× 3): half the dividend is deducted.
def taxable : Election := { sale with designated := 600000000, surplus := { taxable := 600000000, taxableForeignTax := 100000000 } }
example : taxable.gainAfter = 0 ∧ taxable.deduction = 300000000 ∧ taxable.taxableDividend = 300000000 := by decide

-- 93(2.01): a $2 million loss, after $1.5 million of exempt dividends: $500,000; but $800,000 of it is currency loss
-- matched by a $1 million hedge gain: $800,000.
example : lossAfter 200000000 150000000 0 0 0 = 50000000 := by decide
example : lossAfter 200000000 150000000 0 80000000 100000000 = 80000000 := by decide

end Canteen.Tests.AffiliateShareDisposition
