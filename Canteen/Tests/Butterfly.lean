import Canteen.ITA.S55.Butterfly

/-!
# Tests: butterfly reorganizations (55(3)(b), (3.1) to (3.4), (6))

Aco and Bco each own half of Distco, whose shares are worth $2,000,000 in all. Distco owns cash of
$400,000, investments of $600,000 and business property of $1,000,000. To split up, Distco transfers
half of each type to Bco for Bco shares, Distco redeems Bco's shares of it (a permitted redemption),
and Bco redeems its shares held by Distco; each redemption gives rise to a dividend. Constructed examples.
-/

namespace Canteen.Tests.Butterfly

open Canteen Canteen.ITA Canteen.ITA.Butterfly

def types : List PropertyType := [⟨"cash", 40000000⟩, ⟨"investments", 60000000⟩, ⟨"business", 100000000⟩]

def bco : Transferee := { name := "Bco", sharesValue := 100000000, received := [("cash", 20000000), ("investments", 30000000), ("business", 50000000)] }

def split : Distribution := { types := types, transferees := [bco], issuedSharesValue := 200000000 }

def reorg : Reorganization :=
  { distribution := split, transfereesSharesRedeemed := true, dividendOn := .permittedRedemption (.ofTransfereesShares true),
    later := { recipient := .transferee, relatedAfter := false, base := 80000000 } }

-- Half of each type: a distribution, and a qualifying butterfly.
example : split.holds = true ∧ qualifies reorg = true := by decide
-- The $1,000,000 redemption dividend Bco receives, over safe income of $300,000, is not caught by 55(2).
def dividend : IntercorporateDividends.Facts :=
  { description := "the redemption dividend to Bco", amount := 100000000, reducesGain := .fact true, onRedemption := true,
    safeIncome := 30000000, unrelatedEvents := [.increaseInInterest] }
example : IntercorporateDividends.caught dividend = 70000000 := by decide
example : IntercorporateDividends.caught (withButterfly dividend reorg) = 0 := by decide
-- All the business property and nothing else, the same value: not a distribution of each type.
def lopsided : Distribution := { split with transferees := [{ bco with received := [("business", 100000000)] }] }
example : lopsided.holds = false ∧ qualifies { reorg with distribution := lopsided } = false := by decide
-- 55(3.02): by a specified corporation to an acquiror, all property is one type: it is.
example : ({ lopsided with bySpecifiedCorporationToAcquiror := true } : Distribution).holds = true := by decide
-- $1,000 short of the investments: within a $5,000 tolerance, but not exactly.
def short : Distribution := { split with transferees := [{ bco with received := [("cash", 20000000), ("investments", 29900000), ("business", 50000000)] }] }
example : short.holds = false ∧ ({ short with tolerance := 500000 } : Distribution).holds = true := by decide
-- (3)(b)(i)(B), (ii): neither wound up nor the transferee's shares redeemed; a dividend not on a permitted redemption.
example : qualifies { reorg with transfereesSharesRedeemed := false } = false := by decide
example : qualifies { reorg with dividendOn := .other } = false := by decide
example : qualifies { reorg with dividendOn := .permittedRedemption (.ofTransfereesShares false) } = false := by decide

-- (3.1)(a): a property contributed to Distco in contemplation of the split: lost; bought for cash: not.
example : qualifies { reorg with priorAcquisitions := [⟨"a contributed building", none⟩] } = false := by decide
example : qualifies { reorg with priorAcquisitions := [⟨"a building bought for cash", some .forMoney⟩] } = true := by decide
-- (3.1)(b)(i): a 20% holder of Distco sells to an unrelated buyer in the series: lost; unless a qualified person.
def sale : VendorSale := { sharesOrDerived := true, vendorHoldings := [⟨20, 100, false⟩], acquiredByUnrelated := true }
example : qualifies { reorg with vendorSales := [sale] } = false := by decide
example : qualifies { reorg with vendorSales := [{ sale with vendorQualified := true }] } = true := by decide
-- (3.4): 20% of a specified class only: not a specified shareholder for (3.1)(b)(i).
example : qualifies { reorg with vendorSales := [{ sale with vendorHoldings := [⟨20, 100, true⟩] }] } = true := by decide
-- 9%: not a specified shareholder.
example : qualifies { reorg with vendorSales := [{ sale with vendorHoldings := [⟨9, 100, false⟩] }] } = true := by decide
-- (3.1)(b)(ii): an acquisition of control in the series; (3.2)(g): not by incorporation.
example : qualifies { reorg with controlAcquisitions := [{}] } = false := by decide
example : qualifies { reorg with controlAcquisitions := [{ incorporationOrDirector := true }] } = true := by decide
-- (3.1)(b)(iii)(A), (3.2)(c): Bco buys a Distco share in contemplation from its own subsidiary: related only if it
-- buys all of that person's shares, or is related to Distco after.
def buy : ShareAcquisition := { acquirer := .transferee }
example : qualifies { reorg with shareAcquisitions := [buy] } = false := by decide
example : qualifies { reorg with shareAcquisitions := [{ buy with acquiredAll := true }] } = true := by decide
example : qualifies { reorg with shareAcquisitions := [{ buy with fromPartnership := true, acquiredAll := true }] } = false := by decide
-- (3.1)(c): after the split, Bco sells $100,000 of the business property it received to an unrelated buyer: more than
-- 10% of the $800,000 of non-cash property received.
def sold : LaterAcquisition := { description := "a business line sold", value := 10000000 }
example : qualifies { reorg with later := { reorg.later with acquisitions := [sold] } } = false := by decide
-- Exactly 10%: not more than 10%. In the ordinary course of business: not counted. Related after: no test.
example : qualifies { reorg with later := { reorg.later with acquisitions := [{ sold with value := 8000000 }] } } = true := by decide
example : qualifies { reorg with later := { reorg.later with acquisitions := [{ sold with exception := some .ordinaryCourse }] } } = true := by decide
example : qualifies { reorg with later := { reorg.later with acquisitions := [sold], relatedAfter := true } } = true := by decide
#guard (rule.explain { reorg with later := { reorg.later with acquisitions := [sold] } }).steps.any (·.citation == "ITA 55(3.1)(c), (d); 55(3.5)")

