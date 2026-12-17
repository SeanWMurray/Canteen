import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment
import Canteen.ITA.S142.FinancialInstitutions

/-!
# Regulations 9000 to 9004 and 6209: the prescribed persons and property of the financial institution rules

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-6209-9000-9004.txt`):

The 142.2(1) definitions (`FinancialInstitutions`) leave "prescribed" persons out of *financial institution*,
"prescribed" property out of *mark-to-market property* (through *excluded property*) and of *specified debt
obligation*, and "prescribed" shares out of the 142.2(3) significant-interest count; 248(1) adds "prescribed" shares to,
and leaves "prescribed" property out of, *lending asset*. These are those prescriptions.

**9000** Prescribed persons: the Business Development Bank of Canada, Farm Credit Canada, BDC Capital Inc., and a
related segregated fund trust (138.1(1)(a)) deemed created not more than two years before, whose trustee's interest cost
at most $5,000,000.

**9001** A share is prescribed property if (2)(a) the corporation was a *qualified small business corporation* just
after the taxpayer acquired it and either stayed one for a year or the taxpayer could not reasonably expect it to stop
being one within the year, or (b) it was issued in exchange for prescribed shares under this subsection. **(1)** A
qualified small business corporation is a CCPC that is an eligible corporation under 5100(1) (or would be, ignoring its
paragraph (e)), whose group (with related corporations) has total assets of at most $50,000,000 at GAAP carrying value
and at most 500 employees.

**9002(1)** A bank's debt obligation is prescribed property if it is an exposure to a designated country (8006) or a
United Mexican States Collateralized Par or Discount Bond due 2019. **(2)** A share is prescribed property if it is a
lending asset, or was issued as a 248(1) "term preferred share" (e) share and would be a term preferred share at any
time in the year ignoring the definition's closing words (and June 1982 grandfathering). **(3)** A credit union's share
is prescribed property if, throughout its holding period, the corporation is a credit union, or (i) credit unions hold
shares with at least 50% of the votes and at least 50% of the value, (ii) no one other than a credit union controls it,
and (iii) no one would control it if every share not held by a credit union at some time in the period were that
person's. **(4)** A partnership with shares worth at least 50% of all the shares is looked through, its members holding
them in proportion to the value of their interests; **(5)** a credit union's wholly-owned subsidiary is a credit union.

**9002.1** A prescribed payment card corporation share is a share of MasterCard International Incorporated,
MasterCard Incorporated, Visa Inc. or Interac Corp., of an unlisted class, not convertible into or exchangeable for a
listed share, issued to the taxpayer or a related person.

**9003** A 9002(2)(b) share is prescribed for 142.2(3)(c): it never counts toward a significant interest.

**9004** A direct financing lease or other financing arrangement reported as a loan in the GAAP financial statements,
for whose subject property a 20(1)(a) deduction is available, is prescribed: not a specified debt obligation.

**6209** (a) A bank's preferred share of an arm's length corporation that is reported in its annual report to the
relevant authority (or its financial statements, if it files no report) as a substitute for a loan is a prescribed
share, so a lending asset; (b) a financial institution's mark-to-market property, inventory, and a financing lease as in
9004 are prescribed property, so not lending assets.
-/

namespace Canteen.ITA.PrescribedMarkToMarket

open Canteen

/-! ## Prescribed persons, 9000 -/

/-- 9000: a person that might be prescribed. -/
inductive Person where
  | businessDevelopmentBank
  | farmCreditCanada
  | bdcCapital
  /-- (c): a related segregated fund trust (138.1(1)(a)), the day it is deemed created, and the cost of the trustee's
  interest (138.1(1)(c), (d)). -/
  | segregatedFund (related : Bool) (created : Date) (trusteeCost : Cents)
  | other
  deriving Repr, DecidableEq

/-- 9000: a prescribed person at a time, so not a financial institution. -/
def Person.prescribed (at_ : Date) : Person → Bool
  | .businessDevelopmentBank | .farmCreditCanada | .bdcCapital => true
  | .segregatedFund related created cost =>
    related && !(Reassessment.addYears created 2).before at_ && decide (cost ≤ 500000000)
  | .other => false

/-! ## Qualified small business corporations, 9001 -/

/-- 9001(1): a corporation, with its related corporations, at a time. -/
structure Corporation where
  ccpc : Bool
  /-- (b): an eligible corporation under 5100(1), or one but for its paragraph (e). -/
  eligible : Bool
  eligibleButForE : Bool
  /-- (c): the GAAP carrying value of the total assets of it and its related corporations, consolidated or combined. -/
  groupAssets : Cents
  /-- (d): the employees of it and its related corporations. -/
  groupEmployees : Nat
  deriving Repr, DecidableEq

/-- 9001(1): a qualified small business corporation. -/
def Corporation.qualified (c : Corporation) : Bool :=
  c.ccpc && (c.eligible || c.eligibleButForE) && decide (c.groupAssets ≤ 5000000000) && decide (c.groupEmployees ≤ 500)

/-- 9001(2): how the taxpayer came to hold the share. -/
inductive SmallBusinessShare where
  /-- (a): acquired; the corporation just after; whether it stayed qualified for the year after; whether the taxpayer
  could reasonably expect then that it would stop being qualified within that year. -/
  | acquired (justAfter : Corporation) (qualifiedForYear : Bool) (expectedToCease : Bool)
  /-- (b): issued in exchange for shares of the corporation that were then prescribed under this subsection. -/
  | exchanged (forPrescribed : Bool)
  deriving Repr, DecidableEq

/-- 9001(2): the share is prescribed property, so excluded from mark-to-market property. -/
def SmallBusinessShare.prescribed : SmallBusinessShare → Bool
  | .acquired c year expected => c.qualified && (year || !expected)
  | .exchanged p => p

/-! ## Banks' debts and shares, 9002(1), (2), 9003 -/

/-- 9002(1): a debt obligation a bank holds. -/
structure BankDebt where
  /-- (a): an exposure to a designated country (8006). -/
  designatedCountry : Bool
  /-- (b), (c): a United Mexican States Collateralized Par Bond or Discount Bond due 2019. -/
  mexicanBradyBond : Bool
  deriving Repr, DecidableEq

def BankDebt.prescribed (d : BankDebt) : Bool := d.designatedCountry || d.mexicanBradyBond

/-- 9002(2): a share. -/
structure Share where
  /-- (a): a lending asset of the taxpayer in the year. -/
  lendingAsset : Bool
  /-- (b): just after issue, a share described in paragraph (e) of 248(1) "term preferred share". -/
  issuedAsTermPreferred : Bool
  /-- (b)(i), (ii): it would be a term preferred share at some time in the year, ignoring the definition's closing
  words, and treating one issued or acquired on or before 28 June 1982 as issued or acquired after. -/
  wouldBeTermPreferred : Bool
  deriving Repr, DecidableEq

/-- 9002(2)(b). -/
def Share.termPreferred (s : Share) : Bool := s.issuedAsTermPreferred && s.wouldBeTermPreferred

/-- 9002(2): prescribed property, so excluded from mark-to-market property. -/
def Share.prescribed (s : Share) : Bool := s.lendingAsset || s.termPreferred

/-- 9003: prescribed for 142.2(3)(c), so not counted toward a significant interest. -/
def Share.significantInterestPrescribed (s : Share) : Bool := s.termPreferred

/-! ## Credit unions' shares, 9002(3) to (5) -/

/-- A shareholder of the corporation in the credit union's holding period. -/
structure Holder where
  /-- A credit union, or (5) a credit union's subsidiary wholly-owned corporation. -/
  creditUnion : Bool
  /-- (3)(b)(iii): its shares were owned by a credit union throughout the holding period. -/
  throughout : Bool
  votes : Nat
  value : Cents
  deriving Repr, DecidableEq

/-- (4): a partnership's member: a credit union (or (5) subsidiary) or not, and the value of its interest. -/
structure Member where
  creditUnion : Bool
  throughout : Bool
  interest : Cents
  deriving Repr, DecidableEq

/-- A partnership that holds shares of the corporation. -/
structure Partnership where
  votes : Nat
  value : Cents
  members : List Member
  deriving Repr, DecidableEq

/-- The corporation's shareholders. -/
structure Shareholding where
  /-- (3)(a): the corporation is itself a credit union throughout. -/
  isCreditUnion : Bool
  holders : List Holder
  partnerships : List Partnership
  totalVotes : Nat
  totalValue : Cents
  /-- (3)(b)(ii): controlled, directly or indirectly in any manner whatever, by a person that is not a credit union. -/
  controlledByOther : Bool
  deriving Repr, DecidableEq

/-- (4): the partnership holds shares worth at least 50% of all the issued shares, so is deemed not to exist. -/
def Partnership.lookedThrough (total : Cents) (p : Partnership) : Bool := decide (total ≤ 2 * p.value)

/-- (4)(b): the members' holdings, in proportion to the value of their interests (rounded down). -/
def Partnership.allocated (p : Partnership) : List Holder :=
  let all := (p.members.map (·.interest)).sum
  p.members.map fun m =>
    ⟨m.creditUnion, m.throughout, if all = 0 then 0 else p.votes * m.interest / all,
      if all = 0 then 0 else p.value * m.interest / all⟩

/-- The holders, partnerships worth at least half looked through, the others kept as holders that are not credit
unions. -/
def Shareholding.effective (s : Shareholding) : List Holder :=
  s.holders ++ (s.partnerships.map fun p =>
    if p.lookedThrough s.totalValue then p.allocated else [⟨false, false, p.votes, p.value⟩]).flatten

def Shareholding.creditUnionVotes (s : Shareholding) : Nat :=
  ((s.effective.filter (·.creditUnion)).map (·.votes)).sum

def Shareholding.creditUnionValue (s : Shareholding) : Cents :=
  ((s.effective.filter (·.creditUnion)).map (·.value)).sum

/-- (3)(b)(iii): the votes of shares not owned by a credit union at some time in the holding period. -/
def Shareholding.otherVotes (s : Shareholding) : Nat :=
  ((s.effective.filter fun h => !(h.creditUnion && h.throughout)).map (·.votes)).sum

/-- 9002(3): the credit union's share is prescribed property. -/
def Shareholding.prescribed (s : Shareholding) : Bool :=
  s.isCreditUnion ||
    (decide (s.totalVotes ≤ 2 * s.creditUnionVotes) && decide (s.totalValue ≤ 2 * s.creditUnionValue) &&
      !s.controlledByOther && decide (2 * s.otherVotes ≤ s.totalVotes))

/-! ## Payment card shares, 9002.1 -/

inductive Issuer where
  | masterCardInternational | masterCard | visa | interac | other
  deriving Repr, DecidableEq

/-- 9002.1: a prescribed payment card corporation share, so excluded property under (b). -/
def paymentCard (issuer : Issuer) (classListed convertibleToListed issuedToTaxpayerOrRelated : Bool) : Bool :=
  issuer != .other && !classListed && !convertibleToListed && issuedToTaxpayerOrRelated

/-! ## Financing arrangements and lending assets, 9004, 6209 -/

/-- 9004, 6209(b)(iii): a financing arrangement reported as a loan under GAAP, for whose subject property 20(1)(a) is
available. -/
def financingLease (reportedAsLoan ccaDeductible : Bool) : Bool := reportedAsLoan && ccaDeductible

/-- 6209(a): a bank's preferred share of an arm's length corporation, a substitute for a loan to it (or a non-arm's
length corporation), reported as such in the annual report to the relevant authority or, where none is required, in the
financial statements. -/
structure PreferredShare where
  ownedByBank : Bool
  armsLength : Bool
  loanSubstitute : Bool
  /-- Reported as such in the annual report filed with the relevant authority. -/
  inAnnualReport : Bool
  /-- Supervised throughout the year but not required to file one, and reported as such in its financial statements. -/
  noReportRequired : Bool
  inStatements : Bool
  deriving Repr, DecidableEq

def PreferredShare.prescribed (p : PreferredShare) : Bool :=
  p.ownedByBank && p.armsLength && p.loanSubstitute && (p.inAnnualReport || (p.noReportRequired && p.inStatements))

/-- 6209(b): prescribed property, not a lending asset. -/
def excludedFromLending (markToMarket inventory lease : Bool) : Bool := markToMarket || inventory || lease

/-- 248(1) "lending asset": indebtedness or a prescribed share, but not prescribed property. -/
def lendingAsset (indebtedness : Bool) (share : Option PreferredShare) (markToMarket inventory lease : Bool) : Bool :=
  (indebtedness || (match share with
    | some p => p.prescribed
    | none => false)) && !excludedFromLending markToMarket inventory lease

/-! ## Into the 142.2 definitions -/

/-- 142.2(1) "excluded property" (b), (e): a property with its prescriptions filled in. -/
def classify (p : FinancialInstitutions.Property) (paymentCardShare prescribedProperty : Bool) :
    FinancialInstitutions.Property :=
  { p with paymentCard := paymentCardShare, prescribed := prescribedProperty }

/-- 142.2(1) "specified debt obligation" (c): an instrument with 9004 filled in. -/
def classifyDebt (i : FinancialInstitutions.Instrument) (reportedAsLoan ccaDeductible : Bool) :
    FinancialInstitutions.Instrument :=
  { i with prescribed := financingLease reportedAsLoan ccaDeductible }

def explain (c : Corporation) : Finding :=
  if c.qualified then
    ⟨true, [⟨"A qualified small business corporation: shares acquired now are prescribed, not marked to market.",
      "ITR 9001"⟩], []⟩
  else
    ⟨true, [⟨"Not a qualified small business corporation: a financial institution marks its shares to market.",
      "ITR 9001(1); ITA 142.2(1)"⟩], []⟩

/-! ## Properties -/

/-- 9001(1)(c), (d): a group with more than 500 employees is never qualified. -/
theorem big_group (c : Corporation) (h : 500 < c.groupEmployees) : c.qualified = false := by
  simp [Corporation.qualified]; intros; omega

/-- 9004: a financing lease is never a specified debt obligation. -/
theorem lease_not_specified (i : FinancialInstitutions.Instrument) :
    (classifyDebt i true true).specified = false := by
  simp [classifyDebt, financingLease, FinancialInstitutions.Instrument.specified]

/-- 9002(2), 142.2(1): a prescribed share is never mark-to-market property. -/
theorem prescribed_not_marked (dealer : Bool) (p : FinancialInstitutions.Property) (card : Bool) :
    (classify p card true).markToMarket dealer = false := by
  simp [classify, FinancialInstitutions.Property.markToMarket, FinancialInstitutions.Property.excluded]

/-- 6209(b): a financial institution's mark-to-market property is never a lending asset. -/
theorem marked_not_lending (d : Bool) (s : Option PreferredShare) (i l : Bool) :
    lendingAsset d s true i l = false := by
  simp [lendingAsset, excludedFromLending]

/-- 9003: a share prescribed for 142.2(3)(c) is prescribed property too. -/
theorem significant_prescribed (s : Share) (h : s.significantInterestPrescribed = true) : s.prescribed = true := by
  simp [Share.prescribed, Share.significantInterestPrescribed] at *; simp [h]

end Canteen.ITA.PrescribedMarkToMarket
