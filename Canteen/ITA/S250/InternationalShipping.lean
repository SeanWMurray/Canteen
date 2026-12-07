import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# International shipping: foreign-incorporated shipping corporations, holding entities and the exemptions: 250(6) to
# (6.05), 81(1)(c) to (c.4), 248(1) "international shipping" and "international traffic"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-250-6-6.05-81-1-c-c.4.txt`):

**248(1)** *International shipping* is operating a ship (owned or leased, directly or in a pool) primarily to carry
passengers or goods in international traffic (a voyage whose principal purpose is carriage into, out of, or outside
Canada, Great Lakes and St. Lawrence ports counting as Canadian except between foreign places), including chartering it
while a related or affiliated person has complete possession, control and command, and incidental activities; not
offshore storage or processing, fishing, cable laying, salvage, towing, tugs, offshore oil and gas (other than
transport), dredging, or bareboat leasing to an unaffiliated lessee in which the lessor has no eligible interest.

**250(6)** A corporation formed outside Canada is resident in its home country and not in Canada for a year if (a) its
principal business is international shipping, or it holds eligible interests in eligible entities throughout the year
that (with debts of eligible entities owed to it by them, related persons or affiliated partnerships) are at least 50%
of the cost amount of its property at all times; (b) all or substantially all of its gross revenue is from international
shipping, eligible interests and such interest; (c) it was not continued into Canada before the year-end; and (d) it
elects. **(6.01)** Partnership profit allocations are gross revenue from the interest. **(6.02), (6.03)** An entity
servicing eligible entities (not with excluded activities), wholly owned by eligible entities or holding eligible
interests in each with its group, and owned all or substantially all by would-be eligible entities, is deemed to have
international shipping as its principal business and its service revenue to be from it. **(6.04)** *Eligible entities*
are corporations deemed non-resident by (6), Canadian corporations meeting (6)(a) and (b), and partnerships and trusts
meeting (6)(a) and (b); an *eligible interest* is 25% of the votes and value of a corporation, or 25% of the value of a
trust or partnership. **(6.05)** Interests of related corporations and affiliated persons are counted.

**81(1)(c)** A non-resident's Canadian income from international shipping or aircraft in international traffic is
exempt on reciprocity; **(c.1)** a Canadian-resident corporation meeting 250(6)(a) and (b) is exempt on its
international shipping income; **(c.2), (c.3)** gains on its vessels (accrued while so used) and related movable
property are exempt; **(c.4)** recapture is exempt in the proportion B/(B + C) of the class's E.2 to E amounts.

Gross revenues, cost amounts, voting and value percentages (basis points) and the facts are given; "all or
substantially all" is taken as 90%.
-/

namespace Canteen.ITA.InternationalShipping

open Canteen

/-! ## International shipping and traffic, 248(1) -/

inductive Activity where
  | carriage | charterWithControl | incidental
  | offshoreStorage | fishing | cableLaying | salvage | towing | tugboat | offshoreOilAndGas | dredging
  /-- (i): a bareboat lease, and whether the lessor (or an affiliate) has an eligible interest in the lessee. -/
  | bareboatLease (lessorEligibleInterest : Bool)
  deriving Repr, DecidableEq, Inhabited

def Activity.shipping : Activity → Bool
  | .carriage | .charterWithControl | .incidental => true
  | .bareboatLease e => e
  | _ => false

inductive Place where
  | canada | greatLakesForeign | foreign
  deriving Repr, DecidableEq, Inhabited

/-- "international traffic": into, out of, or outside Canada; Great Lakes and St. Lawrence ports count as Canadian
except on a voyage between two places outside Canada. -/
def internationalTraffic (origin destination : Place) : Bool :=
  match origin, destination with
  | .canada, .canada => false
  | .canada, _ | _, .canada => true
  | .foreign, .foreign => true
  | .greatLakesForeign, .foreign | .foreign, .greatLakesForeign => true
  | .greatLakesForeign, .greatLakesForeign => false

/-! ## Eligible interests and entities, 250(6.04), (6.05) -/

/-- An eligible interest: 25% of the votes and the value (a corporation), or 25% of the value (a trust or partnership),
counting the related and affiliated holders' interests. -/
def eligibleInterest (corporation : Bool) (votesBp valueBp : Nat) : Bool :=
  decide (2500 ≤ valueBp) && (!corporation || decide (2500 ≤ votesBp))

