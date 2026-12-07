import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 112, the rest: financial institutions' mark-to-market shares, the 112(5.2) proceeds adjustment, share
# exchanges, synthetic dispositions and partnership share losses: 112(2.01) to (2.03), (3.12), (5) to (5.4), (7) to (13)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-112-2.01-2.03-3.12-5-5.4-7-13.txt`):

**112(2.01)** A financial institution deducts no dividend under 112(1), (2) or 138(6) on a share that is (or would be,
if held) its mark-to-market property for the year. **(2.02)** For that, a share (other than of a financial institution)
that is (or would be) a tracking property is mark-to-market property, and a taxable preferred share is not unless it is
(or would be) a tracking property. **(2.03)** Not for an insurer's identified dividend on a share (other than a tracking
property) held, or a 104(19) designation on a mutual fund trust unit held, in connection with insurance contracts in the
ordinary course.

**112(5), (5.1)** 112(5.2) applies to a disposition (a) by a financial institution of a mark-to-market share on which it
received a dividend while its non-arm's length group held more than 5% of a class, or an 84(3) dividend, or (b) an actual
disposition of a share held less than 365 days that was mark-to-market property in a year after October 1994 when the
taxpayer was a financial institution. **(5.2)** The proceeds are A + B − (C − D): A the proceeds otherwise; B, with an
84(3) dividend, the dividends total, otherwise the lesser of the loss (with the cost bumps ignored) and the total of the
deductible taxable dividends, designated dividends and tax-free dividends on the share; C the earlier (5.2) increases and
stop-loss reductions on deemed dispositions; D the earlier (5.2) decreases. **(5.21)** A dividend (other than under
84(3)) counts in B only if received while the group held more than 5% of a class, or the share was held less than 365
days. **(5.3)** The cost on a deemed reacquisition ignores (5.2). **(5.4)** The tests ignore earlier deemed dispositions,
and totals run from the actual acquisition.

**112(3.12)** A trust's 104(19) designation to a partnership or trust beneficiary is left out of the (3.1)(c) total if the
trust establishes that an individual received the dividend. **(7)** A new share received for an old one under 51, 85.1, 86
or 87 is the same share for (3) to (3.32), but the old share's dividends follow it, and the loss reduction is capped, in
the proportion of its adjusted cost base to that of all the new shares.

**112(8), (9), (9.1)** A taxpayer is deemed not to own a property during a synthetic disposition period of 30 days or
more, for the holding-period tests, unless it owned the property throughout the 365 days before that period; and not for
(5.21)(b) for a dividend received during the period. **(10)** A synthetic equity arrangement on fewer than all of a
taxpayer's identical shares covers them in the order they were acquired.

**112(11)** The cost of a partnership interest that is not capital property is reduced by the taxpayer's share of the
partnership's (and lower-tier partnerships') losses on shares, computed without (3.1), (4) and (5.2), not already
deducted. **(12)** On a disposition of the interest, the fiscal periods are deemed to end just before, and the shares to be
sold at value, the losses allocated by specified proportion. **(13)** A transferee adds to its cost the transferor's (11)
deductions (other than those to which (3.1) would apply).

Status, holdings, dividends, values and the history totals are given; proportions are in basis points and amounts are
rounded down.
-/

namespace Canteen.ITA.FinancialInstitutionShares

open Canteen

/-! ## Mark-to-market shares and the dividend deduction, 112(2.01) to (2.03) -/

structure Share where
  /-- Mark-to-market property apart from (2.02) (or would be, if held). -/
  markToMarketOtherwise : Bool := false
  /-- (2.02)(a): a tracking property (or would be, if held). -/
  tracking : Bool := false
  /-- A share of a financial institution. -/
  ofFinancialInstitution : Bool := false
  /-- (2.02)(b). -/
  taxablePreferred : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2.02): mark-to-market property for (2.01)(b). -/
def Share.markToMarket (s : Share) : Bool :=
  if s.tracking && !s.ofFinancialInstitution then true
  else if s.taxablePreferred && !s.tracking then false
  else s.markToMarketOtherwise

