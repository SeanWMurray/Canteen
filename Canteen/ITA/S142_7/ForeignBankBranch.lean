import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.Core.Date
import Canteen.ITA.S85.TransferToCorporation
import Canteen.ITA.S111.LossRestriction

/-!
# 142.7: conversion of a foreign bank's Canadian affiliate into a branch

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-142.7.txt`):

**142.7(1)** A *Canadian affiliate* of an entrant bank is a Canadian corporation affiliated with it immediately before
and, throughout from February 11, 1999, affiliated with it (or a foreign bank affiliated with it) and a bank, a trust
company, or an entity under a 521(1) order carrying on 518(3) activities. *Eligible property* is 85(1.1)(a) to (g.1)
property used or held in its Canadian business. An *entrant bank* is a non-resident corporation that is, or has applied
to become, an authorized foreign bank. **(2)** After a qualifying foreign merger, the predecessors' Canadian affiliates
(and their amalgamations) are deemed affiliated with the merged bank throughout, and a predecessor's compliance with
(11)(a) is the bank's.

**(3)** A jointly elected transfer of eligible property by the affiliate to the bank, used in its Canadian banking
business at once, is a section 85 rollover (without 85(1)(e.2)); **(4)** the agreed amount is the value for 15(1),
52(2), 69, 246(1) and 247(2.02). **(5)** A financial institution transferring a specified debt obligation at its tax
basis: the bank continues it for 142.2 to 142.4 and 142.6. **(6)** Mark-to-market property transferred in the window:
the bank continues the affiliate for 112(5)-(5.4), 142.2(1) and 142.5(9), the affiliate's year ending just before for
142.5(2).

**(7)** Loans, lending assets and receivables transferred, or 20(1)(l.1) or (m) obligations assumed, at value and
elected: the affiliate's year ends just before for the reserves; its 20(1)(l), (l.1), (m), (n) reserves for that year
and its unrecovered 20(1)(p) deductions are the bank's, and its 20(1)(n) and 40(1)(a)(iii), 44(1)(e)(iii) positions
pass to the bank. **(8)** A debt assumed as consideration: (a) elected, its value is the principal outstanding, not an
arm's length departure; (b) in a foreign currency, elected, the affiliate has no foreign exchange result and the bank's
is measured from the historical Canadian amounts (principal being the advances at their historical rates); (c) for
20(1)(e) and (f) it is not settled, the bank continuing the affiliate.

**(9), (10)** A dividend from the affiliate to the bank (or an affiliate resident in its country), actual or deemed,
elected: not a taxable dividend (except for 112(3)-(7)); added to the bank's 219(1)(g) amount for its first year
ending after, less, for an elected (3) transfer, the value over the agreed amount.

**(11)** The elections are valid only if the bank complied with the OSFI branching guide by December 14, 2001, filed in
prescribed form by the earlier of the two filing-due dates, and (for (3), (7), (8) and (10)) the event fell in the
window from the 534(1) order to the later of the earlier of a year after it and June 14, 2004, and June 14, 2002.

**(12)** On a dissolution or winding-up in the window, the bank carrying on the business and electing: the affiliate's
undeducted, still-deductible non-capital losses from its Canadian business (and 110.5 claims) and net capital losses
become the bank's, for the bank's year in which the loss year ended (or, by election, the preceding year); after an
acquisition of control, business losses are streamed (111(5)) and net capital losses lost. **(13)** After a (3) or
(12) election, 13(21.2)(e)(iii)(E), 18(15)(b)(iv), 40(3.4)(b)(v) and 69(5)(d) are disregarded for transfers to the
bank and its non-arm's length persons, and the bank continues the affiliate for 13(21.2), 18(15) and 40(3.4).
**(14)** The bank, by election, continues the affiliate for 142.4(4)(c) and (d).

Values, amounts, exchange rates and the dates are given.
-/

namespace Canteen.ITA.ForeignBankBranch

open Canteen

/-! ## Definitions, (1), (2) -/

/-- (1) "Canadian affiliate" (b): what it was throughout. -/
inductive AffiliateKind where
  | bank
  | trustCompany
  /-- (b)(iii): principal activity in Canada in 518(3)(a)(i) to (v) of the Bank Act, its shares held under a 521(1)
  order. -/
  | permittedEntity (heldUnderOrder : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

def AffiliateKind.qualifies : AffiliateKind → Bool
  | .bank | .trustCompany => true
  | .permittedEntity o => o
  | .other => false

structure Affiliate where
  canadianCorporation : Bool := true
  affiliatedImmediatelyBefore : Bool := true
  /-- (a): affiliated with the entrant bank, or a foreign bank affiliated with it, from February 11, 1999. -/
  affiliatedSince1999 : Bool := true
  kind : AffiliateKind := .bank
  /-- (2)(a)(i), (iii): a predecessor's affiliate (or their amalgamation) in a qualifying foreign merger, affiliated
  with the merged bank since the merger. -/
  predecessorAffiliate : Bool := false
  affiliatedSinceMerger : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (1), (2)(a): a Canadian affiliate. -/
def Affiliate.canadianAffiliate (a : Affiliate) : Bool :=
  a.canadianCorporation && a.affiliatedImmediatelyBefore && a.kind.qualifies
    && (a.affiliatedSince1999 || (a.predecessorAffiliate && a.affiliatedSinceMerger))

/-- (1): an entrant bank. -/
def entrantBank (nonResidentCorporation authorizedOrApplied : Bool) : Bool := nonResidentCorporation && authorizedOrApplied

/-- (1): eligible property. -/
def eligibleProperty (in85_1_1 usedInCanadianBusiness : Bool) : Bool := in85_1_1 && usedInCanadianBusiness

/-! ## Validity, (11), (2)(b) -/

/-- Royal assent to the *Income Tax Amendments Act, 2000*. -/
def royalAssent : Date := ⟨2001, 6, 14⟩

/-- The same day `n` years later (February 29 becoming February 28). -/
def plusYears (d : Date) (n : Nat) : Date :=
  let y := d.year + n
  ⟨y, d.month, min d.day (Date.daysInMonth y d.month)⟩

/-- Six months after royal assent: December 14, 2001. -/
def complianceDeadline : Date := ⟨2001, 12, 14⟩

def onOrBefore (a b : Date) : Bool := decide (a.toDays ≤ b.toDays)

/-- (11)(c)(ii): the end of the window. -/
def windowEnd (order : Date) : Date :=
  let earlier := if onOrBefore (plusYears order 1) (plusYears royalAssent 3) then plusYears order 1
    else plusYears royalAssent 3
  if onOrBefore (plusYears royalAssent 1) earlier then earlier else plusYears royalAssent 1

/-- (11)(c): within the window that starts with the 534(1) order. -/
def inWindow (order t : Date) : Bool := onOrBefore order t && onOrBefore t (windowEnd order)

inductive ElectionKind where
  | transfer3 | reserves7 | assumption8a | currency8b | dividend10 | dissolution12 | debt14
  deriving Repr, DecidableEq, Inhabited

structure Election where
  kind : ElectionKind
  /-- (11)(a): when the bank (or, (2)(b), a predecessor) complied with 1.1(b) and (c) of the branching guide. -/
  compliedOn : Option Date
  /-- (11)(b): when the prescribed form was filed, and the two filing-due dates for the year of the event. -/
  filedOn : Date
  affiliateDue : Date
  bankDue : Date
  /-- (11)(c): the 534(1) order, and the dividend, transfer or assumption. -/
  orderOn : Date
  eventOn : Date
  deriving Repr, DecidableEq, Inhabited

/-- (11): the election is valid. -/
def Election.valid (e : Election) : Bool :=
  let complied := match e.compliedOn with | some d => onOrBefore d complianceDeadline | none => false
  let due := if onOrBefore e.affiliateDue e.bankDue then e.affiliateDue else e.bankDue
  let timely := onOrBefore e.filedOn due
  match e.kind with
  | .debt14 => complied
  | .dissolution12 => complied && timely
  | _ => complied && timely && inWindow e.orderOn e.eventOn

/-- (2)(b): the bank complied if it or any predecessor did. -/
def compliedOn (bank : Option Date) (predecessors : List (Option Date)) : Option Date :=
  (bank :: predecessors).filterMap id |>.foldl (fun acc d => match acc with
    | some a => if onOrBefore a d then some a else some d
    | none => some d) none

/-! ## Rollover, (3), (4) -/

/-- (3): the transfer qualifies. -/
def rolloverApplies (a : Affiliate) (eligible usedInBranch : Bool) (e : Election) : Bool :=
  a.canadianAffiliate && eligible && usedInBranch && e.kind == .transfer3 && e.valid

/-- (3): the affiliate's proceeds and the bank's cost: section 85's elected amount without (e.2), or else value. -/
def proceeds (applies : Bool) (f : TransferToCorporation.Facts) : Cents :=
  if applies then TransferToCorporation.electedAmount { f with benefit := .fact false } else f.fairMarketValue

/-- (4): the value for 15(1), 52(2), 69(1), (4), (5), 246(1) and 247(2.02). -/
def valueForBenefitRules (applies : Bool) (f : TransferToCorporation.Facts) : Cents :=
  if applies then f.agreed else f.fairMarketValue

/-- (4): with the election, 69(1)(b)'s shortfall (value over proceeds) is nil where the agreed amount stood. -/
def shortfall (applies : Bool) (f : TransferToCorporation.Facts) : Cents :=
  valueForBenefitRules applies f - proceeds applies f

/-- (3): 85(1)(e.2) is excluded: no benefit is added to the elected amount. -/
theorem no_benefit (f : TransferToCorporation.Facts) :
    TransferToCorporation.benefitAddition { f with benefit := .fact false } = 0 := by
  simp [TransferToCorporation.benefitAddition, Answer.value]

/-- (3): outside the vehicle rules, the rolled amount never exceeds the property's value. -/
theorem rolled_le (f : TransferToCorporation.Facts) :
    TransferToCorporation.electedBeforeBenefit f ≤ f.fairMarketValue := Nat.min_le_left _ _

/-- (5): the bank continues the affiliate for a specified debt obligation. -/
def debtContinuity (elected3 financialInstitution : Bool) (agreed taxBasis : Cents) : Bool :=
  elected3 && financialInstitution && agreed == taxBasis

/-! ## Mark-to-market property, (6) -/

/-- (6)(b): the affiliate's year ends just before the transfer: 142.5(2) gives its gain or loss there, and (6)(a)
the bank continues it with the property at that value. -/
structure MtmResult where
  affiliateGain : Cents
  affiliateLoss : Cents
  bankCost : Cents
  continuity : Bool
  deriving Repr, DecidableEq

def mtmTransfer (affiliateInWindow : Bool) (cost valueBefore : Cents) : MtmResult :=
  if affiliateInWindow then ⟨valueBefore - cost, cost - valueBefore, valueBefore, true⟩
  else ⟨0, 0, cost, false⟩

/-! ## Reserves, (7) -/

structure Reserves where
  /-- (f)(i): 20(1)(l), (l.1), (m), (n) for the year deemed ended. -/
  l : Cents := 0
  l1 : Cents := 0
  m : Cents := 0
  n : Cents := 0
  /-- 20(1)(p) bad debts, and what 12(1)(i) has already brought back. -/
  p : Cents := 0
  pRecovered : Cents := 0
  /-- (f)(iv): 40(1)(a)(iii) or 44(1)(e)(iii) claimed for the last year. -/
  capitalGainsReserve : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (7)(a) to (d): the conditions. -/
def reservesApply (a : Affiliate) (atValue usedInBranch : Bool) (e : Election) : Bool :=
  a.canadianAffiliate && atValue && usedInBranch && e.kind == .reserves7 && e.valid

/-- (7)(f): what the bank, not the affiliate, brings back into income (12(1)(d), (d.1), (e), (i), 40(1)(a)(ii)). -/
def toBank (applies : Bool) (r : Reserves) : Cents :=
  if applies then r.l + r.l1 + r.m + r.n + (r.p - r.pRecovered) + r.capitalGainsReserve else 0

/-- What the affiliate still brings back. -/
def toAffiliate (applies : Bool) (r : Reserves) : Cents :=
  r.l + r.l1 + r.m + r.n + (r.p - r.pRecovered) + r.capitalGainsReserve - toBank applies r

private theorem nat_whole (t x : Nat) (h : t = x ∨ t = 0) : t + (x - t) = x := by omega

/-- Nothing is lost or counted twice: the add-back moves, whole. -/
theorem reserves_whole (applies : Bool) (r : Reserves) :
    toBank applies r + toAffiliate applies r = r.l + r.l1 + r.m + r.n + (r.p - r.pRecovered) + r.capitalGainsReserve := by
  unfold toAffiliate; apply nat_whole; unfold toBank; split <;> simp

/-! ## Assumed debts, (8) -/

/-- (8)(b)(ii): an advance outstanding, in foreign cents, with its exchange rate (Canadian dollars per unit,
millionths). -/
structure Advance where
  foreign : Nat
  rateMicro : Nat
  deriving Repr, DecidableEq, Inhabited

def Advance.cad (a : Advance) : Cents := a.foreign * a.rateMicro / 1000000

structure Assumption where
  /-- The principal outstanding (Canadian debts). -/
  principal : Cents := 0
  /-- In a foreign currency: the advances outstanding. -/
  advances : List Advance := []
  /-- The rate at the assumption. -/
  rateAtAssumption : Nat := 0
  fairMarketValue : Cents
  elect8a : Bool := false
  elect8b : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Assumption.foreignTotal (x : Assumption) : Nat := (x.advances.map (·.foreign)).sum
def Assumption.historical (x : Assumption) : Cents := (x.advances.map (·.cad)).sum
def Assumption.atAssumption (x : Assumption) : Cents := x.foreignTotal * x.rateAtAssumption / 1000000

/-- (8)(a), (b)(ii): the value of the consideration (the assumption amount, or else the debt's value). -/
def assumptionValue (x : Assumption) : Cents :=
  if x.elect8a then (if x.advances.isEmpty then x.principal else if x.elect8b then x.historical else x.atAssumption)
  else x.fairMarketValue

/-- (8)(b)(i)(A): the affiliate's foreign exchange gain and loss on the assumption. -/
def affiliateFx (x : Assumption) : Cents × Cents :=
  if x.elect8b || x.advances.isEmpty then (0, 0)
  else (x.historical - x.atAssumption, x.atAssumption - x.historical)

/-- (8)(b)(i)(B): the bank's gain and loss on settlement at a rate, measured from the historical amounts with the
election, and from the assumption without. -/
def bankFx (x : Assumption) (settlementRate : Nat) : Cents × Cents :=
  let paid := x.foreignTotal * settlementRate / 1000000
  let base := if x.elect8b then x.historical else x.atAssumption
  (base - paid, paid - base)

/-- (8)(c): 20(1)(e) and (f) continue with the bank. -/
def financingContinues (a : Affiliate) (inWindow : Bool) : Bool := a.canadianAffiliate && inWindow

/-! ## Dividends, (9), (10) -/

structure Dividend where
  amount : Cents
  /-- (9): to the bank, or to an affiliate resident in its country. -/
  toQualifyingRecipient : Bool := true
  /-- Deemed paid by 214(3)(a) (excluded). -/
  by214_3a : Bool := false
  /-- (10)(b): paid by an elected (3) transfer: the value and agreed amount. -/
  transferValue : Cents := 0
  transferAgreed : Cents := 0
  byElectedTransfer : Bool := false
  deriving Repr, DecidableEq, Inhabited

def dividendApplies (a : Affiliate) (d : Dividend) (e : Election) : Bool :=
  a.canadianAffiliate && d.toQualifyingRecipient && !d.by214_3a && e.kind == .dividend10 && e.valid

/-- (10)(a): a taxable dividend (so Part XIII applies) only without the election. -/
def taxableDividend (applies : Bool) : Bool := !applies

/-- (10)(b): the addition to the bank's 219(1)(g) amount. -/
def branchAddition (applies : Bool) (d : Dividend) : Cents :=
  if applies then d.amount - (if d.byElectedTransfer then d.transferValue - d.transferAgreed else 0) else 0

/-! ## Losses on dissolution, (12) -/

structure AffiliateLoss where
  /-- The Canadian business it is from; none for a 110.5 claim. -/
  business : Option String
  /-- The portion reasonably from the Canadian business or the 110.5 claim. -/
  amount : Cents
  deducted : Cents := 0
  /-- (d)(ii): still deductible in a year after the dissolution (not expired). -/
  stillDeductible : Bool := true
  /-- (e): its year ended before an acquisition of control of either. -/
  beforeAcquisition : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Dissolution where
  /-- (a), (b): dissolved or wound up in the window, the bank carrying on the business. -/
  inWindow : Bool := true
  bankCarriesOn : Bool := true
  election : Election
  losses : List AffiliateLoss := []
  netCapitalLosses : List (Cents × Bool) := []
  /-- (e): the bank's year after the acquisition: its businesses (for-profit and income). -/
  businesses : List LossRestriction.BusinessYear := []
  deriving Repr, Inhabited

def Dissolution.applies (x : Dissolution) : Bool :=
  x.inWindow && x.bankCarriesOn && x.election.kind == .dissolution12 && x.election.valid

/-- (d): the non-capital losses that become the bank's (unrestricted ones, and restricted ones, separately). -/
def AffiliateLoss.transferred (l : AffiliateLoss) : Cents := if l.stillDeductible then l.amount - l.deducted else 0

def unrestricted (x : Dissolution) : Cents :=
  if x.applies then ((x.losses.filter (!·.beforeAcquisition)).map (·.transferred)).sum else 0

/-- (e): the losses from before an acquisition of control, deductible only against the same business's income. -/
def restrictedDeductible (x : Dissolution) : Cents :=
  if !x.applies then 0 else
  let restricted := (x.losses.filter (·.beforeAcquisition)).filterMap fun l =>
    l.business.map fun b => ({ business := some b, amount := l.transferred } : LossRestriction.Loss)
  LossRestriction.nonCapitalDeductible { losses := restricted, businesses := x.businesses }

/-- (f), (g): net capital losses, nil where their year preceded an acquisition of control. -/
def netCapital (x : Dissolution) : Cents :=
  if x.applies then ((x.netCapitalLosses.filter (!·.2)).map (·.1)).sum else 0

/-- (h): the bank's year the loss is deemed to be for. -/
def lossYear (bankYear : Nat) (beginsAfterDissolution elects : Bool) : Nat :=
  if beginsAfterDissolution && elects then bankYear - 1 else bankYear

theorem restricted_le (x : Dissolution) :
    restrictedDeductible x ≤ restrictedDeductible x + unrestricted x := Nat.le_add_right _ _

/-! ## Stop-loss rules and debt, (13), (14) -/

/-- (13): the provisions read without, for transfers to the bank or its non-arm's length persons. -/
def disregarded (elected3or12 : Bool) : List String :=
  if elected3or12 then ["13(21.2)(e)(iii)(E)", "18(15)(b)(iv)", "40(3.4)(b)(v)", "69(5)(d)"] else []

/-- (14): the bank continues the affiliate for 142.4(4)(c), (d). -/
def debtLossContinuity (dissolvedInWindow carriesOn electedOtherBank : Bool) (e : Election) : Bool :=
  dissolvedInWindow && carriesOn && !electedOtherBank && e.kind == .debt14 && e.valid

def explain (applies : Bool) (f : TransferToCorporation.Facts) : Finding :=
  ⟨applies,
    [⟨s!"Proceeds to the Canadian affiliate and cost to the entrant bank: {formatCents (proceeds applies f)}.",
      "ITA 142.7(3)"⟩], []⟩

end Canteen.ITA.ForeignBankBranch
