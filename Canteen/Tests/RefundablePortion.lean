import Canteen.ITA.S129.RefundablePortion

/-!
# Tests: the refundable portion of Part I tax with foreign tax credits (129(4) "non-eligible refundable dividend tax on
# hand" (a), "foreign investment income")

Constructed examples.
-/

namespace Canteen.Tests.RefundablePortion

open Canteen Canteen.ITA Canteen.ITA.RefundablePortion

-- Investco, a CCPC, has $100,000 of investment income and taxable income, $50,000 of it foreign interest that bore $7,500
-- of foreign tax, all credited under 126(1). Its Part I tax is $38,666.66.
def inv : RefundableTax.Facts := { rates := { taxableIncome := 10000000, aggregateInvestmentIncome := 10000000 } }
def cr : Credits := { nonBusiness := 750000, foreign := { propertyIncome := 5000000 } }
example : RefundableTax.partITax inv = 3866666 := by decide
-- (a)(i): 30⅔% of $100,000 is $30,666.66; the credit exceeds 8% of $50,000 by $3,500: $27,166.66.
example : cr.foreign.income = 5000000 ∧ cr.excess = 350000 ∧ paraI inv cr = 2716666 := by decide
-- (a)(ii): 30⅔% of ($100,000 − 100/38⅔ × $7,500) = $24,718.39, the least: the refundable portion.
example : paraII inv cr = 2471839 ∧ refundable inv cr = 2471839 := by decide
-- Against $30,666.66 with no credits, as `RefundableTax` has it.
example : RefundableTax.nonEligibleAccount inv = 3066666 ∧ nonEligibleAccount inv cr = 2471839 := by decide
-- Foreign tax of exactly 8% ($4,000): nothing off (a)(i), and (a)(ii), $27,494.25, still binds.
def at8 : Credits := { cr with nonBusiness := 400000 }
example : paraI inv at8 = 3066666 ∧ refundable inv at8 = 2749425 := by decide
example : (explain inv at8).conclusion = false ∧ (explain inv cr).conclusion = true := by decide
-- Foreign investment income nets foreign gains and losses, ignoring net capital loss carryforwards.
example : ({ taxableGains := 3000000, allowableLosses := 1000000, propertyIncome := 500000 } : ForeignSources).income = 2500000 := by decide
-- Not a CCPC nor a substantive CCPC: nothing refundable under (a).
example : refundable { inv with rates := { inv.rates with ccpc := false } } cr = 0 := by decide

end Canteen.Tests.RefundablePortion