/-- (2.03): an insurer's identified dividend on a share (not (2.02)(a)(i) tracking property) or mutual fund trust unit
held in connection with insurance contracts in the ordinary course. -/
def insurerException (insurer heldForPolicies trackingNow identified : Bool) : Bool :=
  insurer && heldForPolicies && !trackingNow && identified

/-- (2.01): the dividend deduction is denied. -/
def deductionDenied (financialInstitution : Bool) (s : Share) (insurerExcepted : Bool) : Bool :=
  financialInstitution && s.markToMarket && !insurerExcepted

/-! ## Holding periods and synthetic dispositions, 112(8) to (9.1) -/

/-- (8), (9): held throughout the 365 days, given the actual holding, any synthetic disposition period's length, and
whether the property was owned throughout the 365 days before that period. -/
def held365 (actually : Bool) (syntheticDays : Nat) (ownedBeforeSynthetic : Bool) : Bool :=
  actually && (decide (syntheticDays < 30) || ownedBeforeSynthetic)

/-! ## The proceeds adjustment, 112(5) to (5.4) -/

structure Dividend where
  /-- The amount counted under (5.2) B(b)(ii): deductible taxable, designated or tax-free. -/
  amount : Cents
  /-- Received under 84(3). -/
  redemption : Bool := false
  /-- Received while the non-arm's length group held more than 5% of a class. -/
  groupOver5 : Bool := false
  /-- (9.1): received during a synthetic disposition period. -/
  inSyntheticPeriod : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Disposition where
  financialInstitution : Bool := true
  markToMarket : Bool := true
  /-- (5.1)(a): an actual disposition. -/
  actual : Bool := true
  /-- (5.1)(b), (5.21)(b): held throughout the 365 days (from the actual acquisition, (5.4)), ignoring (8). -/
  heldActually : Bool := false
  syntheticDays : Nat := 0
  ownedBeforeSynthetic : Bool := false
  /-- (5.1)(c): mark-to-market property in a year after October 1994 when the taxpayer was a financial institution. -/
  markToMarketAfter1994 : Bool := true
  dividends : List Dividend := []
  /-- A: the proceeds otherwise. -/
  proceeds : Cents
  /-- (5.2) B(b)(i): the cost, with the 87(2)(e.2), (e.4), 88(1)(c), 138(11.5)(e) and 142.5(2)(b) bumps ignored. -/
  costUnbumped : Cents
  /-- C and D: earlier increases and stop-loss reductions, and earlier decreases, on deemed dispositions. -/
  c : Cents := 0
  d : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Disposition.held (x : Disposition) : Bool := held365 x.heldActually x.syntheticDays x.ownedBeforeSynthetic

/-- (5): a financial institution's mark-to-market share with a substantial-holding or 84(3) dividend. -/
def Disposition.under5 (x : Disposition) : Bool :=
  x.financialInstitution && x.markToMarket && x.dividends.any (fun v => v.groupOver5 || v.redemption)

/-- (5.1): an actual disposition of a share held less than 365 days, mark-to-market property after October 1994. -/
def Disposition.under51 (x : Disposition) : Bool := x.actual && !x.held && x.markToMarketAfter1994

def Disposition.applies (x : Disposition) : Bool := x.under5 || x.under51

/-- (5.21): a dividend counts in B(b)(ii). -/
def Disposition.counts (x : Disposition) (v : Dividend) : Bool :=
  v.redemption || v.groupOver5 || !(if v.inSyntheticPeriod then x.heldActually else x.held)

/-- (5.2) B(b)(ii). -/
def Disposition.dividendTotal (x : Disposition) : Cents :=
  ((x.dividends.filter (x.counts ·)).map (·.amount)).sum

/-- (5.2) B. -/
def Disposition.b (x : Disposition) : Cents :=
  if x.dividends.any (·.redemption) then x.dividendTotal else min (x.costUnbumped - x.proceeds) x.dividendTotal

/-- (5.2): A + B − (C − D), not below nil. -/
def Disposition.adjustedProceeds (x : Disposition) : Cents :=
  if x.applies then x.proceeds + x.b + x.d - x.c else x.proceeds

/-- (5.3): the cost on a deemed reacquisition ignores (5.2). -/
def Disposition.reacquisitionCost (x : Disposition) : Cents := x.proceeds

