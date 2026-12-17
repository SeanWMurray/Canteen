import Canteen.ITA.Reg5900.DesignatedPersonExceptions

/-!
# Tests: designated-person exceptions (Regulation 5907(2.01) and (2.011))

Constructed examples.
-/

namespace Canteen.Tests.DesignatedPersonExceptions

open Canteen Canteen.ITA Canteen.ITA.DesignatedPersonExceptions

-- Dutch affiliate A drops its German business into new affiliate B for B shares (and B assumes the trade payables)
-- under a Dutch rollover, then sells all the B shares to an unrelated buyer 45 days later.
def dropAndSell : Transfer := ⟨.shareSale .sharesAndOrdinaryDebt 45 false, false⟩
example : dropAndSell.excepted = true := by decide
-- The €2,000,000 gain deferred under Dutch law is now added to A's earnings under (2)(f).
def gain : AffiliateEarnings.Revenue := { amount := 200000000, includedUnderLaw := false, designatedRollover := true }
example : gain.added = 0 := by decide
example : (dropAndSell.revenue gain).added = 200000000 := by decide
-- And 5907(5.1) does not deem the proceeds to be cost: the ordinary 5907(5) proceeds of €5,000,000 apply.
def roll : AffiliateEarningsRules.Rollover := { acb := 300000000, acquired := ⟨2015, 1, 1⟩, otherwise := 500000000 }
example : roll.proceeds = 300000000 := by decide
example : (dropAndSell.rollover roll).proceeds = 500000000 := by decide

-- The sale closes 120 days later: outside 90 days, the exclusion applies.
example : (Transfer.mk (.shareSale .sharesOnly 120 false) false).excepted = false := by decide
-- The buyer is Canco's sister company (a designated person): the exclusion applies.
example : (Transfer.mk (.shareSale .sharesOnly 30 true) false).excepted = false := by decide
-- B was paid partly in cash: the exclusion applies.
example : (Transfer.mk (.shareSale .other 30 false) false).excepted = false := by decide
-- B sells the German business itself in the same series: the exclusion applies.
example : (Transfer.mk (.shareSale .sharesOnly 30 false) true).excepted = false := by decide

-- (2.011): A merges into B under a 15(1.5)(c)(i) foreign merger; within 150 days an unrelated purchaser owns all of B.
example : (Transfer.mk (.foreignMerger 150 false) false).excepted = true := by decide
-- After 200 days: too late.
example : (Transfer.mk (.foreignMerger 200 false) false).excepted = false := by decide
-- B stays in the group: no exception, so a deferred loss stays out of earnings under (2)(j)(iii).
def loss : AffiliateEarnings.Expense := { amount := 5000000, deductibleUnderLaw := false, designatedDeferral := true }
example : ((Transfer.mk .stays false).expense loss).deducted = 0 := by decide
example : ((Transfer.mk (.foreignMerger 150 false) false).expense loss).deducted = 5000000 := by decide

#guard (explain dropAndSell).conclusion
