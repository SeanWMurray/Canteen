import Canteen.ITA.S125.SmallBusinessDeduction

/-!
# Tests: the small business deduction (125(1)), with partnerships and specified corporate income

Constructed examples, for taxation years after 2018 unless stated.
-/

namespace Canteen.Tests.SmallBusinessDeduction

open Canteen Canteen.ITA Canteen.ITA.SmallBusinessDeduction

-- An operating company with $600,000 of active business income: 19% of the $500,000 business limit, $95,000.
def opco : Facts := { activeIncome := 60000000, taxableIncome := 60000000, businessLimit := 50000000 }
example : least opco = 50000000 ∧ deduction opco = 9500000 := by decide

-- A professional corporation, one of ten equal partners in a firm earning $3,000,000: its specified partnership
-- business limit is a tenth of $500,000, $50,000; of its $280,000 of net partnership income, only $50,000 is eligible.
def firm : Partnership := { name := "the firm", g := 30000000, h := 2000000, share := 30000000, income := 300000000 }
def profco : Facts := { activeIncome := 0, taxableIncome := 28000000, businessLimit := 50000000, partnerships := [firm] }
example : firm.businessLimit = 5000000 ∧ firm.a = 5000000 ∧ specifiedPartnershipIncome profco = 5000000 ∧ deduction profco = 950000 := by
  decide
-- A short fiscal period of the partnership (146 days): the limit is prorated.
example : ({ firm with days := 146 } : Partnership).businessLimit = 2000000 := by decide
-- The partner assigns $30,000 of its limit to a designated member (125(8)): $20,000 left to it.
example : ({ firm with assignedOut := 3000000 } : Partnership).a = 2000000 := by decide
-- The designated member: a corporation of a partner's spouse serving the firm, $200,000 of income, $30,000 assigned.
example : ({ name := "the firm", member := false, g := 20000000, assignedIn := 3000000 } : Partnership).a = 3000000 := by decide
-- Nothing assigned: nil.
example : ({ name := "the firm", member := false, g := 20000000 } : Partnership).a = 0 := by decide
-- B: a $100,000 loss from its own business is set first against the partnership income above the limit, so the
-- $50,000 stays eligible.
example : specifiedPartnershipIncome { profco with activeLosses := 10000000 } = 15000000 ∧ paraA { profco with activeLosses := 10000000 } = 5000000 := by
  decide
-- (c) of A: the firm serves a private corporation of a partner, not all or substantially all at arm's length (judged).
example : ({ firm with nilRule := .judged "J-125-SPI-c" true } : Partnership).a = 0 := by decide
-- 125(6.2), (6.3): public corporations have 60% of the firm's income: nil.
example : ({ firm with controllersShare := 180000000 } : Partnership).a = 0 ∧ ({ firm with controllersShare := 150000000 } : Partnership).a = 5000000 := by
  decide
-- 125(6): two partnerships kept apart to multiply the deduction: only the larger counts.
def two : Facts := { profco with partnerships := [firm, { firm with name := "the clinic", share := 40000000, income := 400000000, g := 40000000, h := 0 }], multiplied := true }
example : specifiedPartnershipIncome two = 5000000 ∧ specifiedPartnershipIncome { two with multiplied := false } = 10000000 := by decide

-- Specified corporate income: a dental corporation earns $150,000 from management services to its shareholder's
-- private corporation, which assigns it $100,000 of its business limit (125(3.2)): $100,000 eligible.
def dental : Facts := { activeIncome := 0, servicesToPrivate := 15000000, assignedFromPrivate := 10000000, taxableIncome := 15000000, businessLimit := 50000000 }
example : specifiedCorporateIncome dental = 10000000 ∧ deduction dental = 1900000 := by decide
-- No assignment: nothing.
example : deduction { dental with assignedFromPrivate := 0 } = 0 := by decide
-- The Minister determines $80,000 reasonable: $80,000.
example : specifiedCorporateIncome { dental with ministerAmount := some 8000000 } = 8000000 := by decide
-- The private corporation can assign no more than the $150,000 less what it deducted for it under (1)(a)(i)(B): say none.
example : assignable 15000000 0 = 15000000 := by decide
-- The assigning corporation's own limit falls by what it assigns.
example : paraC { opco with assignedOut := 10000000 } = 40000000 := by decide
-- 125(9): $50,000 earned by serving a partner instead of the firm, to avoid (1)(a)(ii): out of (1)(a).
example : paraA { opco with avoided := 5000000 } = 55000000 := by decide

-- (b): $2,800 of 126(1) credits take $10,000 off taxable income, $1,000 of 126(2) credits $4,000.
example : paraB { opco with ftc126_1 := 280000, ftc126_2 := 100000 } = 58600000 := by decide
-- 125(1.1): a year from July 1, 2017 to June 30, 2018, 184 days at 17.5% and 181 at 18%.
example : deduction { opco with daysBefore2018 := 184, days2018 := 181, daysAfter2018 := 0 } = 8873972 := by decide
-- Not a CCPC throughout the year: nothing.
example : deduction { opco with ccpc := false } = 0 := by decide

-- "personal services business": a one-person consulting corporation whose owner would be the client's employee
-- (judged).
def consultant : ServicesFacts := { specifiedShareholder := true, wouldBeEmployee := .judged "J-PSB" true }
example : personalServicesBusiness.holds consultant = true ∧ (personalServicesBusiness.explain consultant).reliesOn = ["J-PSB"] := by decide
-- More than five full-time employees, or an associated client: not a personal services business.
example : personalServicesBusiness.holds { consultant with moreThanFiveEmployees := true } = false ∧
    personalServicesBusiness.holds { consultant with associatedClient := true } = false := by decide

end Canteen.Tests.SmallBusinessDeduction