-- "permitted exchange" (b)(iii): acquiror shares of $1,000,000, a participant with $600,000 of $1,000,000 of Distco's
-- shares: its acquiror shares must be worth $600,000.
def exch : AcquirorExchange :=
  { onlyParticipants := true, acquirorValue := 100000000, distributingValue := 100000000,
    participants := [{ name := "P", distributingShares := 60000000, acquirorShares := 60000000 }] }
example : (Exchange.toAcquiror exch).permitted = true := by decide
example : (Exchange.toAcquiror { exch with participants := [{ name := "P", distributingShares := 60000000, acquirorShares := 50000000 }] }).permitted = false := by decide
example : (Exchange.toAcquiror { exch with onlyParticipants := false }).permitted = false := by decide
-- (a): a 86(1) exchange, unless it results in an acquisition of control.
example : (Exchange.rollover true false).permitted = true ∧ (Exchange.rollover true true).permitted = false := by decide
-- "specified class": preferred shares issued for $100,000, paid-up capital $100,000, redeemable for $100,000 and unpaid
-- dividends, non-voting; redeemable for $110,000, they are not.
def pref : ShareClass := { paidUpCapital := 10000000, consideration := 10000000, redemptionEntitlement := 10000000, nonVoting := true }
example : pref.specified = true ∧ ({ pref with redemptionEntitlement := 11000000 } : ShareClass).specified = false := by decide
example : ({ pref with nonVoting := false } : ShareClass).specified = false := by decide
-- "specified corporation": exchanged on 2020-06-01; a distribution to another corporation on 2023-05-31 is within three
-- years, one on 2023-06-01 is not.
def spec : SpecifiedCorporationFacts := { publicOrWhollyOwned := true, exchangeDate := ⟨2020, 6, 1⟩, exchange := exch }
example : spec.specified = true := by decide
example : ({ spec with distributionsToOthers := [⟨2023, 5, 31⟩] } : SpecifiedCorporationFacts).specified = false := by decide +kernel
example : ({ spec with distributionsToOthers := [⟨2023, 6, 1⟩] } : SpecifiedCorporationFacts).specified = true := by decide +kernel
-- (3.1)(a) does not reach a specified corporation's distribution.
example : qualifies { reorg with specifiedCorporation := some spec, priorAcquisitions := [⟨"a contributed building", none⟩] } = true := by decide +kernel
-- "qualified person".
def qp : QualifiedPersonFacts :=
  { armsLength := true, exchangedOrAmended := true, listedBefore := true, listedAfter := true, specifiedButForConversion := true,
    nonVoting := true, redemptionEntitlement := 10000000, consideration := 10000000 }
example : qp.qualified = true ∧ ({ qp with listedAfter := false } : QualifiedPersonFacts).qualified = false := by decide

-- 55(6): a listed share, not taxable Canadian property, exchanged in a public butterfly: the reorganization share is
-- deemed listed.
def rs : ReorganizationShare :=
  { butterflyDividend := true, issuedForOldShare := true, exchange := exch, oldShareListed := true, oldShareTCP := false, newShareListed := true }
example : rs.deemedListed = true ∧ ({ rs with oldShareTCP := true } : ReorganizationShare).deemedListed = false := by decide

end Canteen.Tests.Butterfly