/-! ## Trust designations, 112(3.12) -/

/-- (3.12): a designation to a partnership or trust beneficiary counted in the (3.1)(c) total. -/
def designationCounted (amount : Cents) (toPartnershipOrTrust receivedByIndividual : Bool) : Cents :=
  if toPartnershipOrTrust && receivedByIndividual then 0 else amount

/-! ## Share exchanges, 112(7) -/

/-- (7)(a): the old share's dividend that follows a new share. -/
def dividendFollowing (dividend acbNew acbAllNew : Cents) : Cents :=
  if acbAllNew = 0 then 0 else dividend * acbNew / acbAllNew

/-- (7)(b): the cap on the loss reduction on the new share. -/
def reductionCap (acbOld acbNew acbAllNew : Cents) : Cents :=
  if acbAllNew = 0 then 0 else acbOld * acbNew / acbAllNew

/-- (7): the reduction of a loss on the new share. -/
def exchangedReduction (reductionOtherwise acbOld acbNew acbAllNew : Cents) : Cents :=
  min reductionOtherwise (reductionCap acbOld acbNew acbAllNew)

/-! ## Synthetic equity arrangements on some identical shares, 112(10) -/

/-- (10): the shares of each lot (in order of acquisition) covered by an arrangement on `n` of them. -/
def coveredLots : List Nat → Nat → List Nat
  | [], _ => []
  | lot :: rest, n => min lot n :: coveredLots rest (n - lot)

/-! ## Partnership interests that are not capital property, 112(11) to (13) -/

/-- (12): the taxpayer's share of the losses on the partnership's shares deemed sold at value, by specified proportion
(basis points). -/
def deemedLossShare (shares : List (Cents × Cents)) (proportionBp : Nat) : Cents :=
  (shares.map fun (acb, value) => acb - value).sum * proportionBp / 10000

/-- (11): the cost of the interest after deducting the share of partnership share losses not already deducted. -/
def interestCost (cost lossShare alreadyDeducted : Cents) : Cents := cost - (lossShare - alreadyDeducted)

/-- (13): the transferee's cost: the price plus the transferor's (11) deductions, other than those (3.1) would cover. -/
def transfereeCost (price transferorDeductions covered31 : Cents) : Cents := price + (transferorDeductions - covered31)

/-! ## Results -/

/-- (2.02)(b): a taxable preferred share that is not tracking property is never mark-to-market property. -/
theorem preferred_not_mtm (s : Share) (h : s.taxablePreferred = true) (ht : s.tracking = false) :
    s.markToMarket = false := by
  simp [Share.markToMarket, h, ht]

/-- (2.01): only a financial institution is denied. -/
theorem needs_fi (s : Share) (e : Bool) : deductionDenied false s e = false := rfl

/-- (5.2): without the conditions, the proceeds stand. -/
theorem not_applies (x : Disposition) (h : x.applies = false) : x.adjustedProceeds = x.proceeds := by
  simp [Disposition.adjustedProceeds, h]

/-- (7)(b): never more than the reduction otherwise. -/
theorem exchanged_le (r o n a : Cents) : exchangedReduction r o n a ≤ r := Nat.min_le_left _ _

/-- (11): the cost never rises. -/
theorem interest_le (c l d : Cents) : interestCost c l d ≤ c := Nat.sub_le _ _

/-- (10): one covered count for each lot. -/
theorem covered_length (lots : List Nat) (n : Nat) : (coveredLots lots n).length = lots.length := by
  induction lots generalizing n with
  | nil => rfl
  | cons _ _ ih => simp [coveredLots, ih]

def explain (x : Disposition) : Finding :=
  ⟨x.applies,
    [⟨s!"Financial institution's mark-to-market share with a substantial or 84(3) dividend: {x.under5}.", "ITA 112(5)"⟩,
     ⟨s!"Mark-to-market share held less than 365 days: {x.under51}.", "ITA 112(5.1)"⟩,
     ⟨s!"Proceeds: {formatCents x.adjustedProceeds}.", "ITA 112(5.2)"⟩], []⟩

end Canteen.ITA.FinancialInstitutionShares
