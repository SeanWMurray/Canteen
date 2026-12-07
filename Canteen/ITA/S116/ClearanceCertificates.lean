import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Non-residents disposing of taxable Canadian property: notices, payments, certificates and excluded property:
# 116(1) to (4), (5.02), (5.1), (5.2), (5.4), (6), (6.1), (7), (8)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-116-1-4-5.02-5.2-5.4-6-8.txt`):

**116(1), (2)** A non-resident proposing to dispose of taxable Canadian property (other than (5.2) or excluded
property) may notify the Minister of the purchaser, the property, the estimated proceeds and the ACB; on paying 25% of
the estimate over the ACB (or giving security) it and the purchaser get a certificate with a *certificate limit* of the
estimate. **(3)** Otherwise it must notify the Minister within 10 days after disposing (unless an earlier notice named
the purchaser, estimated at least the proceeds and stated no more than the ACB); **(4)** on paying 25% of the proceeds
over the ACB (or security), a certificate issues. **(5.02)** A purchaser notifies within 30 days with the treaty
country. **(5.1)** For gifts and non-arm's length dispositions below value, fair market value replaces the proceeds and
the purchaser's cost. **(5.2)** For life insurance policies, Canadian resource and timber property, real property
inventory and depreciable taxable Canadian property, a certificate issues on paying an acceptable amount (or security),
fixing the proceeds or a reasonable amount; **(5.4)** an insurer is the purchaser on a 148 disposition. **(6)**
*Excluded property*: property taxable Canadian only by deeming; business inventory (other than real, resource or timber
property); listed shares and SIFT wind-up equity; mutual fund trust units; debt; property of licensed insurers and
authorized foreign banks in their Canadian business; options on or interests in those; and treaty-exempt property.
**(6.1)** Treaty-protected property is *treaty-exempt* unless the purchaser is related and gives no (5.02) notice.
**(7)** 138(12) definitions apply. **(8)** For residential property, the Minister may decline a certificate while
Underused Housing Tax returns or tax are outstanding.

Proceeds, values, ACB, days and the facts are given.
-/

namespace Canteen.ITA.ClearanceCertificates

open Canteen

/-! ## Excluded property, 116(6), (6.1) -/

inductive Kind where
  | deemedTaxableCanadian
  | inventory (realResourceOrTimber : Bool)
  | listedShare | mutualFundUnit | debt
  | insurerProperty | foreignBankProperty
  /-- (5.2) property: a life insurance policy, resource or timber property, real property inventory or depreciable
  taxable Canadian property. -/
  | section116_5_2
  | other
  deriving Repr, DecidableEq, Inhabited

structure Property where
  kind : Kind
  /-- (g), (h): an option on, or interest in, property of the kind (the kind given as the underlying one). -/
  derived : Bool := false
  treatyProtected : Bool := false
  /-- (6.1)(b): the purchaser is related, and whether it gave the (5.02) notice. -/
  relatedPurchaser : Bool := false
  purchaserNotice : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (6.1) "treaty-exempt property". -/
def Property.treatyExempt (p : Property) : Bool := p.treatyProtected && (!p.relatedPurchaser || p.purchaserNotice)

/-- (6) "excluded property". -/
def Property.excluded (p : Property) : Bool :=
  p.treatyExempt || match p.kind with
    | .deemedTaxableCanadian => !p.derived
    | .inventory rich => !rich
    | .listedShare | .mutualFundUnit | .debt | .insurerProperty | .foreignBankProperty => true
    | _ => false

/-- (1), (3): whether the 116(1) to (4) procedure is the one for the property. -/
def Property.inRegime (p : Property) : Bool := !p.excluded && p.kind != .section116_5_2

/-! ## The amounts, 116(1) to (4), (5.1) -/

/-- (5.1): the amount used for proceeds: fair market value for a gift or a non-arm's length disposition below it. -/
def measure (giftOrNonArmsLength : Bool) (proceeds value : Cents) : Cents :=
  if giftOrNonArmsLength && proceeds < value then value else proceeds

/-- (2)(a), (4)(a): the payment for a certificate: 25% of the gain. -/
def payment (proceeds acb : Cents) : Cents := (proceeds - acb) / 4

/-- An earlier 116(1) notice. -/
structure Notice where
  samePurchaser : Bool
  estimate : Cents
  acbStated : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (3): whether the after-the-fact notice is required. -/
def afterNoticeRequired (p : Property) (earlier : Option Notice) (proceeds acb : Cents) : Bool :=
  p.inRegime && match earlier with
    | some n => !(n.samePurchaser && decide (proceeds ≤ n.estimate) && decide (n.acbStated ≤ acb))
    | none => true

/-- (3): the notice's due day. -/
def afterNoticeDue (disposedOn : Nat) : Nat := disposedOn + 10

/-- (5.02): the purchaser's notice is in time. -/
def purchaserNoticeTimely (acquiredOn sentOn : Nat) : Bool := decide (sentOn ≤ acquiredOn + 30)

/-! ## Certificates, 116(2), (4), (5.2), (8) -/

/-- Whether the Minister must (or, (8), may decline to) issue the certificate: payment or security, and for residential
property, Underused Housing Tax compliance. -/
def certificateIssued (paidOrSecured residential uhtCompliant : Bool) : Bool :=
  paidOrSecured && (!residential || uhtCompliant)

/-- (2): the certificate limit: the estimate. -/
def certificateLimit (issued : Bool) (estimate : Cents) : Option Cents := if issued then some estimate else none

theorem payment_le (p a : Cents) : payment p a ≤ p := by
  unfold payment; exact Nat.le_trans (Nat.div_le_self _ _) (Nat.sub_le _ _)

theorem excluded_listed (p : Property) (h : p.kind = .listedShare) : p.excluded = true := by
  simp [Property.excluded, h]

def explain (p : Property) (earlier : Option Notice) (proceeds acb : Cents) : Finding :=
  ⟨afterNoticeRequired p earlier proceeds acb,
    [⟨if afterNoticeRequired p earlier proceeds acb
        then s!"Notify the Minister within 10 days; {formatCents (payment proceeds acb)} for a certificate."
        else "No 116(3) notice is required.", "ITA 116(3), (4)"⟩], []⟩

end Canteen.ITA.ClearanceCertificates
