import Canteen.ITA.S91.FapiTiming

/-!
# Tests: 91(1.1) to (1.4), (2), (3), (4.1) to (4.7), (6) and (7)

Constructed examples.
-/

namespace Canteen.Tests.FapiTiming

open Canteen Canteen.ITA Canteen.ITA.FapiTiming

-- (1.1): Canco's affiliate earns FAPI; Canco sells half of it to an arm's length buyer mid-year: the year ends then.
example : stubPeriod true (.percentageChange false) = true := by decide
-- Sold to a related Canadian corporation whose percentage rises by the same amount: no stub period.
example : stubPeriod true (.percentageChange true) = false := by decide
-- An acquisition of control where 95(2)(f.1) excludes the accrued FAPI from the buyer: a stub period; otherwise not.
example : stubPeriod true (.acquisitionOfControl true) = true ∧ stubPeriod true (.acquisitionOfControl false) = false := by
  decide
-- (1.4): a controlled foreign affiliate's sale with a joint election.
example : stubPeriod true (.disposition true) = true ∧ stubPeriod true (.disposition false) = false := by decide
-- No FAPI inclusion: nothing.
example : stubPeriod false (.percentageChange false) = false := by decide
-- (1.2): the event at tick 500: the year ends at 499 and the next begins at 501.
example : years 500 true = ⟨499, 501⟩ := by decide
-- (1.3).
example : aggregatePercentage [2500, 2500] = 5000 ∧ connected true false true true = true := by decide
example : connected true false true false = false := by decide

-- (2), (3): $1,000,000 of FAPI in blocked currency, a $600,000 reserve allowed; next year $800,000 of FAPI, no reserve:
-- $400,000 then $1,400,000.
example : netInclusion 1000000_00 0 600000_00 = 400000_00 := by decide
example : netInclusion 800000_00 (reserve 1000000_00 600000_00) 0 = 1400000_00 := by decide

-- (4.1), (4.7): a lower-tier affiliate's shares are treated as debt abroad (dividends deductible): no foreign accrual
-- tax on $300,000 paid.
example : foreignAccrualTax 300000_00 [{ dividendsDeductible := true }] = 0 := by decide
-- (4.5): a difference only because the affiliate is disregarded abroad: the tax stands.
example : foreignAccrualTax 300000_00 [{ ownsLessAbroad := true, onlyEntityClassification := true }] = 300000_00 := by
  decide
-- (4.1)(a)(ii), (4.6): a reverse hybrid partnership allocating less income abroad: denied, unless only because of
-- allocation differences.
example : foreignAccrualTax 300000_00 [{ lesserPartnershipShare := true }] = 0 := by decide
example : foreignAccrualTax 300000_00 [{ lesserPartnershipShare := true, onlyPartnershipDifferences := true }] =
    300000_00 := by decide

-- (6): bought from a sister company with $500,000 of 92 additions and $100,000 of deductions: $400,000 more for 91(5).
example : inherited 0 500000_00 100000_00 = 400000_00 := by decide
-- (7): from a partnership, the member's $200,000 share of additions and $50,000 of deductions.
example : fromPartnership 100000_00 200000_00 50000_00 = 250000_00 := by decide

example : (explain true (.percentageChange false)).conclusion = true := by decide

end Canteen.Tests.FapiTiming
