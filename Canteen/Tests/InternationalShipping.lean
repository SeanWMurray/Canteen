import Canteen.ITA.S250.InternationalShipping

/-!
# Tests: 250(6) to (6.05), 81(1)(c) to (c.4), 248(1) "international shipping"

Constructed examples.
-/

namespace Canteen.Tests.InternationalShipping

open Canteen Canteen.ITA Canteen.ITA.InternationalShipping

-- 248(1): carrying containers, chartering with crew control: shipping; dredging, towing: not; a bareboat lease to an
-- unrelated lessee: not; to a 30%-held lessee: shipping.
example : Activity.carriage.shipping = true ∧ Activity.charterWithControl.shipping = true := by decide
example : Activity.dredging.shipping = false ∧ Activity.towing.shipping = false := by decide
example : (Activity.bareboatLease false).shipping = false ∧ (Activity.bareboatLease true).shipping = true := by decide
-- "international traffic": Montreal to Rotterdam: yes; Thunder Bay to Montreal: no; Duluth to Chicago (both foreign
-- Great Lakes ports): no; Duluth to Rotterdam: yes.
example : internationalTraffic .canada .foreign = true ∧ internationalTraffic .canada .canada = false := by decide
example : internationalTraffic .greatLakesForeign .greatLakesForeign = false := by decide
example : internationalTraffic .greatLakesForeign .foreign = true := by decide

-- 250(6.04): 30% of the votes and value: eligible; 30% of the value but 10% of the votes: not; 25% of a partnership:
-- eligible.
example : eligibleInterest true 3000 3000 = true ∧ eligibleInterest true 1000 3000 = false := by decide
example : eligibleInterest false 0 2500 = true := by decide

-- 250(6): a Barbados shipping company with 95% of its revenue from carriage, electing: non-resident; continued into
-- Canada: not; 80% shipping revenue: not.
def bajan : Corporation := { shippingPrincipalBusiness := true, qualifyingRevenue := 95_000000_00, grossRevenue := 100_000000_00 }
example : bajan.deemedNonResident = true ∧ ({ bajan with continuedInCanada := true } : Corporation).deemedNonResident = false := by decide
example : ({ bajan with qualifyingRevenue := 80_000000_00 } : Corporation).deemedNonResident = false := by decide
-- (a)(ii): a holding company whose eligible interests are at least 60% of its property throughout: qualifies; 40%: not.
def holdco : Corporation :=
  { holdsEligibleInterests := true, lowestHoldingShareBp := 6000, qualifyingRevenue := 10_000000_00,
    grossRevenue := 10_000000_00 }
example : holdco.deemedNonResident = true ∧ ({ holdco with lowestHoldingShareBp := 4000 } : Corporation).deemedNonResident = false := by decide
-- (6.04)(a.1): a Canadian-formed corporation meeting (a) and (b): an eligible entity.
example : ({ bajan with formedAbroad := false } : Corporation).eligibleEntity = true := by decide

-- (6.02), (6.03): a ship-management company owned 100% by shipping companies, 95% of its revenue from their
-- management fees: deemed a shipping business.
def manager : ServiceEntity :=
  { qualifyingRevenue := 95_00, grossRevenue := 100_00, whollyOwnedOrGroupInterests := true,
    ownedByEligibleBp := 10000 }
example : manager.deemedShipping = true := by decide
example : ({ manager with ownedByEligibleBp := 5000 } : ServiceEntity).deemedShipping = false := by decide

-- 81(1)(c): a Danish carrier's $4,000,000 Canadian shipping income, Denmark reciprocating: exempt.
example : nonResidentExempt 4000000_00 true = 4000000_00 ∧ nonResidentExempt 4000000_00 false = 0 := by decide
-- (c.1): a Canadian corporation meeting 250(6)(a) and (b): $3,000,000 exempt.
example : residentExempt { bajan with formedAbroad := false } 3000000_00 = 3000000_00 := by decide
-- (c.2): a $1,000,000 taxable capital gain on a vessel held 10 years, 6 of them in qualifying use: $600,000 exempt.
example : vesselGainExempt 1000000_00 2190 3650 = 600000_00 := by decide
-- (c.4): $500,000 of recapture with E.2 of $300,000 and E of $200,000: $300,000 exempt.
example : recaptureExempt 500000_00 300000_00 200000_00 = 300000_00 := by decide

example : (explain bajan).conclusion = true := by decide

end Canteen.Tests.InternationalShipping
