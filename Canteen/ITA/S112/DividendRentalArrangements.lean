import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Dividend rental arrangements, DRA shares, synthetic equity arrangements and specified hedging transactions:
# 248(1), 260(6.2)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-1-dra-share-synthetic-equity.txt`;
"dividend rental arrangement" in `statute/ITA-112-1-2.9.txt` and 260(6.2) in `statute/ITA-260.txt`):

**248(1) "dividend rental arrangement"** of a person is (a) an arrangement it enters into mainly to receive a dividend
(other than on a prescribed share or a distress preferred share, or a 15(3) amount) where someone else bears the risk
of loss or enjoys the opportunity for gain on the share in any material respect; (b) for greater certainty, one under
which a corporation receives a dividend that would, but for 112(2.3), be deductible and it (or its partnership) must pay
another compensation, deemed by 260(5.1) a dividend, for that dividend or one on an identical or equivalent share; (b.1)
a specified hedging transaction on a DRA share of the person; and (c) any other synthetic equity arrangement on a DRA
share of the person.

**"DRA share"** of a person is a share (a) it owns, (b) on which it is deemed by 260(5.1) to receive a dividend while
an agreement gives it all or substantially all the risk and opportunity, (c) held by a trust that designates a dividend
to it under 104(19), (d) on which it is deemed by 82(2) to receive a dividend, or (e) otherwise on whose dividends it is
(or but for 112(2.3) would be) entitled to the 112(1) deduction.

**"synthetic equity arrangement"** on a DRA share (a) is one or more arrangements entered into by the person or
non-arm's length or affiliated persons (connected persons) with counterparties that (treating the connected persons' as
the person's) eliminate all or substantially all its risk of loss and opportunity for gain on the share, a connected
person entering into one knowing or where it ought to have known of that effect; (b) not (ii) a synthetic short
position entered into to offset, and offsetting all the income amounts of, the person's synthetic long position on a
share it owns, nor (iii) an agreement to buy shares under which a counterparty (or an affiliated group) acquires
control of the issuer, unless the issuer exists mainly to fit this exception.

**"specified hedging transaction"** on a DRA share is a transaction or series (a) entered into by the person, being a
registered securities dealer (or a partnership of them), or by a connected dealer, (b) that (as if the person entered
into it) eliminates all or substantially all of its risk and opportunity on the share, judged alone, (c) on which 260(6)
(a) would (but for 260(6.2)) allow the person or connected dealer a deduction, and (d) for a connected dealer, whose
effect it knew or ought to have known.

**"fully collateralized arrangement"** A securities lending arrangement under which the borrower throughout gives the
lender money or government securities worth at least 95% of the lent security, and enjoys all or substantially all the
income from and gain on that collateral.

**260(6.2)** A registered securities dealer entering into a specified hedging transaction on a DRA share of itself or a
connected person deducts the lesser of (a) the compensation it becomes obliged to pay that year under the transaction
that would be a deemed dividend to the recipient, and (b) the dividends received on the DRA share that the recipient
identified in its return as not deductible because of 112(2.3) (less what it deducts under 260(6.1)).

The arrangements' effects, purposes and knowledge are given.
-/

namespace Canteen.ITA.DividendRentalArrangements

open Canteen

/-! ## DRA shares -/

structure Share where
  owned : Bool := false
  /-- (b): deemed by 260(5.1) to receive a dividend, with all or substantially all the risk and opportunity. -/
  slaWithRisk : Bool := false
  /-- (c): a 104(19) designation by a trust holding it. -/
  trustDesignation : Bool := false
  /-- (d). -/
  spousalDividend : Bool := false
  /-- (e): entitled (or but for 112(2.3) entitled) to the 112(1) deduction on its dividends. -/
  deductionEntitled : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Share.isDra (s : Share) : Bool :=
  s.owned || s.slaWithRisk || s.trustDesignation || s.spousalDividend || s.deductionEntitled

/-! ## Synthetic equity arrangements and specified hedging transactions -/

inductive Party where
  | person
  /-- A non-arm's length or affiliated person, alone or with the person. -/
  | connected
  deriving Repr, DecidableEq, Inhabited

