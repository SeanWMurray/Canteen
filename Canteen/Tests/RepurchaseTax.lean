import Canteen.ITA.S183_3.RepurchaseTax

/-!
# Tests: Part II.2, sections 183.3 and 183.4

Constructed examples.
-/

namespace Canteen.Tests.RepurchaseTax

open Canteen Canteen.ITA Canteen.ITA.RepurchaseTax

example : covered .residentCorporation true = true ∧ covered .mutualFundCorporation true = false := by decide
example : covered .residentCorporation false = false ∧ covered .siftLikeTrust true = true := by decide
example : substantiveDebt true true true true = true ∧ substantiveDebt true false true true = false := by decide
example : specifiedAffiliate false 5001 = true ∧ specifiedAffiliate false 5000 = false := by decide

-- A listed Canadian company buys back $50,000,000 of common shares under a normal course issuer bid and issues
-- $10,000,000 of shares to employees and $5,000,000 for cash: 2% × $35,000,000 = $700,000.
def ncib : Year where
  kind := .residentCorporation
  listed := true
  buybacks := [{ value := 50000000_00 }]
  issuances := [{ value := 10000000_00, how := .employee }, { value := 5000000_00, how := .cash }]
example : ncib.a = 50000000_00 ∧ ncib.c = 15000000_00 ∧ ncib.tax = 700000_00 := by decide
-- Shares issued for shares of a target (not a qualifying issuance) do not offset: $1,000,000.
def ncib2 : Year := { ncib with issuances := [{ value := 25000000_00, how := .other }] }
example : ncib2.tax = 1000000_00 := by decide
-- Preferred shares that are substantive debt: out of A.
example : { ncib with buybacks := [{ value := 50000000_00, substantiveDebt := true }] }.tax = 0 := by decide
-- A subsidiary buys the parent's shares: deemed the parent's; an EPSP trust's purchase: not.
example : { ncib with buybacks := [{ value := 50000000_00, acquirer := .affiliate }] }.a = 50000000_00 := by decide
example : { ncib with buybacks := [{ value := 50000000_00, acquirer := .employeePlan }] }.a = 0 := by decide

-- (2)B: a share exchange on a takeover, $40,000,000 of shares for $30,000,000 of the acquirer's shares and $10,000,000 of
-- cash: B = $10,000,000, tax $200,000; a dissent or winding-up: none.
def takeover : Year where
  kind := .residentCorporation
  listed := true
  buybacks := [{ value := 40000000_00, reorg := some .equityExchange, equityConsideration := 30000000_00 }]
  issuances := []
example : takeover.a = 0 ∧ takeover.b = 10000000_00 ∧ takeover.tax = 200000_00 := by decide
example : { takeover with buybacks := [{ value := 40000000_00, reorg := some .other }] }.tax = 0 := by decide

-- (4): $900,000 bought back: under $1,000,000, no tax; in a 73-day year the threshold is $200,000.
def small : Year := { kind := .residentCorporation, listed := true, buybacks := [{ value := 900000_00 }], issuances := [] }
example : small.tax = 0 := by decide
example : { small with days := 73 }.threshold = 200000_00 ∧ { small with days := 73 }.tax = 18000_00 := by decide

-- (3): an issuance whose primary purpose is to increase C does not count.
example : { ncib with issuances := [{ value := 50000000_00, how := .cash, avoidance := true }] }.tax = 1000000_00 := by
  decide

-- 183.4: a trust files within 90 days.
example : returnDays .trust 183 120 = 90 := by decide

example : (explain ncib).conclusion = true := by decide

end Canteen.Tests.RepurchaseTax
