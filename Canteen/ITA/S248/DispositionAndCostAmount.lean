import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# What is a disposition, and the cost amount of a property: 248(1) "disposition", "cost amount"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-1-disposition-cost-amount.txt`):

**248(1) "disposition"** includes (a) any transaction or event entitling a taxpayer to proceeds of disposition; (b) (i)
the redemption, acquisition or cancellation of a share, bond, debenture, note, mortgage, agreement of sale or similar
property, (ii) the settlement or cancellation of a debt or other right to receive an amount, (iii) the conversion of a
share on an amalgamation or merger, (iv) the expiry of an option, (v) a bare trust (not one in (a) to (e.1) of "trust"
in 108(1)) ceasing to act as agent for a beneficiary; (b.1) a 148 disposition of a life insurance policy interest; (c)
a transfer to a trust, or from a trust to a beneficiary; and (d) a payment from a trust because of a capital interest.
It does not include (e) a transfer with no change in beneficial ownership, unless (i) to a trust for the transferor,
(ii) from a trust to a beneficiary, or (iii) between trusts for the same beneficiaries; (f) such a transfer between
Canadian resident trusts not in satisfaction of a beneficiary's right, to a transferee holding nothing, that does not
elect out, of the same type if the transferor is one of the listed special trusts, and that winds the transferor up into
an empty transferee; (h) a payment on units of a unit trust (not a personal trust) that does not reduce the units held;
(i) a payment to the extent it is out of the trust's income or capital gains of the year, or designated under 104(20);
(j) a transfer only to secure a debt, or to return such security; (k) a transfer to a trust with no change in beneficial
ownership mainly to pay a debt, assure an obligation, or provide compensation or a penalty on default; (l) an issue of a
bond, debenture, note, certificate or mortgage; (m) an issue by a corporation of its own share; or (n) the redemption,
acquisition or cancellation of a corporation's shares or rights held by another corporation as part of their merger
into one, where it is an amalgamation outside 87(11), an 87(11) amalgamation of the issuer as parent with the holder as
subsidiary, or a foreign merger (or one but for the foreign residence requirement), and the holder receives nothing
(or, for a foreign merger, only property of the issuer that passes to the new corporation).

**"cost amount"** of a property is (a) for depreciable property of a prescribed class, its share of the class's
undepreciated capital cost in proportion to its capital cost to that of the class's property still held (with 13(7)(b)
and (d)(i) read at fair market value, and without 13(7)(e)); (b) for other capital property, its adjusted cost base; (c)
for inventory, its value for computing income; (c.1) for a financial institution's mark-to-market property, its cost;
(d.1) for a loan or lending asset, its amortized cost; (d.2) for a financial institution's specified debt obligation,
its tax basis; (e) for a right to receive an amount (other than a debt written off under 20(1)(p), a net income
stabilization account, property under (b) to (d.2), or a right to production to which a matchable expenditure relates),
the amount receivable; (e.1) for an insurer's policy loan, and (e.2) a qualifying environmental trust interest, nil; and
(f) otherwise, its cost less what has been deducted in computing income for earlier years.

The kind of property, the event and its facts, and the amounts are given.
-/

namespace Canteen.ITA.DispositionAndCostAmount

open Canteen

/-! ## Disposition -/