structure Arrangement where
  party : Party := .person
  /-- With the connected persons' agreements treated as the person's, all or substantially all of its risk of loss
  and opportunity for gain on the share is eliminated. -/
  eliminatesRisk : Bool := true
  /-- Specified hedging transaction (b): the same effect, judged without the other transactions on the share. -/
  eliminatesRiskAlone : Bool := true
  /-- (a)(iii), specified hedging (d): the connected person knew or ought to have known of the effect. -/
  knowledge : Bool := false
  /-- (b)(ii): a synthetic short position entered into to offset, and offsetting all income amounts of, a synthetic
  long position on a share the person owns. -/
  offsetsLong : Bool := false
  /-- (b)(iii): an agreement to buy shares by which a counterparty (or affiliated group) acquires control of the issuer,
  the issuer not existing mainly to fit the exception. -/
  controlAcquisition : Bool := false
  /-- Specified hedging (a): the person (or a connected dealer entering into it) is a registered securities dealer, or a
  partnership all of whose members are. -/
  byDealer : Bool := false
  /-- Specified hedging (c): 260(6)(a), read without 260(6.2), would allow a deduction in respect of it. -/
  dealerDeduction : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Arrangement.knowing (a : Arrangement) : Bool := a.party == .person || a.knowledge

def Arrangement.syntheticEquity (a : Arrangement) : Bool :=
  a.eliminatesRisk && a.knowing && !a.offsetsLong && !a.controlAcquisition

def Arrangement.specifiedHedging (a : Arrangement) : Bool :=
  a.byDealer && a.eliminatesRiskAlone && a.dealerDeduction && a.knowing

/-! ## Dividend rental arrangements -/

structure Facts where
  share : Share
  /-- (a): mainly to receive a dividend, someone else bearing the risk or enjoying the gain in a material respect; the
  dividend is on a prescribed or distress preferred share, or is a 15(3) amount. -/
  mainlyForDividend : Bool := false
  otherBearsRisk : Bool := false
  excludedDividend : Bool := false
  /-- (b): a dividend deductible but for 112(2.3), with compensation (deemed a dividend by 260(5.1)) owed for it or
  for a dividend on an identical or equivalent share. -/
  compensationOwed : Bool := false
  arrangements : List Arrangement := []
  deriving Repr, DecidableEq, Inhabited

def Facts.paragraphA (f : Facts) : Bool := f.mainlyForDividend && f.otherBearsRisk && !f.excludedDividend

def Facts.hedged (f : Facts) : Bool := f.share.isDra && f.arrangements.any Arrangement.specifiedHedging

def Facts.synthetic (f : Facts) : Bool :=
  f.share.isDra && f.arrangements.any (fun a => a.syntheticEquity && !a.specifiedHedging)

/-- A dividend rental arrangement, so 112(2.3) denies the dividend deduction. -/
def Facts.rental (f : Facts) : Bool := f.paragraphA || f.compensationOwed || f.hedged || f.synthetic

/-! ## The dealer's deduction, 260(6.2), and full collateral -/

/-- 260(6.2): the compensation owed this year under the transaction (less what 260(6.1) allows) and the dividends the
recipient identified as not deductible because of 112(2.3). -/
def dealerDeduction (compensation underSixOne identified : Cents) : Cents :=
  min (compensation - underSixOne) identified

/-- "fully collateralized arrangement": the lowest collateral over the term, against the lent security's value at
that time, and whether the borrower keeps the collateral's income and gain. -/
def fullyCollateralized (lowestCollateral securityValue : Cents) (borrowerKeepsReturn : Bool) : Bool :=
  borrowerKeepsReturn && decide (securityValue * 95 ≤ lowestCollateral * 100)

/-! ## Truths -/

theorem not_dra_no_hedge (f : Facts) (h : f.share.isDra = false) : f.hedged = false ∧ f.synthetic = false := by
  simp [Facts.hedged, Facts.synthetic, h]

theorem offset_not_synthetic (a : Arrangement) (h : a.offsetsLong = true) : a.syntheticEquity = false := by
  simp [Arrangement.syntheticEquity, h]

theorem deduction_le (c s i : Cents) : dealerDeduction c s i ≤ i := Nat.min_le_right _ _

def explain (f : Facts) : Finding :=
  ⟨f.rental, [⟨s!"A dividend rental arrangement: {f.rental}.", "ITA 248(1) \"dividend rental arrangement\"; 112(2.3)"⟩],
    []⟩

end Canteen.ITA.DividendRentalArrangements
