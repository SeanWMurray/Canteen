import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Excluded interest, lease financing amounts and excluded leases, special purpose loss corporations, fixed interest
# commercial trusts and public sector authorities: 18.2(1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.2-1-excluded-interest-leases.txt`):

**18.2(1) "excluded interest"** is interest or a lease financing amount paid or payable in the year by a corporation or
partnership (the payer) to another (the payee) where (a), (b) throughout the period it accrued the debt was owed by the
payer to the payee, or the lease was between them; (c) if the payee is a financial institution group entity, the payer
is one too or would be a special purpose loss corporation (reading "financial institution group entity" for "financial
holding corporation"); (d) throughout that period and at payment each is a taxable Canadian corporation or a
partnership with no member that is an individual, a trust or a corporation other than a taxable Canadian corporation,
and the payee (or each member of a payee partnership) is an eligible group entity in respect of the payer (or each
member of a payer partnership); and (e) both (or their members) file a joint election specifying the amount, the debt
outstanding at the start and end of the period or the property's value when the lease began, by the earliest of their
(and their members') filing-due dates.

**"lease financing amount"** is the part of a lease payment that would be interest if the lessee had borrowed the
property's fair market value when the lease began, at the Regulation 4302 rate then in effect compounded semi-annually
not in advance, each payment a blended payment applied first to interest on principal, then to interest on unpaid
interest, then to principal. **"excluded lease"** is a lease (a) under a 16.1(1) election, (b) not for a term of more
than one year under Regulation 1100(1.11)(b), or (c) of property (i) not worth more than $25,000 when the lease was
entered into, or (ii) exempt property under Regulation 1100(1.13) throughout the year.

**"special purpose loss corporation"** is a corporation that (a) is an eligible group entity in respect of a financial
holding corporation to which it pays interest in the year, (b) exists solely to generate a loss from that interest, and
(c) would have a loss from it that is used only by a financial institution group entity that is an eligible group
entity in respect of it. **"fixed interest commercial trust"** is a resident trust whose only beneficiaries entitled to
receive income or capital directly hold fixed interests (94(1)), and that meets one of 94(1) "exempt foreign trust"
(h)(ii)(A) to (C). **"public sector authority"** is the Crown in right of Canada or a province, a 149(1)(c) to (d.6)
entity, a hospital authority, or a registered charity that is a public college, school authority or university.

Excluded interest is not part of the payer's interest and financing expenses or the payee's interest and financing
revenues (18.2(1) "interest and financing expenses" (a)(i), (b)(i) and "interest and financing revenues" (a)). Whether
each party is a financial institution group entity and an eligible group entity (`EifelRules.eligibleGroup`) is given.
The lease's rate is given per payment period, as the Regulation 4302 rate compounded semi-annually converts to it
(`semiAnnualRate` for half-yearly payments); interest is rounded down to the cent.
-/

namespace Canteen.ITA.ExcludedInterest

open Canteen

/-! ## Lease financing amounts and excluded leases -/

/-- The rate per half-year, in parts per million, for an annual rate compounded semi-annually. -/
def semiAnnualRate (annualPpm : Nat) : Nat := annualPpm / 2

structure Lease where
  /-- The property's fair market value when the lease began. -/
  fairMarketValue : Cents
  /-- The rate per payment period, in parts per million. -/
  periodRatePpm : Nat
  /-- The payments, one per period, in order. -/
  payments : List Cents
  /-- (a): a 16.1(1) election; (b): not for a term of more than one year; (c)(i): worth $25,000 or less when entered
  into; (c)(ii): exempt property throughout the year. -/
  election161 : Bool := false
  shortTerm : Bool := false
  exemptProperty : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The loan's state: principal and unpaid interest. -/
structure Loan where
  principal : Cents
  unpaidInterest : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- One period: interest accrues on principal and unpaid interest; the payment goes to interest first. Returns the
interest part and the loan after. -/
def step (rate : Nat) (l : Loan) (payment : Cents) : Cents × Loan :=
  let owed := l.unpaidInterest + (l.principal + l.unpaidInterest) * rate / 1000000
  let toInterest := min payment owed
  (toInterest, { principal := l.principal - (payment - toInterest), unpaidInterest := owed - toInterest })

def amortize (rate : Nat) : Loan → List Cents → List Cents
  | _, [] => []
  | l, p :: ps => let r := step rate l p; r.1 :: amortize rate r.2 ps

/-- The lease financing amount in each payment. -/
def Lease.financingAmounts (l : Lease) : List Cents := amortize l.periodRatePpm ⟨l.fairMarketValue, 0⟩ l.payments

def Lease.excluded (l : Lease) : Bool :=
  l.election161 || l.shortTerm || decide (l.fairMarketValue ≤ 25000_00) || l.exemptProperty

/-- The lease financing amounts counted in interest and financing expenses: none for an excluded lease. -/
def Lease.counted (l : Lease) : Cents := if l.excluded then 0 else l.financingAmounts.sum

/-! ## Special purpose loss corporations, fixed interest commercial trusts, public sector authorities -/

structure LossCorporation where
  /-- (a): an eligible group entity in respect of the financial holding corporation (or, for excluded interest (c)(ii),
  the financial institution group entity) it pays interest to. -/
  groupWithLender : Bool
  /-- (b): formed or existing solely to generate a loss from that interest. -/
  solelyForLoss : Bool
  /-- (c): the loss is used only by a financial institution group entity that is an eligible group entity in respect of
  it. -/
  lossUsedByGroupFinancial : Bool
  deriving Repr, DecidableEq, Inhabited

def LossCorporation.special (c : LossCorporation) : Bool :=
  c.groupWithLender && c.solelyForLoss && c.lossUsedByGroupFinancial

def fixedInterestCommercialTrust (resident onlyFixedInterests exemptForeignTrustCondition : Bool) : Bool :=
  resident && onlyFixedInterests && exemptForeignTrustCondition

inductive Body where
  | crownCanada
  | crownProvince
  /-- 149(1)(c) to (d.6): municipalities and Crown and municipal corporations. -/
  | municipalOrCrownCorporation
  | hospitalAuthority
  /-- A registered charity that is a public college, school authority or university. -/
  | publicEducationCharity
  /-- A charity of another kind. -/
  | otherCharity
  | other
  deriving Repr, DecidableEq, Inhabited

def Body.publicSectorAuthority : Body → Bool
  | .otherCharity | .other => false
  | _ => true

/-! ## Excluded interest -/

inductive Party where
  | corporation (taxableCanadian : Bool)
  /-- A partnership; whether each member is a taxable Canadian corporation or a partnership. -/
  | partnership (membersEligible : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- (d)(i). -/
def Party.qualifies : Party → Bool
  | .corporation t => t
  | .partnership m => m

structure Payment where
  amount : Cents
  /-- Interest, or a lease financing amount. -/
  isInterest : Bool := true
  payer : Party
  payee : Party
  /-- (b): throughout the period, the debt owed by the payer to the payee, or the lease between them. -/
  directThroughout : Bool
  /-- (d)(i) held throughout the period and at payment. -/
  qualifiedThroughout : Bool := true
  /-- (c): the payee is a financial institution group entity; the payer is one, or would be a special purpose loss
  corporation on (c)(ii)'s reading. -/
  payeeFinancial : Bool := false
  payerFinancial : Bool := false
  payerLoss : Option LossCorporation := none
  /-- (d)(ii): the payee (or each of its members) is an eligible group entity in respect of the payer (or each of its
  members). -/
  eligibleGroup : Bool
  /-- (e): the joint election, with the amount, the debt at the start and end of the period (or the property's value),
  filed on this date; the filing-due dates of the payer, the payee and any members. -/
  electionFiled : Option Date := none
  electionComplete : Bool := true
  filingDueDates : List Date
  deriving Repr, DecidableEq, Inhabited

/-- (c). -/
def Payment.financialOk (p : Payment) : Bool :=
  !p.payeeFinancial || p.payerFinancial || (p.payerLoss.map LossCorporation.special).getD false

/-- (e)(ii): by the earliest filing-due date. -/
def Payment.electionOnTime (p : Payment) : Bool :=
  match p.electionFiled with
  | some d => p.electionComplete && p.filingDueDates.all (fun due => d.toDays ≤ due.toDays)
  | none => false

def Payment.excluded (p : Payment) : Bool :=
  p.directThroughout && p.financialOk && p.qualifiedThroughout && p.payer.qualifies && p.payee.qualifies &&
    p.eligibleGroup && p.electionOnTime

/-- The amounts left out of the payer's interest and financing expenses and the payee's revenues. -/
def Payment.removed (p : Payment) : Cents := if p.excluded then p.amount else 0

/-! ## Truths -/

theorem excluded_lease_nil (l : Lease) (h : l.excluded = true) : l.counted = 0 := by simp [Lease.counted, h]

theorem step_le_payment (r : Nat) (l : Loan) (p : Cents) : (step r l p).1 ≤ p := Nat.min_le_left _ _

theorem no_election_not_excluded (p : Payment) (h : p.electionFiled = none) : p.excluded = false := by
  simp [Payment.excluded, Payment.electionOnTime, h]

theorem removed_le (p : Payment) : p.removed ≤ p.amount := by
  unfold Payment.removed; split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

def explain (p : Payment) : Finding :=
  ⟨p.excluded, [⟨s!"{formatCents p.amount} of {if p.isInterest then "interest" else "lease financing amount"}: " ++
    s!"{formatCents p.removed} is excluded interest, left out of both parties' interest and financing expenses and " ++
    "revenues.", "ITA 18.2(1) excluded interest"⟩], []⟩

end Canteen.ITA.ExcludedInterest
