import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 260: securities lending arrangements

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-260.txt`):

**260(1) "securities lending arrangement"** A lender transfers or lends a qualified security (a listed or designated
public share, a public or government debt obligation, a warrant or option on such a share, or a listed trust unit);
an identical security is reasonably expected back; the borrower must compensate the lender for every amount paid on
it meanwhile; the lender's risk of loss and opportunity for gain are not materially changed; and between non-arm's
length parties the arrangement is not intended to last more than 270 days; but not if a main purpose is to avoid or
defer a gain. **"specified securities lending arrangement"** Any other arrangement lending a listed share, or a
partnership or trust interest deriving value from one, with substantially identical property expected back to the
transferor or a non-arm's length or affiliated person, and the risk unchanged.

**260(2)** The loan is not a disposition, and the security stays the lender's. **(3), (4)** But taking other property for
the right to the security's return, or being in the position of having received proceeds had it not been lent, is a
disposition at that time, for the property's value or those proceeds.

**260(5), (5.1)** A compensation payment from a Canadian resident (or a non-resident through a Canadian permanent
establishment), or from a registered dealer, is received, to the extent of the underlying payment, as what it
replaces: a taxable dividend (eligible, **(1.1)** if it replaces an eligible dividend and the recipient is resident),
trust income and distributions, or otherwise interest; unless a main reason for the arrangement was to receive a
payment deductible or exempt to the recipient.

**260(6)** The payer deducts: (a) a registered dealer, no more than 2/3 of a payment received as a dividend; (b) for
other payments, the whole if it sold the security and its gain or loss is business income, otherwise the lesser of the
payment and the security distribution included in income (and not deducted) by it or a related person. **(6.1)** Under a
dividend rental arrangement, a corporation deducts the lesser of the dividend compensation it owes and the dividends it
received and identified as non-deductible under 112(2.3). **(7)** For section 129, a payment it cannot deduct under (6.1)
or (6.2) that its recipient receives as a dividend is a dividend paid by it (1/3 of it, for a registered dealer).

**260(8)** For Part XIII, a compensation payment is interest to the extent of the interest paid on the security and a
dividend to the extent of the dividend, but all interest if the security is a share of a non-resident corporation, the
parties are not at arm's length and the arrangement is not fully collateralized; a fee for the use of the security is
interest. **(8.1)** Without a reasonable fee, a borrower who gave money is deemed to pay a fee of the prescribed-rate
interest on the money less any excess the lender returns. **(8.3)** For treaty purposes the dividend is paid by the
issuer to the lender as beneficial owner, holding less than 10% if the arrangement is not fully collateralized and the
parties are not at arm's length.
-/

namespace Canteen.ITA.SecuritiesLending

/-! ## The arrangements: 260(1) -/

inductive Security where
  | listedShare
  | publicDebt
  | governmentDebt
  | shareOption
  | listedTrustUnit
  /-- A partnership or trust interest deriving value from a listed share. -/
  | derivedInterest
  | other
  deriving Repr, DecidableEq

def Security.qualified : Security → Bool
  | .listedShare | .publicDebt | .governmentDebt | .shareOption | .listedTrustUnit => true
  | _ => false

structure Arrangement where
  security : Security
  identicalReturnExpected : Bool
  /-- Returned to the transferor or a non-arm's length or affiliated person, identical or substantially identical. -/
  substantiallyIdenticalReturnExpected : Bool
  compensationObligation : Bool
  riskUnchanged : Bool
  armsLength : Bool
  intendedDays : Nat
  avoidancePurpose : Bool := false
  deriving Repr

def Arrangement.securitiesLending (a : Arrangement) : Bool :=
  a.security.qualified && a.identicalReturnExpected && a.compensationObligation && a.riskUnchanged &&
    (a.armsLength || decide (a.intendedDays ≤ 270)) && !a.avoidancePurpose

def Arrangement.specified (a : Arrangement) : Bool :=
  !a.securitiesLending && (a.security == .listedShare || a.security == .derivedInterest) &&
    a.substantiallyIdenticalReturnExpected && a.riskUnchanged

/-- 260(2): whether the loan is a disposition. -/
def Arrangement.disposition (a : Arrangement) : Bool := !a.securitiesLending

/-- 260(3), (4): the lender's proceeds when it takes other property for its right, or would have had proceeds. -/
def settlementProceeds (a : Arrangement) (propertyReceived deemedDividendPortion : Cents) : Option Cents :=
  if a.securitiesLending then some (propertyReceived - deemedDividendPortion) else none

/-! ## The recipient: 260(5), (5.1), (1.1) -/

inductive Underlying where
  | dividend (eligible : Bool)
  | trustAmount
  | interest
  deriving Repr, DecidableEq

inductive Character where
  | dividend (eligible : Bool)
  | trustAmount
  | interest
  /-- (5.1) does not apply: ordinary income (the payment is not given the underlying payment's character). -/
  | ordinary
  deriving Repr, DecidableEq

structure Receipt where
  underlying : Underlying
  /-- An SLA compensation payment from a Canadian resident or a non-resident through a permanent establishment, or a
  dealer compensation payment. -/
  qualifyingPayer : Bool
  /-- A main reason for the arrangement was to receive a deductible or exempt payment. -/
  mainReason : Bool := false
  recipientResident : Bool := true
  deriving Repr

def Receipt.character (r : Receipt) : Character :=
  if r.qualifyingPayer && !r.mainReason then
    match r.underlying with
    | .dividend e => .dividend (e && r.recipientResident)
    | .trustAmount => .trustAmount
    | .interest => .interest
  else .ordinary

/-! ## The payer: 260(6), (6.1), (7) -/

structure Payment where
  amount : Cents
  /-- How the recipient receives it under (5.1). -/
  receivedAsDividend : Bool
  registeredDealer : Bool
  /-- (6)(b)(i): the borrower sold the security, its gain or loss being business income. -/
  soldInBusiness : Bool := false
  /-- (6)(b)(ii)(B): the security distribution included (and not deducted) by it or a related person. -/
  distributionIncluded : Cents := 0
  deriving Repr

/-- 260(6). -/
def Payment.deduction (p : Payment) : Cents :=
  if p.receivedAsDividend then (if p.registeredDealer then 2 * p.amount / 3 else 0)
  else if p.soldInBusiness then p.amount
  else min p.amount p.distributionIncluded

/-- 260(6.1): a dividend rental arrangement. -/
def rentalDeduction (owed identifiedDividends : Cents) : Cents := min owed identifiedDividends

/-- 260(7): the taxable dividend deemed paid for section 129, of a payment not deductible under (6.1) or (6.2). -/
def Payment.deemedDividendPaid (p : Payment) : Cents :=
  if p.receivedAsDividend then (if p.registeredDealer then p.amount / 3 else p.amount) else 0

/-! ## Part XIII: 260(8), (8.1), (8.3) -/

structure PartXIII where
  interestPortion : Cents
  dividendPortion : Cents
  deriving Repr, DecidableEq

/-- 260(8)(a), (c): the payment's character for Part XIII. -/
def partXIII (compensation interestPaid dividendPaid : Cents) (foreignShare armsLength fullyCollateralized : Bool) :
    PartXIII :=
  if foreignShare && !armsLength && !fullyCollateralized then ⟨compensation, 0⟩
  else
    let i := min compensation interestPaid
    ⟨i, min (compensation - i) dividendPaid⟩

/-- 260(8.1): the deemed fee, without a reasonable fee: prescribed-rate interest on the money less the rebate the
lender pays beyond the money. -/
def deemedFee (reasonableFeePaid : Bool) (prescribedInterest money returned : Cents) : Cents :=
  if reasonableFeePaid then 0 else prescribedInterest - (returned - money)

/-- 260(8.3)(c): the lender is treated as holding under 10% (the portfolio treaty rate). -/
def portfolioHolding (fullyCollateralized armsLength : Bool) : Bool := !fullyCollateralized && !armsLength

/-! ## Results -/

/-- Arm's length lending is not limited to 270 days. -/
theorem arms_length_any_term (a : Arrangement) (h : a.armsLength = true) :
    a.securitiesLending = (a.security.qualified && a.identicalReturnExpected && a.compensationObligation &&
      a.riskUnchanged && !a.avoidancePurpose) := by
  simp [Arrangement.securitiesLending, h]

/-- An avoidance purpose takes the arrangement out of 260(2): the loan is a disposition. -/
theorem avoidance_disposes (a : Arrangement) (h : a.avoidancePurpose = true) : a.disposition = true := by
  simp [Arrangement.disposition, Arrangement.securitiesLending, h]

/-- The two arrangements are exclusive. -/
theorem exclusive (a : Arrangement) : !(a.securitiesLending && a.specified) := by
  cases h : a.securitiesLending <;> simp [Arrangement.specified, h]

private theorem split (a : Nat) : 2 * a / 3 + a / 3 ≤ a := by omega

/-- A dealer's dividend compensation: the 2/3 deducted and the 1/3 deemed a dividend paid never exceed the payment. -/
theorem dealer_split (p : Payment) (h : p.receivedAsDividend = true) (d : p.registeredDealer = true) :
    p.deduction + p.deemedDividendPaid ≤ p.amount := by
  simp only [Payment.deduction, Payment.deemedDividendPaid, h, d, ite_true]
  exact split _

/-- Outside a business, the deduction never exceeds what was included on the distribution. -/
theorem matched (p : Payment) (h : p.receivedAsDividend = false) (b : p.soldInBusiness = false) :
    p.deduction ≤ p.distributionIncluded := by
  simp only [Payment.deduction, h, b]
  exact Nat.min_le_right _ _

theorem deduction_le (p : Payment) : p.deduction ≤ p.amount := by
  unfold Payment.deduction
  split
  · split
    · exact Nat.div_le_of_le_mul (by omega)
    · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_left _ _

/-- Without a qualifying payer, the payment keeps no dividend character. -/
theorem ordinary_without_payer (r : Receipt) (h : r.qualifyingPayer = false) : r.character = .ordinary := by
  simp [Receipt.character, h]

private theorem portions (c i d : Nat) : min c i + min (c - min c i) d ≤ c := by omega

/-- Part XIII portions never exceed the payment. -/
theorem portions_le (c i d : Cents) (f a fc : Bool) :
    (partXIII c i d f a fc).interestPortion + (partXIII c i d f a fc).dividendPortion ≤ c := by
  unfold partXIII
  split
  · simp
  · exact portions _ _ _

theorem fee_le (r : Bool) (p m t : Cents) : deemedFee r p m t ≤ p := by
  unfold deemedFee
  split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

def explain (a : Arrangement) : Finding :=
  ⟨a.securitiesLending, [⟨if a.securitiesLending then "A securities lending arrangement: the loan is not a disposition."
    else "Not a securities lending arrangement: the transfer is a disposition.", "ITA 260(1), (2)"⟩], []⟩

end Canteen.ITA.SecuritiesLending