/-- Whose property goes where, for (c), (e) and (f). -/
inductive Route where
  /-- (e)(i): from a person or partnership to a trust for its own benefit. -/
  | toOwnTrust
  /-- (e)(ii). -/
  | trustToBeneficiary
  /-- (e)(iii): between trusts for the same beneficiaries. -/
  | trustToTrust
  /-- Any other transfer (for example, to a nominee or bare trustee, or between a person's own accounts). -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (f): a trust-to-trust transfer that is not a disposition. -/
structure TrustRollover where
  bothResident : Bool := true
  /-- (iii): received in satisfaction of the transferee's right as a beneficiary of the transferor. -/
  inSatisfactionOfRight : Bool := false
  /-- (iv): it held nothing before (other than property whose cost enters no balance of undeducted outlays). -/
  transfereeHeldNothing : Bool := true
  /-- (v): it elected that (f) not apply. -/
  electedOut : Bool := false
  /-- (vi): the transferor is not one of the listed special trusts or plans, or the transferee is the same type. -/
  sameTypeIfSpecial : Bool := true
  /-- (vii): the transferor ceases to exist and the transferee held at most nominal property. -/
  windsUpIntoEmpty : Bool := true
  deriving Repr, DecidableEq, Inhabited

def TrustRollover.applies (r : TrustRollover) : Bool :=
  r.bothResident && !r.inSatisfactionOfRight && r.transfereeHeldNothing && !r.electedOut && r.sameTypeIfSpecial &&
    r.windsUpIntoEmpty

structure Transfer where
  route : Route
  changeInBeneficialOwnership : Bool := false
  /-- (k): to a trust, mainly to pay a debt, assure an obligation or provide for compensation or a penalty. -/
  securityTrust : Bool := false
  /-- (f): the rollover facts, for a trust-to-trust transfer. -/
  rollover : Option TrustRollover := none
  deriving Repr, DecidableEq, Inhabited

/-- (c), (e), (f), (k). -/
def Transfer.disposition (t : Transfer) : Bool :=
  if t.changeInBeneficialOwnership then true
  else match t.route with
    | .toOwnTrust => !t.securityTrust
    | .trustToBeneficiary => true
    | .trustToTrust => !(t.securityTrust || (t.rollover.map TrustRollover.applies).getD false)
    | .other => false

/-- (d), (h), (i): a payment from a trust in respect of a capital interest. -/
structure TrustPayment where
  amount : Cents
  /-- (d): it can reasonably be considered made because of the capital interest. -/
  becauseOfCapitalInterest : Bool := true
  /-- (h): a trust (not personal, nor prescribed for 107(2)) whose interests are described by units, and the number of
  units held is not reduced. -/
  unitTrust : Bool := false
  unitsReduced : Bool := false
  /-- (i): the part out of its income (without 104(6)) or capital gains of the year (paid or the right acquired in that
  year), and the part designated under 104(20). -/
  outOfIncome : Cents := 0
  designated : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The part of the payment that is a disposition of part of the capital interest. -/
def TrustPayment.disposed (p : TrustPayment) : Cents :=
  if !p.becauseOfCapitalInterest || (p.unitTrust && !p.unitsReduced) then 0
  else p.amount - min p.amount (p.outOfIncome + p.designated)

inductive MergerKind where
  /-- (n)(ii)(A). -/
  | amalgamation
  /-- (n)(ii)(B): an 87(11) amalgamation, `issuerIsParent` where the issuer is the parent and the holder the
  subsidiary. -/
  | parentSubsidiary (issuerIsParent : Bool)
  /-- (n)(ii)(C), (D): a foreign merger, or one but for 87(8.1)(c)(ii)'s foreign residence. -/
  | foreign
  deriving Repr, DecidableEq, Inhabited

/-- (n): a corporation's shares or rights held by another corporation, cancelled as part of their merger. -/
structure MergerCancellation where
  kind : MergerKind
  /-- (iii)(A): no consideration; (B) for a foreign merger, only property of the issuer passing to the new
  corporation. -/
  noConsideration : Bool := true
  onlyIssuerProperty : Bool := false
  deriving Repr, DecidableEq, Inhabited

def MergerCancellation.excluded (m : MergerCancellation) : Bool :=
  let kindOk := match m.kind with
    | .amalgamation | .foreign => true
    | .parentSubsidiary p => p
  let consideration := match m.kind with
    | .foreign => m.noConsideration || m.onlyIssuerProperty
    | _ => m.noConsideration
  kindOk && consideration

inductive Event where
  /-- (a). -/
  | proceeds
  /-- (b)(i), (ii): a share or debt security redeemed, acquired or cancelled, or a debt or right settled or
  cancelled. -/
  | redeemedOrSettled
  /-- (b)(iii). -/
  | amalgamationConversion
  /-- (b)(iv). -/
  | optionExpires
  /-- (b)(v): a bare trust ceases to act as agent for a beneficiary; `listed` if it is in (a) to (e.1) of "trust". -/
  | agentTrustCeases (listed : Bool)
  /-- (b.1). -/
  | lifePolicy
  | transfer (t : Transfer)
  /-- (j). -/
  | securing
  /-- (l), (m): an issue of a debt security, or of a corporation's own share. -/
  | issue
  /-- (n). -/
  | mergerCancellation (m : MergerCancellation)
  deriving Repr, DecidableEq, Inhabited

def Event.disposition : Event → Bool
  | .proceeds | .redeemedOrSettled | .amalgamationConversion | .optionExpires | .lifePolicy => true
  | .agentTrustCeases listed => !listed
  | .transfer t => t.disposition
  | .securing | .issue => false
  | .mergerCancellation m => !m.excluded

/-! ## Cost amount -/

inductive Holding where
  /-- (a): the class's undepreciated capital cost, the capital cost of the class's property still held, and this
  property's capital cost. -/
  | depreciable (classUcc classCost propertyCost : Cents)
  /-- (b). -/
  | capital (acb : Cents)
  /-- (c). -/
  | inventory (value : Cents)
  /-- (c.1): a financial institution's mark-to-market property. -/
  | markToMarket (cost : Cents)
  /-- (d.1). -/
  | loan (amortizedCost : Cents)
  /-- (d.2): a financial institution's specified debt obligation. -/
  | specifiedDebt (taxBasis : Cents)
  /-- (e): a right to receive an amount; `excluded` if written off under 20(1)(p), a net income stabilization account,
  or a right to production to which a matchable expenditure relates (falling to (f)). -/
  | right (receivable cost deducted : Cents) (excluded : Bool)
  /-- (e.1), (e.2). -/
  | policyLoan
  | environmentalTrust
  /-- (f). -/
  | other (cost deducted : Cents)
  deriving Repr, DecidableEq, Inhabited

def costAmount : Holding → Cents
  | .depreciable ucc classCost cost => if classCost = 0 then 0 else ucc * cost / classCost
  | .capital acb => acb
  | .inventory v => v
  | .markToMarket c => c
  | .loan a => a
  | .specifiedDebt b => b
  | .right r c d excluded => if excluded then c - d else r
  | .policyLoan | .environmentalTrust => 0
  | .other c d => c - d

/-! ## Truths -/

theorem issue_not_disposition : Event.issue.disposition = false := rfl

theorem no_change_other (t : Transfer) (h : t.changeInBeneficialOwnership = false) (hr : t.route = .other) :
    t.disposition = false := by
  simp [Transfer.disposition, h, hr]

theorem disposed_le (p : TrustPayment) : p.disposed ≤ p.amount := by
  unfold TrustPayment.disposed; split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

theorem depreciable_le (u c p : Cents) (h : p ≤ c) : costAmount (.depreciable u c p) ≤ u := by
  simp only [costAmount]; split
  · exact Nat.zero_le _
  · rename_i hc
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm c u]; exact Nat.mul_le_mul_left _ h)

def explain (e : Event) : Finding :=
  ⟨e.disposition, [⟨s!"A disposition: {e.disposition}.", "ITA 248(1) \"disposition\""⟩], []⟩

end Canteen.ITA.DispositionAndCostAmount
