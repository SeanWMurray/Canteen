import Canteen.ITA.S233_1.RelatedNonResidents

/-!
# Tests: 233.1, 233.2

Constructed examples.
-/

namespace Canteen.Tests.RelatedNonResidents

open Canteen Canteen.ITA Canteen.ITA.RelatedNonResidents

-- 233.1: a Canadian subsidiary buying $800,000 of inventory from its US parent and paying $300,000 of royalties to a
-- Dutch sister: $1,100,000, so a return for each.
def deals : List Transaction := [{ counterparty := "US parent", value := 800000_00 }, { counterparty := "NL sister", value := 300000_00 }]
example : reportableValue .resident deals = 1100000_00 ∧ returnsFor .resident deals = ["US parent", "NL sister"] := by decide
-- Only $900,000 in total: none.
example : returnsFor .resident [{ counterparty := "US parent", value := 900000_00 }] = [] := by decide
-- An arm's length supplier is not counted.
example : returnsFor .resident ({ counterparty := "Supplier", nonArmsLengthNonResident := false, value := 5000000_00 } :: deals.take 1) = [] := by decide
-- Two transactions with the same parent: one return.
example : returnsFor .resident [{ counterparty := "US parent", value := 700000_00 }, { counterparty := "US parent", value := 700000_00 }] = ["US parent"] := by decide

-- (1)(a): a US company's Canadian branch: only transactions relating to the Canadian business count.
def branch : List Transaction := [{ counterparty := "US affiliate", relatesToCanadianBusiness := false, value := 3000000_00 }]
example : returnsFor .nonResidentInCanada branch = [] ∧ returnsFor .resident branch = ["US affiliate"] := by decide
-- A partnership carrying on business in Canada with no resident member: (a); with one: (b).
example : Reporter.canadianBusinessOnly (.partnership false true) = true ∧ Reporter.canadianBusinessOnly (.partnership true false) = false := by decide
example : Reporter.reporting (.partnership false false) = false := by decide
-- (5): through an upper-tier partnership.
example : memberOf false true = true := by decide

-- 233.2(4): a Canadian who contributed to a Bahamas trust: a return; to a foreign pension trust for non-residents, or as
-- a mutual fund: none.
example : mustFile true .other {} = true ∧ mustFile true (.foreignPension true true true true) {} = false := by decide
example : mustFile true .other { excludedKind := true } = false ∧ mustFile false .other {} = false := by decide
example : mustFile true .other { role := .none } = false := by decide
-- (4.1): a non-arm's length loan to a foreign foundation: reported; for listed shares (specified foreign property): not.
example : ({} : Transfer).reportable = true ∧ ({ forSpecifiedProperty := true } : Transfer).reportable = false := by decide
-- (5): relying on a sibling's return due on day 120 when one's own is due on day 90: day 120.
example : electedDue 90 120 = 120 := by decide

example : (explain .resident deals).conclusion = true := by decide

end Canteen.Tests.RelatedNonResidents