/-! ## The deemed non-residence, 250(6), (6.01) -/

structure Corporation where
  formedAbroad : Bool := true
  /-- (a)(i): principal business international shipping. -/
  shippingPrincipalBusiness : Bool := false
  /-- (a)(ii): eligible interests held throughout, and the lowest share (bp) of cost amounts in eligible interests and
  debts of eligible entities. -/
  holdsEligibleInterests : Bool := false
  lowestHoldingShareBp : Nat := 0
  /-- (b): gross revenue: from shipping, eligible interests (including partnership allocations, (6.01)) and interest on
  eligible entities' debts, and the total. -/
  qualifyingRevenue : Cents
  grossRevenue : Cents
  /-- (c): continued into Canada before the year-end; (d) the election. -/
  continuedInCanada : Bool := false
  elects : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Corporation.businessTest (c : Corporation) : Bool :=
  c.shippingPrincipalBusiness || (c.holdsEligibleInterests && decide (5000 ≤ c.lowestHoldingShareBp))

def Corporation.revenueTest (c : Corporation) : Bool := decide (c.grossRevenue * 9 ≤ c.qualifyingRevenue * 10)

/-- 250(6): resident in its home country and not in Canada. -/
def Corporation.deemedNonResident (c : Corporation) : Bool :=
  c.formedAbroad && c.businessTest && c.revenueTest && !c.continuedInCanada && c.elects

/-- 250(6.04)(a), (a.1): an eligible entity (a corporation): deemed non-resident, or Canadian meeting (a) and (b). -/
def Corporation.eligibleEntity (c : Corporation) : Bool :=
  c.deemedNonResident || (!c.formedAbroad && c.businessTest && c.revenueTest)

/-! ## Service entities, 250(6.02), (6.03) -/

structure ServiceEntity where
  /-- (b): revenue from services to eligible entities (not excluded activities), shipping, eligible interests and
  interest, and the total. -/
  qualifyingRevenue : Cents
  grossRevenue : Cents
  /-- (c): wholly owned by the eligible entity, or its group holds eligible interests in each. -/
  whollyOwnedOrGroupInterests : Bool
  /-- (d): owned all or substantially all (bp) by would-be eligible entities. -/
  ownedByEligibleBp : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (6.03): deemed to have international shipping as its principal business. -/
def ServiceEntity.deemedShipping (s : ServiceEntity) : Bool :=
  decide (s.grossRevenue * 9 ≤ s.qualifyingRevenue * 10) && s.whollyOwnedOrGroupInterests &&
    decide (9000 ≤ s.ownedByEligibleBp)

/-! ## The exemptions, 81(1)(c) to (c.4) -/

/-- (c): a non-resident's shipping or aircraft income, on reciprocity. -/
def nonResidentExempt (income : Cents) (reciprocity : Bool) : Cents := if reciprocity then income else 0

/-- (c.1): a Canadian-resident corporation meeting 250(6)(a) and (b): its international shipping income. -/
def residentExempt (c : Corporation) (shippingIncome : Cents) : Cents :=
  if c.businessTest && c.revenueTest then shippingIncome else 0

/-- (c.2): the part of a vessel's taxable capital gain accrued while used solely in international shipping by a
qualifying corporation (days so used of days held). -/
def vesselGainExempt (gain : Cents) (qualifyingDays heldDays : Nat) : Cents :=
  if heldDays = 0 then 0 else gain * min qualifyingDays heldDays / heldDays

/-- (c.4): A × B/(B + C) of recapture. -/
def recaptureExempt (recapture e2 e : Cents) : Cents := if e2 + e = 0 then 0 else recapture * e2 / (e2 + e)

theorem no_election (c : Corporation) (h : c.elects = false) : c.deemedNonResident = false := by
  simp [Corporation.deemedNonResident, h]

theorem vessel_le (g : Cents) (q h : Nat) : vesselGainExempt g q h ≤ g := by
  unfold vesselGainExempt; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.min_le_right _ _))

def explain (c : Corporation) : Finding :=
  ⟨c.deemedNonResident,
    [⟨if c.deemedNonResident then "The corporation is resident in its home country and not in Canada."
        else "The corporation is not deemed non-resident under 250(6).", "ITA 250(6)"⟩], []⟩

end Canteen.ITA.InternationalShipping
